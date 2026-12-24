# Da Fit Watch iOS SDK

[English](README.md) · **简体中文**

[![SDK](https://img.shields.io/badge/SDK-3.20.0-3157B7)](sdk/)
![iPhone](https://img.shields.io/badge/iPhone-arm64-14775B)
![Sample](https://img.shields.io/badge/SwiftUI_Sample-iOS_16%2B-14775B)

**MO YOUNG LIMITED** 提供的 SDK 可通过低功耗蓝牙将支持的 **Da Fit 智能手表**接入 iOS 应用。本仓库包含 CRPSmartBand.xcframework、SwiftUI 示例和双语开发指南。示例按 78 个功能模块组织，涵盖设备设置、健康运动、消息提醒、表盘传输和固件升级。

[开发指南](https://moyoung-dev.github.io/watch-sdk-ios/#home) · [接口速查](https://moyoung-dev.github.io/watch-sdk-ios/#接口速查) · [常见问题](https://moyoung-dev.github.io/watch-sdk-ios/#12-常见问题) · [下载离线指南（HTML）](https://github.com/moyoung-dev/watch-sdk-ios/releases/download/v3.20.0/MoYoung-Watch-iOS-Guide-3.20.0.html) · [下载 SDK 和示例](https://github.com/moyoung-dev/watch-sdk-ios/archive/refs/heads/main.zip)

<img src="screenshots/zh-Hans-device.png" width="30%" alt="设备扫描列表"> <img src="screenshots/zh-Hans-features.png" width="30%" alt="功能目录"> <img src="screenshots/zh-Hans-logs.png" width="30%" alt="调用和回调日志">

SDK 3.20.0 对应[固定版本指南](https://moyoung-dev.github.io/watch-sdk-ios/versions/3.20.0/#home)。用浏览器打开下载的 HTML 文件或 SDK 压缩包解压后的 `docs/index.html`，可以离线切换语言、搜索并复制代码。指南中的 Swift 源码链接需要联网，离线可用[功能索引](sample/EXAMPLES.md)查找源文件。

## 引入 SDK

同一个 App Target 只选一种接入方式。若从手动集成迁移，请先移除旧的 SDK 引用、专用搜索路径和嵌入脚本，避免重复加载。

### CocoaPods (GitHub)

使用完整的 Xcode 和 CocoaPods 1.12 或更高版本。在 Podfile 的 App Target 内加入以下一行。

```ruby
pod 'CRPSmartBand', :git => 'https://github.com/moyoung-dev/watch-sdk-ios.git', :tag => 'v3.20.0'
```

在 Podfile 所在目录执行 `pod install`，然后打开生成的 `.xcworkspace`。保留 Xcode 构建设置中的 `$(inherited)`。继续完成下方的蓝牙配置。

安装时会校验 SDK 文件，并在 Pod 工作目录中为五个动态依赖生成区分真机和模拟器的 XCFramework。请使用 Git 标签安装，`:path` 会跳过准备步骤。模拟器通过本机 Pods 目录加载 OTA 占位库，移动工程后请重新构建。蓝牙和厂商功能需在真机上验证。

### 手动集成

1. 复制完整的 [sdk/](sdk/) 目录。在 App Target → General → Frameworks, Libraries, and Embedded Content 中添加 [CRPSmartBand.xcframework](sdk/CRPSmartBand.xcframework/)，选择 **Embed & Sign**。Xcode 会根据目标平台选择切片，无需再添加内部的单个 framework。
2. 在 Framework Search Paths → **Any iOS Device SDK** 下添加真机依赖目录，例如 `$(PROJECT_DIR)/sdk`。按下表配置厂商库。若其他 SDK 使用相同的库，先核对[依赖与共存说明](https://moyoung-dev.github.io/watch-sdk-ios/#dependencies)，同名动态库只嵌入一份。

| 框架 | 版本 | 真机配置 |
| --- | --- | --- |
| CRPSmartBand.xcframework | 3.20.0 | arm64，Embed & Sign |
| SpeexKit、JLBmpConvertKit、JLLogHelper | 1.0 | 仅真机嵌入并签名 |
| RTKOTASDK、RTKLEFoundation | 1.14.0 | 配套使用，仅真机嵌入并签名 |
| OTAFramework | 1.0 | 保留在搜索路径中供编译器导入。主库已静态链接，无需再次链接或嵌入 |

**模拟器**　XCFramework 包含 arm64 和 x86_64 模拟器切片。需要编译链接 SDK 时，将 **Any iOS Simulator SDK** 的搜索路径设为 `$(PROJECT_DIR)/sdk/SimulatorDependencies`。若模拟器 App 加载主库，还需仅为模拟器嵌入该目录中的六个占位框架。它们只提供链接符号，不能执行厂商功能，也不能放入真机归档。示例通过条件编译使用演示数据，不加载 SDK。

### 两种方式都需要的配置

1. 在 Info.plist 中用 `NSBluetoothAlwaysUsageDescription` 说明蓝牙用途。在 Signing & Capabilities → Background Modes 中启用 **Uses Bluetooth LE accessories**。SDK 3.20.0 使用蓝牙状态恢复，缺少 [bluetooth-central](sample/WatchSample/Info.plist) 会导致初始化崩溃。
2. 在 Swift 中写入 `import CRPSmartBand`，通过 `CRPSmartBandSDK.sharedInstance` 获取共享实例。参考 [DeviceSession](sample/WatchSample/DeviceSession.swift) 设置代理并处理连接状态。

## 运行示例

1. 用 Xcode 打开 `sample/WatchSample.xcodeproj`，选择 **WatchSample**。示例最低 iOS 16，已在 Xcode 26.3 上构建。真机运行前按[本地签名说明](sample/README_CN.md#本地签名)配置自己的团队，选择 iPhone 后按 ⌘R。
2. 打开蓝牙，在**设备 → 扫描手表**中授权。核对名称和完整 MAC 地址，再选择测试手表并确认配对。
3. 等待 `didState(.connected)`。示例自动调用 `getBattery`，在设备页显示电量百分比。
4. 在**功能**页搜索 `getGoal` 并执行查询，在**日志**页查看回调。结束后选择**设备 → 断开连接**。

实际功能取决于机型、固件和服务权限。仅使用与测试手表匹配的文件。表盘传输、固件升级和蓝牙通信需在真机验证。详见[示例运行说明](sample/README_CN.md)。

## 示例索引

[完整索引](sample/EXAMPLES.md)收录 364 个方法声明和 80 个代理回调。

| 指南 | Swift |
| --- | --- |
| [§2 设备能力](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDevicePlatformInfo) | [`getDevicePlatformInfo`](sample/WatchSample/WatchExamples.swift#L172) |
| [§4 扫描手表](https://moyoung-dev.github.io/watch-sdk-ios/#use-scan) | [`scan`](sample/WatchSample/DeviceSession.swift#L138) |
| [§4 连接手表](https://moyoung-dev.github.io/watch-sdk-ios/#use-connet) | [`connet`](sample/WatchSample/DeviceSession.swift#L199) |
| [§4 连接状态](https://moyoung-dev.github.io/watch-sdk-ios/#callback-didState) | [`didState`](sample/WatchSample/DeviceSession.swift#L380) |
| [§5 电量](https://moyoung-dev.github.io/watch-sdk-ios/#use-getBattery) | [`getBattery`](sample/WatchSample/WatchExamples.swift#L236) |
| [§5 校时](https://moyoung-dev.github.io/watch-sdk-ios/#use-setTime) | [`setTime`](sample/WatchSample/WatchExamples.swift#L247) |
| [§5 步数目标](https://moyoung-dev.github.io/watch-sdk-ios/#use-getGoal) | [`getGoal`](sample/WatchSample/WatchExamples.swift#L258) |
| [§5 抬腕亮屏](https://moyoung-dev.github.io/watch-sdk-ios/#use-setQuickView) | [`setQuickView`](sample/WatchSample/WatchExamples.swift#L343) |
| [§5 手表语言](https://moyoung-dev.github.io/watch-sdk-ios/#use-getLanguage) | [`getLanguage`](sample/WatchSample/WatchExamples.swift#L307) |
| [§6 当天步数](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSteps) | [`getSteps`](sample/WatchSample/WatchExamples.swift#L481) |
| [§6 睡眠](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSleepData) | [`getSleepData`](sample/WatchSample/WatchExamples.swift#L526) |
| [§6 心率测量](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStartSingleHR) | [`setStartSingleHR`](sample/WatchSample/WatchExamples.swift#L578) |
| [§6 血氧记录](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAutoO2Data) | [`getAutoO2Data`](sample/WatchSample/WatchExamples.swift#L662) |
| [§7 闹钟](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAlarms) | [`getAlarms`](sample/WatchSample/WatchExamples.swift#L1063) |
| [§7 饮水目标](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDrinkWaterGoal) | [`getDrinkWaterGoal`](sample/WatchSample/WatchExamples.swift#L1169) |
| [§8 表盘市场标签](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNewWatchFaceTagList) | [`getNewWatchFaceTagList`](sample/WatchSample/WatchExamples.swift#L1314) |
| [§8 表盘传输](https://moyoung-dev.github.io/watch-sdk-ios/#use-startChangeWatchFaceFromFile) | [`startChangeWatchFaceFromFile`](sample/WatchSample/WatchExamples.swift#L1392) |
| [§8 联系人容量](https://moyoung-dev.github.io/watch-sdk-ios/#use-getContactProfile) | [`getContactProfile`](sample/WatchSample/WatchExamples.swift#L1580) |
| [§9 固件版本](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSoftver) | [`getSoftver`](sample/WatchSample/WatchExamples.swift#L1721) |
| [§9 在线升级](https://moyoung-dev.github.io/watch-sdk-ios/#use-startUpgrede) | [`startUpgrede`](sample/WatchSample/WatchExamples.swift#L1749) |
| [§10 运动轨迹](https://moyoung-dev.github.io/watch-sdk-ios/#use-getGPSDataRecordList) | [`getGPSDataRecordList`](sample/WatchSample/WatchExamples.swift#L1829) |
| [§10 离线地图](https://moyoung-dev.github.io/watch-sdk-ios/#use-getOfflineMapProfile) | [`getOfflineMapProfile`](sample/WatchSample/WatchExamples.swift#L1885) |
| [§10 AI能力](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAISupport) | [`getAISupport`](sample/WatchSample/WatchExamples.swift#L1934) |

## 支持与许可

[版本说明](CHANGELOG.md) · [技术支持](SUPPORT.md) · [报告安全问题](SECURITY.md)

[示例与文档版权声明](LICENSE) · [SDK 商业许可](https://cdn.moyoung.com/HTML/sdk-license.html) · [第三方声明](THIRD_PARTY_NOTICES.txt)