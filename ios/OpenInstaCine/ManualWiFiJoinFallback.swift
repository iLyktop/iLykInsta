import Darwin
import Foundation
import MonitorUI
import OpenCineCore
import SwiftUI
import UIKit

/// Detects whether the current app binary has the paid `HotspotConfiguration` capability
/// and provides a smooth manual Wi-Fi join fallback for Free Apple ID (7-day sideload) installs.
///
/// When signed with a paid Apple Developer certificate (with Hotspot Configuration enabled) or
/// installed via TrollStore, this transparently delegates to the native `CameraHotspotHost`.
/// When signed with a Free Apple ID (no `HotspotConfiguration` / `wifi-info` entitlements),
/// BLE pairing still wakes the camera Wi-Fi and retrieves the SSID + password, then this helper
/// displays the credentials, copies the password to the clipboard, and automatically resumes
/// the live stream as soon as iOS joins the camera's `192.168.42.x` subnet.
@MainActor
@Observable
final class ManualWiFiPromptState {
    static let shared = ManualWiFiPromptState()

    struct Request: Identifiable {
        let id = UUID()
        let ssid: String
        let password: String?
        let onWakeWithBluetooth: @MainActor () -> Void
        let onCancel: @MainActor () -> Void
    }

    enum ManualJoinInterrupt: LocalizedError {
        case retryWithBluetooth

        var errorDescription: String? {
            "Switching to Bluetooth wake for camera Wi-Fi."
        }
    }

    @MainActor
    private final class AttemptState {
        var cancelled = false
        var retryWithBluetooth = false
    }

    private(set) var activeRequest: Request?
    var copiedNotice = false

    /// Whether the current installation is allowed to call `NEHotspotConfigurationManager`.
    static let supportsNativeHotspot: Bool = {
        if Bundle.main.object(forInfoDictionaryKey: "ILykManualWiFiFallbackOnly") as? Bool == true {
            return false
        }
        guard let provisionURL = Bundle.main.url(forResource: "embedded", withExtension: "mobileprovision"),
            let rawData = try? Data(contentsOf: provisionURL),
            let plistData = extractEmbeddedPlist(from: rawData),
            let plist = try? PropertyListSerialization.propertyList(from: plistData, format: nil) as? [String: Any],
            let entitlements = plist["Entitlements"] as? [String: Any]
        else {
            // No embedded.mobileprovision (e.g. TrollStore or Xcode Simulator): allow native hotspot.
            return true
        }
        return (entitlements["com.apple.developer.networking.HotspotConfiguration"] as? Bool) == true
    }()

    private static func extractEmbeddedPlist(from data: Data) -> Data? {
        guard let startTag = "<plist".data(using: .ascii),
            let endTag = "</plist>".data(using: .ascii),
            let startRange = data.range(of: startTag),
            let endRange = data.range(of: endTag, in: startRange.lowerBound..<data.endIndex)
        else {
            return nil
        }
        return data.subdata(in: startRange.lowerBound..<endRange.upperBound)
    }

    /// Checks via Darwin `getifaddrs` (requires no entitlements) whether this device
    /// currently holds an IPv4 address on the Insta360 Luna camera subnet (`192.168.42.x`).
    static func isOnCameraSubnet() -> Bool {
        var addresses: UnsafeMutablePointer<ifaddrs>?
        guard getifaddrs(&addresses) == 0, let first = addresses else { return false }
        defer { freeifaddrs(first) }
        var pointer: UnsafeMutablePointer<ifaddrs>? = first
        while let current = pointer {
            defer { pointer = current.pointee.ifa_next }
            guard let addr = current.pointee.ifa_addr,
                addr.pointee.sa_family == UInt8(AF_INET)
            else { continue }
            var buffer = [CChar](repeating: 0, count: Int(NI_MAXHOST))
            if getnameinfo(
                addr, socklen_t(addr.pointee.sa_len), &buffer, socklen_t(buffer.count), nil, 0,
                NI_NUMERICHOST) == 0
            {
                let ip = String(cString: buffer)
                if ip.hasPrefix("192.168.42."), ip != "192.168.42.1" {
                    return true
                }
            }
        }
        return false
    }

    func makeAdaptiveHost(native: CameraHotspotHost) -> CameraHotspotHost {
        if Self.supportsNativeHotspot {
            return native
        }
        return CameraHotspotHost(
            withAttempt: { [weak self] isCurrent, body in
                try Task.checkCancellation()
                guard isCurrent() else { throw CancellationError() }
                let attemptState = AttemptState()
                let operations = CameraHotspotOperations(
                    apply: { [weak self] config in
                        guard let self else { throw CancellationError() }
                        try await self.waitForManualJoin(
                            config: config,
                            isCurrent: isCurrent,
                            attemptState: attemptState
                        )
                    },
                    remove: { _ in }
                )
                try await body(operations)
            },
            remove: { _, _ in },
            currentSSID: { nil },
            configuredSSIDs: { [] }
        )
    }

    func copyPassword(_ password: String) {
        UIPasteboard.general.string = password
        copiedNotice = true
        Task { @MainActor [weak self] in
            try? await Task.sleep(for: .seconds(2))
            self?.copiedNotice = false
        }
    }

    private func waitForManualJoin(
        config: CameraHotspotConfiguration,
        isCurrent: @escaping CameraNetworkIsCurrent,
        attemptState: AttemptState
    ) async throws {
        if Self.isOnCameraSubnet() {
            return
        }
        if attemptState.cancelled {
            throw CancellationError()
        }
        if attemptState.retryWithBluetooth {
            throw ManualJoinInterrupt.retryWithBluetooth
        }

        let ssid: String
        switch config.selection {
        case .ssid(let value), .prefix(let value):
            ssid = value
        }

        let password: String?
        switch config.security {
        case .open:
            password = nil
        case .personal(let passphrase):
            password = passphrase.isEmpty ? nil : passphrase
        }

        if let password {
            copyPassword(password)
        }

        let request = Request(
            ssid: ssid,
            password: password,
            onWakeWithBluetooth: {
                attemptState.retryWithBluetooth = true
            },
            onCancel: {
                attemptState.cancelled = true
            }
        )
        let requestID = request.id
        activeRequest = request
        defer {
            if activeRequest?.id == requestID {
                activeRequest = nil
            }
        }

        while true {
            try Task.checkCancellation()
            guard isCurrent() else { throw CancellationError() }
            if attemptState.cancelled { throw CancellationError() }
            if attemptState.retryWithBluetooth { throw ManualJoinInterrupt.retryWithBluetooth }
            if Self.isOnCameraSubnet() { return }
            try await Task.sleep(for: .milliseconds(250))
        }
    }
}

/// Overlay presented during Free Apple ID / manual Wi-Fi handoff when iOS cannot
/// automatically switch Wi-Fi via `NEHotspotConfigurationManager`.
struct ManualWiFiJoinOverlay: View {
    @State private var state = ManualWiFiPromptState.shared

    var body: some View {
        if let request = state.activeRequest {
            ZStack {
                Color.black.opacity(0.76)
                    .ignoresSafeArea()

                VStack(alignment: .leading, spacing: 14) {
                    HStack(spacing: 10) {
                        Image(systemName: "wifi")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(MonitorTheme.accent)
                        Text("手动连接相机 Wi-Fi")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundStyle(.white)
                        Spacer()
                        ProgressView()
                            .tint(MonitorTheme.accent)
                    }

                    Text("当前签名不含 Hotspot 自动切网权限。请前往系统「设置 → 无线局域网」连接以下相机热点，连上后切回 iLykInsta 将自动开始图传：")
                        .font(.system(size: 13))
                        .foregroundStyle(.white.opacity(0.78))
                        .fixedSize(horizontal: false, vertical: true)

                    VStack(alignment: .leading, spacing: 10) {
                        credentialRow(label: "Wi-Fi 名称 (SSID)", value: request.ssid)
                        if let password = request.password {
                            Divider().overlay(.white.opacity(0.12))
                            credentialRow(label: "密码 (Password)", value: password)
                        }
                    }
                    .padding(12)
                    .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 12))

                    if let password = request.password {
                        Button {
                            state.copyPassword(password)
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: state.copiedNotice ? "checkmark.circle.fill" : "doc.on.doc")
                                Text(state.copiedNotice ? "已复制密码到剪贴板" : "复制 Wi-Fi 密码")
                            }
                            .font(.system(size: 15, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 11)
                            .background(MonitorTheme.accent, in: RoundedRectangle(cornerRadius: 10))
                            .foregroundStyle(.black)
                        }
                    }

                    Button {
                        if let url = URL(string: UIApplication.openSettingsURLString) {
                            UIApplication.shared.open(url)
                        }
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "gearshape.fill")
                            Text("打开系统设置")
                        }
                        .font(.system(size: 15, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 11)
                        .background(Color.white.opacity(0.14), in: RoundedRectangle(cornerRadius: 10))
                        .foregroundStyle(.white)
                    }

                    HStack(spacing: 10) {
                        Button {
                            request.onWakeWithBluetooth()
                        } label: {
                            Text("未搜到热点？蓝牙唤醒")
                                .font(.system(size: 13, weight: .medium))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 9)
                                .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 9))
                                .foregroundStyle(.white.opacity(0.88))
                        }

                        Button(role: .cancel) {
                            request.onCancel()
                        } label: {
                            Text("取消")
                                .font(.system(size: 13, weight: .medium))
                                .frame(minWidth: 72)
                                .padding(.vertical, 9)
                                .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 9))
                                .foregroundStyle(.white.opacity(0.75))
                        }
                    }
                }
                .padding(18)
                .frame(maxWidth: 400)
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color(red: 0.11, green: 0.11, blue: 0.12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 18)
                                .stroke(Color.white.opacity(0.14), lineWidth: 1)
                        )
                )
                .padding(.horizontal, 20)
            }
            .transition(.opacity)
        }
    }

    @ViewBuilder
    private func credentialRow(label: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(label)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(.white.opacity(0.55))
            Text(value)
                .font(.system(size: 16, weight: .semibold, design: .monospaced))
                .foregroundStyle(.white)
                .textSelection(.enabled)
        }
    }
}
