<div align="center">

<img src="docs/assets/icon.png" alt="iLykInsta Icon" width="96" height="96" />

# iLykInsta

**Lightweight Android 9 & Smartwatch Companion App for Insta360 Luna Ultra**

[![简体中文](https://img.shields.io/badge/语言-简体中文-lightgrey?style=flat-square)](README.md)
[![English](https://img.shields.io/badge/Language-English-blue?style=flat-square)](README.en.md)

[![Release](https://img.shields.io/github/v/release/iLyktop/iLykInsta?style=flat-square&label=Latest%20Release&color=00b894)](https://github.com/iLyktop/iLykInsta/releases/latest)
[![Android](https://img.shields.io/badge/Android-9%2B%20(API%2028)-3DDC84?style=flat-square&logo=android&logoColor=white)](https://github.com/iLyktop/iLykInsta/releases/latest)
[![ABI](https://img.shields.io/badge/ABI-arm64--v8a-informational?style=flat-square)](https://github.com/iLyktop/iLykInsta/releases/latest)
[![License](https://img.shields.io/badge/License-Apache%202.0-orange?style=flat-square)](LICENSE)

An unofficial **Android 9 (API 28)** and **small-screen / smartwatch** compatibility fork of [erik-sutton95/OpenInstaCine](https://github.com/erik-sutton95/OpenInstaCine)  
Maintained by **iLyk** ([www.iLyk.top](https://www.iLyk.top) · GitHub [@iLyktop](https://github.com/iLyktop))

</div>

---

## ✨ Why This Fork?

The official Insta360 app weighs **2 GB+** and is heavy for older devices or Android smartwatches, while upstream `OpenInstaCine` requires Android 10 (API 29+) and is designed for standard phone/tablet screens.

**iLykInsta** brings a lightweight (~90 MB), hardware-tested experience to **Android 9 devices and compact-screen smartwatches**:

- 🪶 **Lightweight (~90 MB)**: Focused on camera connection, live monitoring, and fast media browsing/export.
- 👆 **Long-Press Quick Menu**: Designed for round & large-corner-radius smartwatches — long-press directly on any photo or video preview to open a centered action menu for **Save / Export** or **Delete from camera**.
- ⌚ **Smartwatch UI Ready**: Adaptive `LocalDensity` scaling and forced single-column layouts on narrow/square screens so menus and pairing screens never clip.
- 📱 **True Android 9 (API 28) Support**: Full `NewApi` audit and graceful fallbacks for all Android 10+ APIs, routing Android 9 live view through OpenGL ES.
- 🌐 **Adaptive Chinese Localization**: Built-in Simplified & Traditional Chinese UI that automatically follows the device system locale (with English fallback).
- 📸 **Working Photo & Video Gallery Export**: Fixes camera Wi-Fi HTTP routing, cache validation, and direct Android 9 gallery writes to `Pictures/iLykInsta/` and `Movies/iLykInsta/`.

---

## 📦 Download & Install

Grab the latest signed APK from [**GitHub Releases**](https://github.com/iLyktop/iLykInsta/releases/latest) (`iLykInsta-0.1.2-android9-arm64.apk`).

| Field | Value |
| :--- | :--- |
| **App Name** | `iLykInsta` |
| **Package ID** | `top.iLyk.insta360` (installs alongside upstream) |
| **Minimum OS** | Android 9.0 (API 28) |
| **ABI** | `arm64-v8a` |
| **Target Camera** | Insta360 Luna Ultra |
| **Gallery Export** | Photos: `Pictures/iLykInsta/` · Videos: `Movies/iLykInsta/` |

> **Note**: On first launch on Android 9, grant **Location** (required for BLE/Wi-Fi camera discovery) and **Storage** permissions (required to export photos and videos to your gallery).

---

## 🔧 Key Modifications from Upstream OpenInstaCine

Per **Apache License 2.0 Section 4(b)**, this fork applies the following modifications over upstream `OpenInstaCine` (`sideload-v0.1.0-2`) and `OpenCine` (see [`patches/`](patches/) for full diffs):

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
5. **Rebranding & Attribution**
   - Renamed application to `iLykInsta`, changed `applicationId` to `top.iLyk.insta360`, and added fork & upstream attribution notices in `NOTICE`, Settings, and Legal screens.

---

## 🛠️ Repository & Patch Layout

- `Apps/Android/`: Full Android source tree with Android 9 compatibility patches applied.
- `patches/OpenInstaCine-android9.patch`: Complete diff against upstream `OpenInstaCine` (`482d386`).
- `patches/OpenCine-android9.patch`: Complete diff against upstream `OpenCine` (`4c9b70d`).
- Building requires the patched sibling `OpenCine` checkout and `PREBUILT_SWIFT_JNI_DIR` pointing to `arm64-v8a` Swift JNI libraries (or compiling them with the Swift Android SDK).

---

## 📄 License & Attribution

This project is a derivative work based on **OpenInstaCine** and **OpenCine**, licensed under the **[Apache License, Version 2.0](LICENSE)**:

- **Upstream Repository**: [https://github.com/erik-sutton95/OpenInstaCine](https://github.com/erik-sutton95/OpenInstaCine)
- **Original Copyright**: `Copyright 2026 Erik Sutton and OpenInstaCine contributors`
- See [`LICENSE`](LICENSE), [`NOTICE`](NOTICE), and [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md) for full license terms and third-party attributions.

### Trademark Disclaimer

This project is **not affiliated with, endorsed by, or supported by Insta360** or OpenCapture. "Insta360" and "Luna" are trademarks of their respective owners and are used solely to identify compatible hardware.
