# OpenInstaCine — Android 9 (API 28) Build

Private fork/snapshot of [erik-sutton95/OpenInstaCine](https://github.com/erik-sutton95/OpenInstaCine) modified to lower the minimum Android requirement from **Android 10 (API 29)** to **Android 9 (API 28)**.

- Upstream `OpenInstaCine` commit: `2e1e70dd2a61eb5258876978cdd85310f8f50006`
- Pinned `OpenCine` commit: `4e07b59080e6cce38b916fc25f5d8023e1bd3570`
- Corresponding `OpenCine` patch: [`patches/opencine-android9.patch`](patches/opencine-android9.patch)

## Why Android 9 (API 28) is the floor

The official `swift-6.3.3-RELEASE_android` SDK (`swift-sdk.json`) only ships target triples from `android28` through `android36`. Supporting Android 8 or lower would require rebuilding the Swift compiler, stdlib, and Foundation from source.

## Summary of Changes

### OpenInstaCine
- Lowered `minSdk` from `29` to `28` in `Apps/Android/app/build.gradle.kts` and `Apps/Android/monitor/build.gradle.kts`.
- Added `WRITE_EXTERNAL_STORAGE` (`android:maxSdkVersion="28"`) in `Apps/Android/monitor/src/main/AndroidManifest.xml` for Android 9 `MediaStore` saves (`MediaShare.kt` already guards API 29+ columns).
- Switched `TARGET` to `aarch64-unknown-linux-android28` in `scripts/ci-install-swift-android.sh`.

### OpenCine (`patches/opencine-android9.patch`)
- Lowered `minSdk` from `29` to `28` across all 20 Android library modules.
- Switched default Swift target to `aarch64-unknown-linux-android28` in `scripts/android-stage-swift-core.sh`.
- **Wi-Fi join fallback** (`CameraApJoiner.kt`, `SharedWiFiPath.kt`): Added `WifiManager` + `WifiConfiguration` fallback below API 29 (since `WifiNetworkSpecifier` requires API 29).
- **Wi-Fi low-latency lock** (`WifiLowLatencyLock.kt`): Falls back to `WIFI_MODE_FULL_HIGH_PERF` below API 29.
- **Live feed renderer** (`MonitorLiveFeedHost.kt`, `NativeVulkanFeedSession.kt`): Routes API 28 through the built-in `NativeGlesFeedSession` (OpenGL ES 3.0) and guards the API 29 `ImageReader.newInstance(..., usage)` overload.
- **Thermal status APIs** (`NativeGlesFeedSession.kt`, `NativeVulkanFeedSession.kt`, `StreamDeviceWarnings.kt`): Guarded `PowerManager.currentThermalStatus` and thermal status listeners with `Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q`.
- **UI / Gesture / Cutout fixes** (`MonitorAssistPalette.kt`, `MonitorCompactTelemetryRow.kt`, `MonitorZoomRuler.kt`, `MonitorAppRoot.kt`):
  - Replaced `MotionEvent.getRawX(index)` / `getRawY(index)` on API 28 with `rawX + (getX(index) - x)` / `rawY + (getY(index) - y)`.
  - Replaced `DisplayCutout.boundingRectTop` on API 28 with `boundingRects`.
  - Avoided `android.graphics.Insets` below API 30 in `MonitorZoomRuler.kt`.
  - Guarded `window.isNavigationBarContrastEnforced` with `SDK_INT >= Q`.

## Rebuild Instructions

```bash
# 1. Check out pinned OpenCine next to this repo and apply the patch
./scripts/checkout-opencine.sh
git -C ../OpenCine apply "$(pwd)/patches/opencine-android9.patch"

# 2. Configure Swift 6.3.3 + Android SDK + NDK 27c + NDK 28.2.13676358 + platform android-37.1
export ANDROID_NDK_HOME="$ANDROID_HOME/ndk/27.2.12479018"
./scripts/ci-install-swift-android.sh

# 3. Build signed APK (set ANDROID_KEYSTORE_* env vars for your own keystore)
cd Apps/Android
SWIFT_ANDROID_TARGET=aarch64-unknown-linux-android28 ./gradlew :app:assembleRelease
```

## Notes
- Release APK (`v0.2.0-android9`) is published on the Releases page of this repository.
- Built with a local self-signed keystore; uninstall any official Play/sideload build before installing.
- Verified via Gradle build, full multi-module Android Lint (`0 errors`), `:opencine:platform:testDebugUnitTest`, `aapt2`, `llvm-readelf` (all 22 `.so` files API ≤ 28), `apksigner verify`, and ML Kit `ComponentRegistrar` check. Not yet tested on a physical Android 9 device or Insta360 Luna camera.
