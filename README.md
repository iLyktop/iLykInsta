<div align="center">

<img src="docs/assets/icon.png" alt="iLykInsta Icon" width="96" height="96" />

# iLykInsta

**专为 Android 9 与智能手表小屏打造的轻量化 Insta360 Luna Ultra 伴侣应用**

[![简体中文](https://img.shields.io/badge/语言-简体中文-blue?style=flat-square)](README.md)
[![English](https://img.shields.io/badge/Language-English-lightgrey?style=flat-square)](README.en.md)

[![Release](https://img.shields.io/github/v/release/iLyktop/iLykInsta?style=flat-square&label=最新版本&color=00b894)](https://github.com/iLyktop/iLykInsta/releases/latest)
[![Android](https://img.shields.io/badge/Android-9%2B%20(API%2028)-3DDC84?style=flat-square&logo=android&logoColor=white)](https://github.com/iLyktop/iLykInsta/releases/latest)
[![ABI](https://img.shields.io/badge/架构-arm64--v8a-informational?style=flat-square)](https://github.com/iLyktop/iLykInsta/releases/latest)
[![License](https://img.shields.io/badge/开源协议-Apache%202.0-orange?style=flat-square)](LICENSE)

基于 [erik-sutton95/OpenInstaCine](https://github.com/erik-sutton95/OpenInstaCine) 深度适配的非官方 **Android 9 (API 28) & 手表小屏兼容版**  
维护者：**iLyk**（[www.iLyk.top](https://www.iLyk.top) · GitHub [@iLyktop](https://github.com/iLyktop)）

</div>

---

## ✨ 为什么做这个分支？

官方 Insta360 客户端体积动辄 **2 GB+**，且对旧系统与安卓手表并不友好；而原版开源项目 `OpenInstaCine` 最低仅支持 Android 10（API 29），在 Android 9 设备和手表小屏上会直接无法安装、启动闪退、界面裁切或媒体导出失败。

**iLykInsta** 在保留核心监看与媒体导出的基础上，专门针对 **Android 9 老设备与安卓智能手表** 做了系统级兼容与实机调试：

- 🪶 **轻量纯粹**：安装包仅约 **90 MB**，专注连接相机、实时图传与相册浏览/导出。
- 👆 **长按图片/视频快捷操作**：针对圆形表盘与大 R 角屏幕，在照片和视频预览界面直接**长按画面中央**即可弹出居中大按钮菜单，一键「保存 / 导出」或「从相机删除」，不再费力戳屏幕角落。
- ⌚ **手表小屏友好**：内置小屏自适应缩放（`LocalDensity`）与窄屏单列布局，彻底解决配对页与菜单按钮显示不全的问题。
- 📱 **真正兼容 Android 9**：全量排查并降级保护 Android 10+ 专属 API，Android 9 上自动走 OpenGL ES 渲染，稳定启动不闪退。
- 🌐 **简繁中文自适应**：内置简体中文与繁体中文双语界面，自动跟随系统语言切换，海外系统回退英文。
- 📸 **照片 & 视频一键导出相册**：修复 Android 9 下相机 Wi-Fi 路由、媒体缓存校验与相册写入问题，照片与视频直接导出至系统相册并立即可见。

---

## 📦 下载与安装

前往 [**Releases 页面**](https://github.com/iLyktop/iLykInsta/releases/latest) 下载最新的 `iLykInsta-0.1.2-android9-arm64.apk` 直接安装即可。

| 项目 | 参数 |
| :--- | :--- |
| **应用名称** | `iLykInsta` |
| **包名 (Package ID)** | `top.iLyk.insta360`（与原版独立共存） |
| **支持系统** | Android 9.0 (API 28) 及以上 |
| **支持架构** | `arm64-v8a` |
| **适配机型** | Insta360 Luna Ultra |
| **相册导出路径** | 照片：`Pictures/iLykInsta/` · 视频：`Movies/iLykInsta/` |

> **提示**：首次在 Android 9 手表/手机上打开时，请授予**位置权限**（用于蓝牙/Wi-Fi 发现相机）与**存储读写权限**（用于导出照片和视频到系统相册）。

---

## 🔧 相对上游 OpenInstaCine 的主要修改

依据 **Apache License 2.0 第 4(b) 条**，本分支基于上游 `OpenInstaCine`（`sideload-v0.1.0-2`）及 `OpenCine` 进行了以下显著修改（完整 Diff 见 [`patches/`](patches/) 目录）：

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
5. **合规更名与署名标注**
   - 更名为 `iLykInsta`、包名调整为 `top.iLyk.insta360`，在应用设置页、法律声明与内置 `NOTICE` 中均完整保留上游出处与本分支修改说明。

---

## 🛠️ 源码与补丁结构

- `Apps/Android/`：已打好 Android 9 适配补丁的 Android 端完整工程源码。
- `patches/OpenInstaCine-android9.patch`：相对上游 `OpenInstaCine`（`482d386`）的完整差异补丁。
- `patches/OpenCine-android9.patch`：相对上游 `OpenCine`（`4c9b70d`）的完整差异补丁。
- 构建时需配合同级目录的已打补丁 `OpenCine` 仓库，并通过环境变量 `PREBUILT_SWIFT_JNI_DIR` 指向 `arm64-v8a` 的 Swift JNI 动态库目录（或使用 Swift Android SDK 自行编译）。

---

## 📄 开源协议与致谢

本项目为基于 **OpenInstaCine** 与 **OpenCine** 的衍生作品，继续遵循 **[Apache License 2.0](LICENSE)** 协议开源：

- **上游原仓库**：[https://github.com/erik-sutton95/OpenInstaCine](https://github.com/erik-sutton95/OpenInstaCine)
- **原始版权声明**：`Copyright 2026 Erik Sutton and OpenInstaCine contributors`
- **完整协议与第三方声明**：请参阅 [`LICENSE`](LICENSE)、[`NOTICE`](NOTICE) 与 [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md)。

### 商标免责声明

本项目为个人开源适配作品，**与 Insta360（影石创新）及 OpenCapture 无任何官方关联、背书或支持关系**。"Insta360" 与 "Luna" 均为其各自所有者的商标，在此仅用于说明兼容硬件设备。
