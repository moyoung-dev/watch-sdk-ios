# Da Fit Watch · Swift Sample

[English](README.md) · 简体中文 · [下载离线指南（HTML）](https://github.com/moyoung-dev/watch-sdk-ios/releases/download/v3.20.0/MoYoung-Watch-iOS-Guide-3.20.0.html)

用 iPhone 扫描附近的手表，连接后自动读取电量，再从功能目录运行 Swift 示例。设备、功能和日志三页共用 [DeviceSession](WatchSample/DeviceSession.swift)。SDK 3.20.0，SwiftUI，Sample 最低 iOS 16。开发环境为 Xcode 26.3。

<img src="../screenshots/zh-Hans-device.png" width="31%" alt="设备"> <img src="../screenshots/zh-Hans-features.png" width="31%" alt="功能"> <img src="../screenshots/zh-Hans-logs.png" width="31%" alt="日志">

## 打开工程

示例已手动集成 SDK，无需运行 `pod install`。在自己的 App 中使用 CocoaPods 时，请参阅[接入说明](../README_CN.md#cocoapods-github)。

- **打开工程**　克隆仓库或解压 ZIP 后，打开 `sample/WatchSample.xcodeproj`，选择 `WatchSample`。保留与 sample/ 同级的 [sdk/](../sdk/) 目录，已包含 CRPSmartBand.xcframework 和配套依赖，无需下载依赖或编译 SDK 源码。
- **模拟器**　选择 iOS 16 或更新的 iPhone 模拟器，按 ⌘R。右上角显示“模拟演示”。模拟器不加载真机 SDK，使用[演示值](WatchSample/SimulatorExamples.swift)模拟配对、读写和重连。截图来自模拟器。
- **真机**　先配置[本地签名](#本地签名)。连接 iPhone，选择真机后按 ⌘R。示例不包含签名证书或描述文件。语言跟随系统，也可在 Scheme → Run → Options 中选择简体中文或英文。

**真机必需配置**　SDK 3.20.0 初始化蓝牙时启用状态恢复。[App 的 Info.plist](WatchSample/Info.plist) 已在 `UIBackgroundModes` 中声明 `bluetooth-central`。集成到其他 App 时，在 App Target → Signing & Capabilities → Background Modes 勾选 **Uses Bluetooth LE accessories**，并保留蓝牙用途说明 `NSBluetoothAlwaysUsageDescription`。即使只在前台扫描，缺少该后台模式也会导致初始化崩溃。

## 本地签名

真机调试时，在 `WatchSample.xcodeproj` 旁创建 `Signing.local.xcconfig`，将下面的占位符换成自己的 Apple 开发团队 ID。已有的 Bundle ID 可用时，省略第二行。

```xcconfig
DEVELOPMENT_TEAM = <TEAM_ID>
PRODUCT_BUNDLE_IDENTIFIER = com.example.mywatch
```

[共享配置](Signing.xcconfig)会在 Debug 和 Release 中自动读取此文件。只在本地文件里改团队和 Bundle ID，避免 Xcode 把它们写回共享工程。Git 已忽略此文件，模拟器无需配置签名。

## 首次连接

1. 打开蓝牙，在“设备”页点“扫描手表”并允许蓝牙访问。收到 `didBluetoothState(.poweredOn)` 后扫描 10 秒。拒绝授权后按页面提示进入设置。若已有绑定记录，SDK 可能自动重连。
2. 扫描列表按 RSSI 从强到弱排序，同一设备重复上报时更新原有行。信号相同按 MAC 地址排序，无有效信号的设备排在最后。连接前请核对手表名称和完整 MAC 地址。提前选择会先执行 `interruptScan()` 再调用 `connet`。收到 `receiveConnectConfirm(.wairPair)` 时核对设备，再决定是否允许配对。
3. 等待 `didState(.connected)`。示例自动调用 `getBattery`，成功后显示电量百分比。服务发现时的 `.syncing` 不能作为连接就绪信号。
4. 在“功能”页搜索 `getGoal` 或“步数目标”，进入详情点“查询”。建议先读出原值。确认修改后先执行 `setGoal`，等待约 0.8 秒再调用 `getGoal`，核对手表实际返回值。
5. 在“日志”页按方法名或事件类型筛选，核对 API、回调、结果和错误。点“复制”复制当前筛选内容，长按可复制单条。内存最多保留 250 条，复制内容限本机，5 分钟后过期。日志记录调用和回调状态，隐藏步数、健康明细、设备标识和固件返回的文本。
6. 点“断开连接”保留绑定，点“重新连接上次的手表”调用 `reConnet`。如需移除绑定，在已连接状态点“解除绑定”并二次确认。示例通过 `remove` 清除 SDK 的本地绑定。系统蓝牙中的通话配对按机型另行处理。

## 按指南使用功能页

按 iOS 指南 §2、§4–10 的顺序组织 78 个模块。完整的[功能索引](EXAMPLES.md)列出 364 个方法声明（含两组重载）和 80 个代理回调，逐项链接中英文指南与 Swift 源码。§1 和 §3 的接入说明由工程配置和快速开始覆盖。

在功能页按章节筛选，输入中文、英文或方法名。点击详情页顶部方法名展开全部操作，也可横向滑动选择同组方法。参数名与 SDK 签名对应。枚举用菜单选择，整数数组用逗号分隔，列表可增减行。图片、二进制和升级包由系统文件选择器导入，副本放在 App 临时目录，下次启动清理。

| 章节 | 建议尝试 |
| --- | --- |
| §2、§4 会话和连接 | 在设备页触发扫描、配对、断开和重连。功能页搜索 `didState` 查看状态。调试用 `showLog` 默认关闭，开启后 SDK 可能向控制台输出敏感内容。 |
| §5 设备设置 | 搜索 `getQuickView`，查询后切换至 `setQuickView`，调整开关并确认。点回读入口，再执行查询。`getLanguage` 分别显示当前语言和支持列表。 |
| §6 健康与运动 | 执行 `setStartSingleHR`，在下方查看 `receiveHeartRate`，用 `setStopSingleHR` 停止。用 `getAutoO2Data` 区分今天和昨天的回调。 |
| §7 提醒与消息 | 先用 `getAlarms` 读取闹钟，再用 `setAlarm` 编辑编号、时间和重复日，写入后回读。 |
| §8 表盘与交互 | 打开 `getNewWatchFaceTagList` 的前置查询，获取版本、模板、平台和相应市场版本。回到表单核对参数，按标签查 `getNewWatchFaceList`，再按编号查 `getNewWatchFaceInfo`。本地表盘可选 `startChangeWatchFaceFromFile`，查看 `receiveUpgradeScreen`。联系人写入先查 `getContactProfile`。 |
| §9 固件 | `getSoftver`、`getMac` → `checkLatest`。Nordic 和杰理共用 `startUpgrede` 或 `startUpgradeFromFile`，进度看 `receiveUpgrede`，停止用 `stopUpgrade`。仅对匹配的测试手表和固件执行，保持供电。汉天下升级请用 `getOTAMac` 返回的升级地址。其他平台按指南选择专用入口。 |
| §10 扩展 | 先用 `getOfflineMapProfile` 确认可用层级，再为 `startOfflineMapTransfer` 按层级选择文件，查看进度和完成回调。手表发起的 AI、天气等请求可在对应模块查看，再使用同组发送方法回复。 |

## 回调与验证范围

- [真机调用](WatchSample/WatchExamples.swift)和[代理方法](WatchSample/DelegateExamples.swift)共用[会话逻辑](WatchSample/GuideSession.swift)。普通请求等待首个回调最多 30 秒，传输等待上限为 10 分钟。页面超时不会主动终止设备操作，请先核对手表状态。没有完成回调的命令只显示已发送。86 个操作提供对应的回读入口。代理事件随时可到达，详情显示最近一次结果及接收时间，长数组和二进制数据会缩略显示。
- 查询对象仅在本次连接内复用。断开后需要重新查询。模拟器提供演示值，可在事件详情点“模拟回调”，不会调用真实 SDK。功能依赖机型、固件、服务权限和文件格式，工程不附带固件、地图、服务凭据或 AI 后端。
- 在 sample 目录执行 `python3 Tests/verify_examples.py`，核对双语指南、目录和 Swift 调用位置。同时核对 XCFramework 真机和模拟器接口中的 SDK 方法名、重载数量和代理回调。移动源码后加 `--write` 更新索引。该检查不验证设备响应。

## 构建和验证

Xcode 从 `../sdk/CRPSmartBand.xcframework` 选择并嵌入真机切片。模拟器构建排除主库和占位依赖。真机构建通过 [embed-device-frameworks.sh](embed-device-frameworks.sh) 嵌入 SpeexKit、JLBmpConvertKit、JLLogHelper、RTKOTASDK、RTKLEFoundation。OTAFramework 只供编译使用，不嵌入 App。请保持依赖版本匹配，避免重复添加。发布或转交二进制文件前须确认授权范围。

启动一个 iPhone 模拟器后，在 sample 目录运行 `./Tests/check-simulator.sh`，可用示例参数检查所有操作的输入校验、代理事件显示、OTA 地址和断连状态处理。该脚本不发送设备指令。

选择 iPhone 模拟器后按 ⌘U 运行[中英文界面测试](Tests/WatchSampleUITests.swift)。模拟器测试不能验证真实 BLE、签名和固件。真机验收请记录 iOS 版本、测试手表型号、固件版本、预期与实际回调，另测拒绝授权、取消扫描和意外断连。
