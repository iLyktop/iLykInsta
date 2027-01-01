<div align="center">

<img src="docs/assets/icon.png" alt="iLykInsta Icon" width="96" height="96" />

# iLykInsta

**Lightweight Companion App for Insta360 Luna Ultra — Android 9, Smartwatches & iOS Sideload**

[![简体中文](https://img.shields.io/badge/语言-简体中文-lightgrey?style=flat-square)](README.md)
[![English](https://img.shields.io/badge/Language-English-blue?style=flat-square)](README.en.md)

[![Release](https://img.shields.io/github/v/release/iLyktop/iLykInsta?style=flat-square&label=Latest%20Release&color=00b894)](https://github.com/iLyktop/iLykInsta/releases)
[![Android](https://img.shields.io/badge/Android-9%2B%20(API%2028)-3DDC84?style=flat-square&logo=android&logoColor=white)](https://github.com/iLyktop/iLykInsta/releases/tag/v0.1.3-android9)
[![iOS](https://img.shields.io/badge/iOS-17.0%2B%20IPA-000000?style=flat-square&logo=apple&logoColor=white)](https://github.com/iLyktop/iLykInsta/releases/tag/v0.1.3-ios)
[![ABI](https://img.shields.io/badge/Arch-arm64-informational?style=flat-square)](https://github.com/iLyktop/iLykInsta/releases)
[![License](https://img.shields.io/badge/License-Apache%202.0-orange?style=flat-square)](LICENSE)

An unofficial **Android 9 (API 28)**, **smartwatch**, and **iOS self-signable IPA** fork of [erik-sutton95/OpenInstaCine](https://github.com/erik-sutton95/OpenInstaCine)  
Maintained by **iLyk** ([www.iLyk.top](https://www.iLyk.top) · GitHub [@iLyktop](https://github.com/iLyktop))

</div>

---

## ✨ Why This Fork?

The official Insta360 app weighs **2 GB+** and is heavy for older devices or Android smartwatches. Meanwhile, upstream `OpenInstaCine` GitHub Releases **only publish Android 10+ (API 29) sideload APKs** — leaving Android 9 devices, compact smartwatches, and iOS sideloaders (especially Free Apple ID users) without ready-to-install builds.

**iLykInsta** delivers a lightweight, hardware-tested experience across **Android 9 / Smartwatches** and **iOS Sideload**:

- 🍎 **Ready-to-Sign iOS IPA Releases (Free Apple ID + Paid Cert / TrollStore)**: Upstream releases only ship Android APKs. This fork builds lightweight **17 MB** iOS `.ipa` packages via GitHub Actions, strips the embedded Watch app to prevent multi-App-ID sideload errors, and adds a built-in **Free Apple ID Manual Wi-Fi Join Overlay** (zero paid entitlements required — BLE wakes the camera Wi-Fi, copies the password, and live video starts automatically as soon as you join the camera Wi-Fi in iOS Settings).
- 🪶 **Lightweight**: ~90 MB on Android and just **17 MB** on iOS — focused on camera connection, live HEVC monitoring, gimbal control, and media browsing/export.
- 👆 **Long-Press Quick Menu (Smartwatch)**: Designed for round & large-corner-radius screens — long-press directly on any photo or video preview to open a centered action menu for **Save / Export** or **Delete from camera**.
- ⌚ **Smartwatch UI Ready**: Adaptive `LocalDensity` scaling and forced single-column layouts on narrow/square screens so menus and pairing screens never clip.
- 📱 **True Android 9 (API 28) Support**: Full `NewApi` audit and graceful fallbacks for all Android 10+ APIs, routing Android 9 live view through OpenGL ES.
- 🌐 **Adaptive Chinese Localization (Android)**: Built-in Simplified & Traditional Chinese UI that automatically follows the device system locale (with English fallback).
- 📸 **Working Photo & Video Gallery Export**: Fixes camera Wi-Fi HTTP routing, cache validation, and direct Android 9 gallery writes to `Pictures/iLykInsta/` and `Movies/iLykInsta/`.

---

## 📦 One-Click Download & Install

> Click a link below for a direct download, or browse [**All GitHub Releases**](https://github.com/iLyktop/iLykInsta/releases) for full release notes and SHA-256 checksums.

| Platform / Build | Target Devices & Signing Method | Direct Download |
| :--- | :--- | :---: |
| **Android 9+ / Smartwatch** | Android 9.0 (API 28)+ phones & smartwatches (direct APK install) | [**⬇️ Download APK (v0.1.3)**](https://github.com/iLyktop/iLykInsta/releases/download/v0.1.3-android9/iLykInsta-0.1.3-android9-arm64.apk) |
| **iOS 17+ (Free Apple ID)** | **AltStore / SideStore / Sideloadly / Free 7-day Apple ID** (empty entitlements, zero signing errors) | [**⬇️ Download Free-AppleID IPA (v0.1.3)**](https://github.com/iLyktop/iLykInsta/releases/download/v0.1.3-ios/iLykInsta-0.1.3-ios-free-appleid.ipa) |
| **iOS 17+ (Paid Cert / TrollStore)** | **Paid Apple Developer / Signing Certs (ESign, Sideloadly, zsign) / TrollStore** (keeps Hotspot auto-join) | [**⬇️ Download Unsigned IPA (v0.1.3)**](https://github.com/iLyktop/iLykInsta/releases/download/v0.1.3-ios/iLykInsta-0.1.3-ios-unsigned.ipa) |

### Specifications

| Field | Android | iOS |
| :--- | :--- | :--- |
| **App Name** | `iLykInsta` | `iLykInsta` |
| **Package / Bundle ID** | `top.iLyk.insta360` (installs alongside upstream) | `top.iLyk.insta360` (installs alongside upstream) |
| **Minimum OS** | Android 9.0 (API 28) | iOS 17.0+ (iPhone / iPad) |
| **Architecture** | `arm64-v8a` | `arm64` |
| **Target Camera** | Insta360 Luna Ultra | Insta360 Luna Ultra |
| **Gallery Export** | Photos: `Pictures/iLykInsta/` · Videos: `Movies/iLykInsta/` | Apple Photos / Files Sharing |

> **Android 9 Note**: On first launch, grant **Location** (required for BLE/Wi-Fi camera discovery) and **Storage** permissions (required to export photos and videos to your gallery).
>
> **iOS Sideload Note**:
> - **Free Apple ID**: Sign `free-appleid.ipa` with AltStore, SideStore, or Sideloadly. After BLE wakes the camera Wi-Fi, an in-app card displays the camera SSID & password (auto-copied to clipboard). Join that Wi-Fi in **Settings → Wi-Fi** and return to `iLykInsta` — live video starts automatically.
> - **Paid Cert / TrollStore**: Sign `unsigned.ipa` with a profile containing **Hotspot Configuration** and **Access WiFi Information** for one-tap automatic Wi-Fi switching (if omitted, the app automatically falls back to the manual Wi-Fi helper).

---

## 🔧 Key Modifications from Upstream OpenInstaCine

Per **Apache License 2.0 Section 4(b)**, this fork applies the following modifications over upstream `OpenInstaCine` (`sideload-v0.1.0-2`) and `OpenCine` (see [`patches/`](patches/) and Git history for full diffs):

1. **Android 9 (API 28) Compatibility**
   - Lowered `minSdk` from `29` to `28` across Android modules.
   - Guarded Android 10+ platform APIs (`isNavigationBarContrastEnforced`, `PowerManager.currentThermalStatus`, `VibrationEffect.createPredefined`, `MotionEvent.getRawX/Y(index)`, `android.graphics.Insets`, `WIFI_MODE_FULL_LOW_LATENCY`, 5-arg `ImageReader.newInstance`).
   - Gated Vulkan rendering to API 29+ so Android 9 devices use OpenGL ES cleanly.
2. **Android 9 Wi-Fi & Media Transfer Fixes**
   - Added legacy `WifiManager` AP join fallback on `Build.VERSION.SDK_INT < Build.VERSION_CODES.Q`.
   - Bound HTTP media downloads (`192.168.42.1:80`) explicitly to the active camera Wi-Fi `Network.socketFactory`.
   - Fixed in-flight transfer concurrency, synchronous cache entry updates, and relaxed strict `ExactSize` checks on committed HTTP downloads.
3. **Android 9 Photo & Video Gallery Export**
   - Added runtime `WRITE_EXTERNAL_STORAGE` request on Android 9.
   - Bypassed Android 10+ scoped-storage `MediaStore` writes on API < 29, streaming directly with a 64 KB buffer to `Pictures/iLykInsta/` and `Movies/iLykInsta/` followed by `MediaScannerConnection.scanFile()`.
4. **Smartwatch / Compact Screen UI Adaptation**
   - Added adaptive `LocalDensity` scaling in `OpenInstaCineTheme` for small displays.
   - Forced single-column portrait pairing layout on narrow/square screens (`< 520dp`).
   - Added a centered long-press Save / Delete menu on photo & video previews.
5. **iOS Self-Signable IPA & Free Apple ID Compatibility**
   - Removed the embedded `OpenInstaCineWatch` app target so sideload signing tools do not hit multi-App-ID / provisioning profile conflicts.
   - Added [`ManualWiFiJoinFallback.swift`](ios/OpenInstaCine/ManualWiFiJoinFallback.swift) for runtime `HotspotConfiguration` capability detection and an interactive manual Wi-Fi join overlay (auto-copy password, open Settings, auto-resume once on `192.168.42.x`).
   - Added [`.github/workflows/ios-ipa.yml`](.github/workflows/ios-ipa.yml) to build and publish both Paid-Cert/TrollStore and Free-Apple-ID IPAs automatically on `macos-latest`.
6. **Rebranding & Attribution**
   - Renamed both Android and iOS builds to `iLykInsta` with ID `top.iLyk.insta360`, preserving upstream attribution in `NOTICE`, Settings, and Legal screens.

---

## 🛠️ Repository & Build Layout

- `Apps/Android/`: Full Android source tree with Android 9 & smartwatch patches applied.
- `ios/`: Native Swift / SwiftUI iOS project branded as `iLykInsta`, with Watch embed removed and Free Apple ID manual Wi-Fi fallback integrated.
- `.github/workflows/ios-ipa.yml`: GitHub Actions `macos-latest` workflow producing dual unsigned IPAs and publishing to GitHub Releases.
- `patches/OpenInstaCine-android9.patch`: Complete Android diff against upstream `OpenInstaCine` (`482d386`).
- `patches/OpenCine-android9.patch`: Complete diff against upstream `OpenCine` (`4c9b70d`).

---

## 📄 License & Attribution

This project is a derivative work based on **OpenInstaCine** and **OpenCine**, licensed under the **[Apache License, Version 2.0](LICENSE)**:

- **Upstream Repository**: [https://github.com/erik-sutton95/OpenInstaCine](https://github.com/erik-sutton95/OpenInstaCine)
- **Original Copyright**: `Copyright 2026 Erik Sutton and OpenInstaCine contributors`
- See [`LICENSE`](LICENSE), [`NOTICE`](NOTICE), and [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md) for full license terms and third-party attributions.

### Trademark Disclaimer

This project is **not affiliated with, endorsed by, or supported by Insta360** or OpenCapture. "Insta360" and "Luna" are trademarks of their respective owners and are used solely to identify compatible hardware.
