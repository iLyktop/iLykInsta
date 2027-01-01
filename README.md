<div align="center">

<img src="docs/assets/icon.png" alt="iLykInsta Icon" width="96" height="96" />

# iLykInsta

**专为 Android 9、智能手表小屏与 iOS 自签打造的轻量化 Insta360 Luna Ultra 伴侣应用**

[![简体中文](https://img.shields.io/badge/语言-简体中文-blue?style=flat-square)](README.md)
[![English](https://img.shields.io/badge/Language-English-lightgrey?style=flat-square)](README.en.md)

[![Release](https://img.shields.io/github/v/release/iLyktop/iLykInsta?style=flat-square&label=最新版本&color=00b894)](https://github.com/iLyktop/iLykInsta/releases)
[![Android](https://img.shields.io/badge/Android-9%2B%20(API%2028)-3DDC84?style=flat-square&logo=android&logoColor=white)](https://github.com/iLyktop/iLykInsta/releases/tag/v0.1.3-android9)
[![iOS](https://img.shields.io/badge/iOS-17.0%2B%20IPA-000000?style=flat-square&logo=apple&logoColor=white)](https://github.com/iLyktop/iLykInsta/releases/tag/v0.1.3-ios)
[![ABI](https://img.shields.io/badge/架构-arm64-informational?style=flat-square)](https://github.com/iLyktop/iLykInsta/releases)
[![License](https://img.shields.io/badge/开源协议-Apache%202.0-orange?style=flat-square)](LICENSE)

基于 [erik-sutton95/OpenInstaCine](https://github.com/erik-sutton95/OpenInstaCine) 深度适配的非官方 **Android 9 / 手表小屏 & iOS 自签全平台版**  
维护者：**iLyk**（[www.iLyk.top](https://www.iLyk.top) · GitHub [@iLyktop](https://github.com/iLyktop)）

</div>

---

## ✨ 为什么做这个分支？

官方 Insta360 客户端体积动辄 **2 GB+**，对旧系统与安卓手表并不友好；而原版开源项目 `OpenInstaCine` 公开 Releases **仅提供 Android 10+ (API 29) 的 APK**，既不支持 Android 9 和手表小屏，也没有对外提供可直接自签安装的 iOS IPA 包（更不支持免费 Apple ID 7 天自签）。

**iLykInsta** 在保留核心监看与媒体导出的基础上，同时打通了 **Android 9 / 智能手表** 与 **iOS 自签** 双端体验：

- 🍎 **首发开箱即用的 iOS 自签 IPA（支持免费 Apple ID 与付费证书/巨魔）**：原版 Releases 仅发布了安卓端，本仓库通过 GitHub Actions 首次提供可直接签名安装的轻量化 **17 MB** iOS `.ipa`，移除嵌套 Watch 避免多 App ID 冲突，并独创**免费 Apple ID 手动连 Wi-Fi 引导模式**（零付费权限报错，蓝牙唤醒相机 Wi-Fi 后自动复制密码，连上切回即自动拉流）。
- 🪶 **轻量纯粹**：Android 包仅约 **90 MB**、iOS 包仅 **17 MB**，专注连接相机、实时图传、云台控制与相册浏览/导出。
- 👆 **手表长按图片/视频快捷操作**：针对圆形表盘与大 R 角屏幕，在照片和视频预览界面直接**长按画面中央**即可弹出居中大按钮菜单，一键「保存 / 导出」或「从相机删除」，不再费力戳屏幕角落。
- ⌚ **手表小屏友好**：Android 端内置小屏自适应缩放（`LocalDensity`）与窄屏单列布局，彻底解决配对页与菜单按钮显示不全的问题。
- 📱 **真正兼容 Android 9**：全量排查并降级保护 Android 10+ 专属 API，Android 9 上自动走 OpenGL ES 渲染，稳定启动不闪退。
- 🌐 **Android 简繁中文自适应**：内置简体中文与繁体中文双语界面，自动跟随系统语言切换，海外系统回退英文。
- 📸 **照片 & 视频一键导出相册**：修复 Android 9 下相机 Wi-Fi 路由、媒体缓存校验与相册写入问题，照片与视频直接导出至系统相册并立即可见。

---

## 📦 一键下载与安装

> 直接点击下方对应版本即可一键下载，或前往 [**全部 Releases 页面**](https://github.com/iLyktop/iLykInsta/releases) 查看历史版本与 SHA-256 校验文件。

| 平台 / 版本 | 适用设备与安装方式 | 一键直链下载 |
| :--- | :--- | :---: |
| **Android 9+ / 智能手表** | Android 9.0 (API 28)+ 手机与安卓手表，下载直接安装 | [**⬇️ 下载 APK (v0.1.3)**](https://github.com/iLyktop/iLykInsta/releases/download/v0.1.3-android9/iLykInsta-0.1.3-android9-arm64.apk) |
| **iOS 17+（免费 Apple ID 自签版）** | **AltStore / SideStore / Sideloadly / 爱思助手 / 免费 7 天个人账号**（已剥离付费权限，签名零报错） | [**⬇️ 下载免费自签 IPA (v0.1.3)**](https://github.com/iLyktop/iLykInsta/releases/download/v0.1.3-ios/iLykInsta-0.1.3-ios-free-appleid.ipa) |
| **iOS 17+（付费证书 / 巨魔版）** | **付费开发者证书 / 购买的自签证书（轻松签、全能签等）/ TrollStore 巨魔**（保留 Hotspot 一键自动切网） | [**⬇️ 下载完整自签 IPA (v0.1.3)**](https://github.com/iLyktop/iLykInsta/releases/download/v0.1.3-ios/iLykInsta-0.1.3-ios-unsigned.ipa) |

### 基本参数

| 项目 | Android 端 | iOS 端 |
| :--- | :--- | :--- |
| **应用名称** | `iLykInsta` | `iLykInsta` |
| **包名 / Bundle ID** | `top.iLyk.insta360`（与原版独立共存） | `top.iLyk.insta360`（与原版独立共存） |
| **最低系统要求** | Android 9.0 (API 28)+ | iOS 17.0+（iPhone / iPad） |
| **支持架构** | `arm64-v8a` | `arm64` 真机 |
| **适配机型** | Insta360 Luna Ultra | Insta360 Luna Ultra |
| **导出 / 存储** | 照片：`Pictures/iLykInsta/` · 视频：`Movies/iLykInsta/` | 直接保存至系统「照片」或文件共享 |

> **Android 9 首次使用提示**：请授予**位置权限**（用于蓝牙/Wi-Fi 发现相机）与**存储读写权限**（用于导出照片和视频到系统相册）。
>
> **iOS 自签使用提示**：
> - **免费 Apple ID 7 天自签**：下载 `free-appleid.ipa` 用 AltStore / SideStore / Sideloadly / 爱思助手签名安装；配对时先通过蓝牙唤醒相机 Wi-Fi，App 会自动弹出相机 Wi-Fi 名称与密码并自动复制密码，在「设置 → 无线局域网」连上后切回 `iLykInsta` 即可自动开始图传。
> - **付费证书 / 巨魔安装**：下载 `unsigned.ipa` 重签（证书勾选 **Hotspot Configuration** 与 **Access WiFi Information** 即可一键自动切网；若证书未勾选，App 运行时也会自动切换为手动连 Wi-Fi 引导模式）。

---

## 🔧 相对上游 OpenInstaCine 的主要修改

依据 **Apache License 2.0 第 4(b) 条**，本分支基于上游 `OpenInstaCine`（`sideload-v0.1.0-2`）及 `OpenCine` 进行了以下显著修改（完整 Diff 见 [`patches/`](patches/) 目录与 Git 提交记录）：

1. **Android 9 (API 28) 系统 API 降级兼容**
   - 将全工程 Android 模块的 `minSdk` 由 `29` 降至 `28`。
   - 对所有 Android 10+ 专属 API 添加版本守卫（`isNavigationBarContrastEnforced`、`PowerManager.currentThermalStatus`、`VibrationEffect.createPredefined`、`MotionEvent.getRawX/Y(index)`、`android.graphics.Insets`、`WIFI_MODE_FULL_LOW_LATENCY`、五参数 `ImageReader.newInstance` 等）。
   - 将 Vulkan 渲染路径限制为 API 29+，Android 9 设备自动切换至 OpenGL ES 实时预览。
2. **Android 9 相机 Wi-Fi 连接与 HTTP 传输修复**
   - 在 `Build.VERSION.SDK_INT < Q` 环境下补充传统 `WifiManager` 热点连接回退方案。
   - 强制将相机媒体 HTTP 请求（`192.168.42.1:80`）绑定到当前相机 Wi-Fi 的 `Network.socketFactory`，避免被蜂窝网络或默认路由劫持。
   - 修复并发传输状态竞态与本地缓存同步更新问题，放宽已落盘 HTTP 文件的严格尺寸校验。
3. **Android 9 照片与视频相册直写导出**
   - 在 Android 9 上主动申请运行时 `WRITE_EXTERNAL_STORAGE` 权限。
   - 绕过 Android 10+ `MediaStore` 分区存储写法，采用 64 KB 流式缓冲直接写入 `Pictures/iLykInsta/` 与 `Movies/iLykInsta/`，并通过 `MediaScannerConnection.scanFile()` 立即触发系统相册扫描入库。
4. **智能手表 / 小屏 UI 适配**
   - 在 `OpenInstaCineTheme` 中引入基于屏幕宽高的自适应 `LocalDensity` 缩放策略。
   - 宽度低于 `520dp` 的小屏/方屏设备强制采用单列纵向布局，避免配对页与设置项被截断。
   - 在照片与视频预览界面新增中央长按快捷菜单，支持一键保存/导出或从相机删除。
5. **iOS 自签 IPA 打包与免费 Apple ID 兼容**
   - 移除嵌套的 `OpenInstaCineWatch` 伴侣端依赖，避免各类 iOS 自签工具报多 App ID / 描述文件错误。
   - 新增 [`ManualWiFiJoinFallback.swift`](ios/OpenInstaCine/ManualWiFiJoinFallback.swift) 运行时权限检测与手动连 Wi-Fi 引导浮层（自动复制相机密码、跳转系统设置、检测 `192.168.42.x` 子网后自动接管拉流），彻底解决免费 Apple ID 无法签 `HotspotConfiguration` 权限的问题。
   - 新增 [`.github/workflows/ios-ipa.yml`](.github/workflows/ios-ipa.yml) 自动化流水线，一次编译同步输出免费 Apple ID 版（空 entitlements）与付费证书/巨魔版双 IPA 并发布至 GitHub Releases。
6. **合规更名与署名标注**
   - Android 与 iOS 双端统一更名为 `iLykInsta`、包名 / Bundle ID 调整为 `top.iLyk.insta360`，在应用设置页、法律声明与内置 `NOTICE` 中均完整保留上游出处与本分支修改说明。

---

## 🛠️ 源码与构建结构

- `Apps/Android/`：已打好 Android 9 与手表适配补丁的 Android 端完整工程源码。
- `ios/`：已适配 `iLykInsta` 品牌化、移除 Watch 嵌套并加入免费 Apple ID 手动连 Wi-Fi 引导的 iOS 原生 Swift / SwiftUI 工程。
- `.github/workflows/ios-ipa.yml`：GitHub Actions `macos-latest` 自动构建与双 IPA 发布流水线。
- `patches/OpenInstaCine-android9.patch`：Android 端相对上游 `OpenInstaCine`（`482d386`）的完整差异补丁。
- `patches/OpenCine-android9.patch`：相对上游 `OpenCine`（`4c9b70d`）的完整差异补丁。
- Android 本地构建需配合同级目录的已打补丁 `OpenCine` 仓库，并通过环境变量 `PREBUILT_SWIFT_JNI_DIR` 指向 `arm64-v8a` 的 Swift JNI 动态库目录；iOS 端可直接在 GitHub Actions 手动触发 **Build iOS IPA** 一键出包。

---

## 📄 开源协议与致谢

本项目为基于 **OpenInstaCine** 与 **OpenCine** 的衍生作品，继续遵循 **[Apache License 2.0](LICENSE)** 协议开源：

- **上游原仓库**：[https://github.com/erik-sutton95/OpenInstaCine](https://github.com/erik-sutton95/OpenInstaCine)
- **原始版权声明**：`Copyright 2026 Erik Sutton and OpenInstaCine contributors`
- **完整协议与第三方声明**：请参阅 [`LICENSE`](LICENSE)、[`NOTICE`](NOTICE) 与 [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md)。

### 商标免责声明

本项目为个人开源适配作品，**与 Insta360（影石创新）及 OpenCapture 无任何官方关联、背书或支持关系**。"Insta360" 与 "Luna" 均为其各自所有者的商标，在此仅用于说明兼容硬件设备。
