# iLykInsta (Android 9 & Smartwatch Edition)

An unofficial **Android 9 (API 28)** and **small-screen / smartwatch** compatibility fork of [OpenInstaCine](https://github.com/erik-sutton95/OpenInstaCine) for Insta360 Luna Ultra cameras.

- **Maintainer / Fork Author**: iLyk ([www.iLyk.top](https://www.iLyk.top) · GitHub [@iLyktop](https://github.com/iLyktop))
- **App Name**: `iLykInsta`
- **Package ID**: `top.iLyk.insta360`
- **Architecture**: `arm64-v8a` (`minSdk 28` / Android 9+)
- **Upstream Repository**: [erik-sutton95/OpenInstaCine](https://github.com/erik-sutton95/OpenInstaCine) (`sideload-v0.1.0-2`)

## Key Modifications from Upstream OpenInstaCine

Per Apache License 2.0 Section 4(b), this fork includes the following changes over upstream `OpenInstaCine` (`sideload-v0.1.0-2`):

1. **Android 9 (API 28) Compatibility**:
   - Lowered `minSdk` from `29` (Android 10) to `28` (Android 9).
   - Guarded Android 10+ (API 29+) platform APIs (`isNavigationBarContrastEnforced`, `PowerManager.currentThermalStatus`, `VibrationEffect.createPredefined`, `MotionEvent.getRawX/Y(index)`, `android.graphics.Insets`, `WIFI_MODE_FULL_LOW_LATENCY`, 5-arg `ImageReader.newInstance`) and routed Android 9 live feed through OpenGL ES.
2. **Android 9 Wi-Fi & Media Transfer Fixes**:
   - Added legacy `WifiManager` AP join fallback when `Build.VERSION.SDK_INT < Build.VERSION_CODES.Q`.
   - Bound HTTP media downloads (`192.168.42.1:80`) explicitly to the active camera Wi-Fi `Network.socketFactory`.
   - Fixed in-flight transfer concurrency, synchronous cache entry updates, and relaxed strict `ExactSize` eligibility on committed HTTP downloads.
3. **Android 9 Photo & Video Gallery Export**:
   - Added runtime `WRITE_EXTERNAL_STORAGE` request on Android 9 and direct export to `Pictures/iLykInsta/` and `Movies/iLykInsta/` with `MediaScannerConnection.scanFile()` indexing.
4. **Smartwatch / Compact Screen UI Adaptation**:
   - Added adaptive `LocalDensity` scaling in `OpenInstaCineTheme` for small screens and forced single-column pairing layout on narrow/square displays.
5. **Rebranding & Attribution**:
   - Renamed application to `iLykInsta`, changed `applicationId` to `top.iLyk.insta360`, and added fork & upstream attribution notices in `NOTICE`, Settings, and Legal pages.

## License & Attribution

This project is a derivative work based on **OpenInstaCine** and **OpenCine** by Erik Sutton and contributors, licensed under the **Apache License, Version 2.0**.

- Upstream project: https://github.com/erik-sutton95/OpenInstaCine
- Original copyright: `Copyright 2026 Erik Sutton and OpenInstaCine contributors`
- See `LICENSE`, `NOTICE`, and `THIRD-PARTY-NOTICES.md` for full license terms and third-party attributions.

### Trademark Disclaimer

This project is **not affiliated with, endorsed by, or supported by Insta360** or OpenCapture. "Insta360" and "Luna" are trademarks of their respective owners and are used solely to identify compatible hardware.
