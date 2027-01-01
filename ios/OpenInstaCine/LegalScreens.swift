import MonitorPresentation
import MonitorUI
import OpenCineCameraControls
import SwiftUI

/// In-app legal pages. Canonical website copy lives at opencapture.org/openinstacine/privacy and /terms.
/// Privacy and terms are this app's own text; licenses and NOTICE are the repository's LICENSE,
/// THIRD-PARTY-NOTICES.md and NOTICE, copied into the bundle's Legal folder at build time (OpenCine
/// `scripts/stage-legal-resources.py`), with the platform's third-party notices.
extension MonitorLegalDocuments {
    static let app = MonitorLegalDocuments(
        wordmark: "iLykInsta", privacy: .text(appPrivacy), terms: .text(appTerms),
        licenses: bundledText([
            resource("LICENSE", extension: "txt", subdirectory: "Legal", in: .main),
            resource("THIRD-PARTY-NOTICES", extension: "txt", subdirectory: "Legal", in: .main),
            MonitorPlatformLegalNotices.text,
        ]),
        notice: bundledText([resource("NOTICE", extension: "txt", subdirectory: "Legal", in: .main)]))

    /// Settings shows the same set with the terms as the web page, like the other platforms.
    static let settings = MonitorLegalDocuments(
        wordmark: app.wordmark, privacy: app.privacy,
        terms: OpenInstaCineLinks.terms.map { .link($0) } ?? .unavailable, licenses: app.licenses, notice: app.notice)

    private static let appPrivacy = """
        iLykInsta (by iLyk · www.iLyk.top · github@iLyktop) is a modified derivative of OpenInstaCine (https://github.com/erik-sutton95/OpenInstaCine), licensed under Apache License 2.0.

        iLykInsta talks to your Insta360 Luna over Bluetooth and the camera's own Wi-Fi. The app has no account. Automatic error reports are optional and off by default.

        \(MonitorSettingsCopy.reliabilityReportsPrivacy)

        What stays on this phone
        • Saved camera names and last SSID. The camera Wi-Fi password is stored in the iOS Keychain on this phone only.
        • Operator preferences such as Keep Screen Awake and the last LUT look.
        • Imported .cube files you choose to open.

        What never leaves the phone
        • Live HEVC, camera telemetry, and pairing traffic stay on the local link. We do not operate a cloud.

        Third parties
        • Apple may process permission prompts and OS diagnostics under its own policies.
        • Frame.io is optional. If this build is configured and you sign in, clips you pick upload device → Adobe. The token stays in the on-device Keychain.
        • Saving a clip or using the share sheet is something you start. Apple or the app you pick then handles that file.
        • AF-C face boxes are computed on this phone from the live preview. Face geometry is not uploaded.
        • Fork source: github.com/iLyktop/iLykInsta · Upstream source: github.com/erik-sutton95/OpenInstaCine.
        """

    private static let appTerms = """
        iLykInsta is free software under the Apache License 2.0, derived from OpenInstaCine (Copyright 2026 Erik Sutton and OpenInstaCine contributors). You may use, modify, and share it under that license.

        This is an unofficial field monitor. It is not affiliated with, endorsed by, or supported by Arashi Vision Inc. (Insta360) or OpenCapture. "Insta360" and "Luna" are trademarks of Arashi Vision Inc., used only to identify the camera the app can talk to.

        Reverse-engineered protocol behavior can be incomplete or wrong. Do not rely on this app as the only way to start or stop a take. Record from the camera body until those commands are proven.

        The software is provided on an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND. See LICENSE and NOTICE in the repository.
        """
}

/// One legal page in the shared legal screen.
struct LegalDocumentView: View {
    typealias Kind = MonitorLegalPage
    @Environment(AppModel.self) private var model
    let kind: Kind
    var onClose: (() -> Void)? = nil

    var body: some View {
        MonitorLegalDocumentScreen(documents: .app, page: kind, onClose: dismiss)
    }

    private func dismiss() {
        if let onClose {
            onClose()
        } else {
            model.shell.dismissCover()
        }
    }
}
