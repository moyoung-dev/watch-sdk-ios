# Swift Sample · 功能索引 / Example index

[中文说明](README_CN.md) · [English](README.md)

在功能页搜索方法名。点击指南链接查看用法，点击 Swift 跳转到真机实现。

Search Features by method name. Guide links open the corresponding example. Swift links point to device code.

## §2 单例与代理 · Singleton and delegate

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `receiveSDKLog` | 接收调试日志，导出前移除敏感字段 / Receive diagnostic logs and redact sensitive fields before export | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveSDKLog) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveSDKLog) | [Swift](WatchSample/DelegateExamples.swift#L8) |

## §2 设备能力 · Device capabilities

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getDevicePlatformInfo` | 读取芯片和平台，用于选择适配流程 / Read the platform and chip to select the device flow | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDevicePlatformInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDevicePlatformInfo) | [Swift](WatchSample/WatchExamples.swift#L172) |

## §4 扫描手表 · Scan for watches

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `didBluetoothState` | 蓝牙可用后开放扫描按钮 / Enable scanning when Bluetooth is powered on | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-didBluetoothState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-didBluetoothState) | [Swift](WatchSample/DeviceSession.swift#L355) |
| `scan` | 扫描 10 秒，分批显示新发现的设备 / Scan for ten seconds and display new discoveries in batches | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-scan) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-scan) | [Swift](WatchSample/DeviceSession.swift#L138) |
| `interruptScan` | 主动结束当前扫描，保留已发现列表 / End the scan and keep discoveries already received | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-interruptScan) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-interruptScan) | [Swift](WatchSample/DeviceSession.swift#L180) |

## §4 连接与重连 · Connect and reconnect

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `connet` | 连接用户选中的原始扫描对象 / Connect to the original discovery selected by the user | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-connet) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-connet) | [Swift](WatchSample/DeviceSession.swift#L199) |
| `didState` | 根据连接状态决定何时开放查询 / Use connection state to enable device queries | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-didState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-didState) | [Swift](WatchSample/DeviceSession.swift#L380) |
| `sendFirstConnect` | 首次建立连接后发送提示，重连时避免重复 / Send the first-connection prompt once, skipping reconnects | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendFirstConnect) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendFirstConnect) | [Swift](WatchSample/WatchExamples.swift#L183) |
| `reConnet` | 使用已保存的绑定记录重连 / Reconnect using the saved binding | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-reConnet) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-reConnet) | [Swift](WatchSample/DeviceSession.swift#L216) |
| `disConnet` | 断开当前连接并保留绑定记录 / Disconnect while keeping the binding | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-disConnet) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-disConnet) | [Swift](WatchSample/DeviceSession.swift#L303) |

## §4 查找已知外设 · Known peripherals

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getMac` | 从设备读取地址，避免输出完整标识 / Read the device address without logging the full identifier | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getMac) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getMac) | [Swift](WatchSample/WatchExamples.swift#L193) |
| `getConnectedBand` | 通过闭包取得系统已连接的外设 / Obtain connected system peripherals in a closure | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getConnectedBand) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getConnectedBand) | [Swift](WatchSample/WatchExamples.swift#L197) |
| `retrievePeripherals` | 按已保存的外设 UUID 查找候选设备 / Retrieve peripheral candidates by a saved UUID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-retrievePeripherals) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-retrievePeripherals) | [Swift](WatchSample/WatchExamples.swift#L201) |

## §4 配对确认 · Pairing confirmation

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `connectConfirm · [UInt8]` | 使用配对协议要求的六字节数据发起确认 / Request confirmation using six pairing bytes | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-connectConfirm) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-connectConfirm) | [Swift](WatchSample/WatchExamples.swift#L211) |
| `connectConfirmByRandomCode` | 用设备提示的随机码发起配对确认 / Request pairing with the code shown on the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-connectConfirmByRandomCode) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-connectConfirmByRandomCode) | [Swift](WatchSample/WatchExamples.swift#L215) |
| `setPairReply` | 发送用户的允许或拒绝选择 / Send the user’s allow or deny decision | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setPairReply) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setPairReply) | [Swift](WatchSample/DeviceSession.swift#L256) |
| `receiveConnectConfirm` | 根据等待、成功或失败刷新配对状态 / Update the pairing UI for pending, success or failure | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveConnectConfirm) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveConnectConfirm) | [Swift](WatchSample/DeviceSession.swift#L411) |

## §4 断开与解绑 · Disconnect and unbind

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `removeBond` | 双模设备解绑前通知通话蓝牙断开 / Notify dual-mode Bluetooth before removing a binding | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-removeBond) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-removeBond) | [Swift](WatchSample/WatchExamples.swift#L226) |
| `remove` | 清除本地绑定并通过闭包确认状态 / Clear the binding and check the resulting state | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-remove) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-remove) | [Swift](WatchSample/DeviceSession.swift#L297) |

## §5 电量 · Battery

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getBattery` | 获取电量百分比，先判断错误 / Read battery percentage after checking the error | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getBattery) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getBattery) | [Swift](WatchSample/WatchExamples.swift#L236) |

## §5 同步时间 · Sync time

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `setTime` | 按手机当前时间和时区校时 / Synchronize with the phone clock and time zone | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setTime) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setTime) | [Swift](WatchSample/WatchExamples.swift#L247) |

## §5 目标步数 · Step goal

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getGoal` | 读取当前每日步数目标 / Read the current daily step target | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getGoal) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getGoal) | [Swift](WatchSample/WatchExamples.swift#L258) |
| `setGoal` | 更新每日步数目标，稍后回读核对 / Write a daily step target and verify later | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setGoal) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setGoal) | [Swift](WatchSample/WatchExamples.swift#L262) |

## §5 时间制式与单位 · Clock and units

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getTimeformat` | 读取时间制式，0 为十二小时制，1 为二十四小时制 / Read clock format, 0 for 12-hour and 1 for 24-hour | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getTimeformat) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getTimeformat) | [Swift](WatchSample/WatchExamples.swift#L273) |
| `setTimeFormat` | 切换手表的时间制式 / Change the clock format on the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setTimeFormat) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setTimeFormat) | [Swift](WatchSample/WatchExamples.swift#L277) |
| `getUnit` | 读取距离单位编码 / Read the distance unit code | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getUnit) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getUnit) | [Swift](WatchSample/WatchExamples.swift#L281) |
| `setUnit` | 写入机型支持的单位编码 / Apply a unit code supported by this model | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setUnit) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setUnit) | [Swift](WatchSample/WatchExamples.swift#L285) |

## §5 手表版本 · Watch edition

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `setLanguageVersion` | 用布尔值切换中文版与国际版 / Switch between Chinese and international editions | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setLanguageVersion) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setLanguageVersion) | [Swift](WatchSample/WatchExamples.swift#L296) |

## §5 手表语言 · Watch language

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getLanguage` | 分别接收当前语言和支持列表 / Receive the current language and available language IDs | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getLanguage) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getLanguage) | [Swift](WatchSample/WatchExamples.swift#L307) |
| `setLanguage` | 选择已确认支持的语言编号 / Choose an advertised language ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setLanguage) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setLanguage) | [Swift](WatchSample/WatchExamples.swift#L313) |

## §5 屏幕亮度 · Brightness

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getBrightnessInfo` | 获取当前亮度和最大档位 / Read the current and maximum brightness | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getBrightnessInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getBrightnessInfo) | [Swift](WatchSample/WatchExamples.swift#L324) |
| `setBrightness` | 在设备允许的范围内设置亮度 / Apply a level within the advertised range | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setBrightness) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setBrightness) | [Swift](WatchSample/WatchExamples.swift#L328) |

## §5 抬腕与自动锁屏 · Raise to wake and screen timeout

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getQuickView` | 检查是否开启抬腕亮屏 / Check whether raise to wake is enabled | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getQuickView) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getQuickView) | [Swift](WatchSample/WatchExamples.swift#L339) |
| `setQuickView` | 设置抬腕亮屏开关 / Enable or disable raise to wake | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setQuickView) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setQuickView) | [Swift](WatchSample/WatchExamples.swift#L343) |
| `getQuickViewTime` | 读取抬腕亮屏生效时段 / Read the active period for raise to wake | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getQuickViewTime) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getQuickViewTime) | [Swift](WatchSample/WatchExamples.swift#L347) |
| `setQuickViewTime` | 设置抬腕生效的起止时刻 / Set the start and end of the active period | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setQuickViewTime) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setQuickViewTime) | [Swift](WatchSample/WatchExamples.swift#L351) |
| `getAutoLockTime` | 读取亮屏时间和常亮支持情况 / Read screen timeout and always-on capability | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAutoLockTime) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAutoLockTime) | [Swift](WatchSample/WatchExamples.swift#L355) |
| `sendAutoLockTime` | 写入支持的亮屏时间值，SDK 限制在 0 至 255 / Write a supported timeout value, clamped by the SDK to 0–255 | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendAutoLockTime) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendAutoLockTime) | [Swift](WatchSample/WatchExamples.swift#L359) |
| `readTapToWake` | 查询轻触唤醒开关 / Read tap-to-wake status | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-readTapToWake) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-readTapToWake) | [Swift](WatchSample/WatchExamples.swift#L363) |
| `setTapToWake` | 修改轻触唤醒设置 / Toggle tap to wake | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setTapToWake) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setTapToWake) | [Swift](WatchSample/WatchExamples.swift#L367) |

## §5 个人资料与步长 · Profile and step length

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getProfile` | 读取资料作为编辑初值 / Load the profile to prefill an editor | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getProfile) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getProfile) | [Swift](WatchSample/WatchExamples.swift#L378) |
| `setProfile` | 下发编辑后的身高、体重、年龄与性别 / Save the edited height, weight, age and gender | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setProfile) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setProfile) | [Swift](WatchSample/WatchExamples.swift#L382) |
| `setStepLength` | 发送设备支持的步长值，避免超出单字节范围 / Set a supported stride value within one byte | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStepLength) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStepLength) | [Swift](WatchSample/WatchExamples.swift#L386) |

## §5 系统设置与自定义按键 · System settings and buttons

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getActionButton` | 查询按键当前配置与可选功能 / Read current button configuration and supported actions | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getActionButton) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getActionButton) | [Swift](WatchSample/WatchExamples.swift#L397) |
| `getExerciseSupportTypes` | 读取可用于运动快捷入口的类型 / List exercise types for shortcuts | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getExerciseSupportTypes) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getExerciseSupportTypes) | [Swift](WatchSample/WatchExamples.swift#L401) |
| `getGameSupportTypes` | 读取支持的游戏类型 / Read supported game types | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getGameSupportTypes) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getGameSupportTypes) | [Swift](WatchSample/WatchExamples.swift#L405) |
| `setActionButton` | 设置自定义按键操作，等待代理确认 / Assign a button action and await the delegate result | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setActionButton) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setActionButton) | [Swift](WatchSample/WatchExamples.swift#L409) |
| `receiveActionButtonResult` | 根据写入结果刷新按键设置 / Refresh the button UI after a write | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveActionButtonResult) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveActionButtonResult) | [Swift](WatchSample/DelegateExamples.swift#L12) |
| `getVibrationStrength` | 读取震动强度档位 / Read vibration strength | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getVibrationStrength) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getVibrationStrength) | [Swift](WatchSample/WatchExamples.swift#L413) |
| `setVibrationStrength` | 选择震动强度，1 弱、2 中、3 强 / Set vibration to 1 low, 2 medium or 3 high | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setVibrationStrength) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setVibrationStrength) | [Swift](WatchSample/WatchExamples.swift#L417) |
| `getDeviceNameMaxLength` | 查询设备名称允许的最大 UTF-8 字节数 / Read the maximum name length in UTF-8 bytes | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDeviceNameMaxLength) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDeviceNameMaxLength) | [Swift](WatchSample/WatchExamples.swift#L421) |
| `setDeviceName` | 检查编码后长度再修改设备名称 / Rename the device after checking the encoded length | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setDeviceName) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setDeviceName) | [Swift](WatchSample/WatchExamples.swift#L425) |
| `getViews` | 获取设备页面编号及顺序 / Read device page IDs in display order | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getViews) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getViews) | [Swift](WatchSample/WatchExamples.swift#L435) |
| `setViews` | 按设备支持的编号下发页面列表 / Send an ordered list of supported page IDs | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setViews) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setViews) | [Swift](WatchSample/WatchExamples.swift#L439) |

## §5 省电与设备维护 · Power and maintenance

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getPowerSaveState` | 查询省电模式 / Check power saving mode | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getPowerSaveState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getPowerSaveState) | [Swift](WatchSample/WatchExamples.swift#L450) |
| `setPowerSaveState` | 开启或关闭省电模式，随后确认显示行为 / Change power saving and verify screen behavior | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setPowerSaveState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setPowerSaveState) | [Swift](WatchSample/WatchExamples.swift#L454) |
| `getDeviceMode` | 查询设备的测试模式状态 / Read the device test-mode state | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDeviceMode) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDeviceMode) | [Swift](WatchSample/WatchExamples.swift#L458) |
| `setDeviceUserMode` | 仅在机型要求时切回用户模式 / Return to user mode only when specified for this model | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setDeviceUserMode) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setDeviceUserMode) | [Swift](WatchSample/WatchExamples.swift#L462) |
| `restart` | 请求重启，等待设备重新上线 / Request a restart and wait for the device to return | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-restart) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-restart) | [Swift](WatchSample/WatchExamples.swift#L465) |
| `shutDown` | 请求关机，用户需在手表端重新开机 / Request shutdown and power on again at the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-shutDown) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-shutDown) | [Swift](WatchSample/WatchExamples.swift#L468) |
| `reset` | 恢复出厂设置，会影响设备上的用户数据 / Reset to factory settings, affecting stored user data | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-reset) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-reset) | [Swift](WatchSample/WatchExamples.swift#L471) |

## §6 活动步数 · Activity and steps

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getSteps` | 读取当天步数、里程和热量汇总 / Read daily steps, distance and calories | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSteps) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSteps) | [Swift](WatchSample/WatchExamples.swift#L481) |
| `receiveSteps` | 接收设备主动上报的计步汇总 / Receive watch-initiated step updates | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveSteps) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveSteps) | [Swift](WatchSample/DeviceSession.swift#L433) |
| `get24HourSteps` | 获取今天的分时步数 / Read today’s step buckets | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-get24HourSteps) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-get24HourSteps) | [Swift](WatchSample/WatchExamples.swift#L485) |
| `getAgo24HourSteps` | 获取昨天的分时步数 / Read yesterday’s step buckets | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAgo24HourSteps) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAgo24HourSteps) | [Swift](WatchSample/WatchExamples.swift#L489) |
| `get24HourCals` | 获取今天的分时热量 / Read today’s calorie buckets | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-get24HourCals) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-get24HourCals) | [Swift](WatchSample/WatchExamples.swift#L493) |
| `getAgo24HourCals` | 获取昨天的分时热量 / Read yesterday’s calorie buckets | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAgo24HourCals) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAgo24HourCals) | [Swift](WatchSample/WatchExamples.swift#L497) |
| `get24HourDistances` | 获取今天的分时距离 / Read today’s distance buckets | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-get24HourDistances) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-get24HourDistances) | [Swift](WatchSample/WatchExamples.swift#L501) |
| `getAgo24HourDistances` | 获取昨天的分时距离 / Read yesterday’s distance buckets | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAgo24HourDistances) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAgo24HourDistances) | [Swift](WatchSample/WatchExamples.swift#L505) |
| `getHistoryStepData` | 按日偏移读取计步汇总 / Read daily step totals by day offset | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHistoryStepData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHistoryStepData) | [Swift](WatchSample/WatchExamples.swift#L509) |
| `getHistorySegmentSteps` | 按日读取分段的步数、里程与热量 / Read activity segments for a day | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHistorySegmentSteps) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHistorySegmentSteps) | [Swift](WatchSample/WatchExamples.swift#L514) |

## §6 睡眠与小睡 · Sleep and naps

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getSleepData` | 读取基础睡眠汇总和分段 / Read standard sleep totals and segments | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSleepData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSleepData) | [Swift](WatchSample/WatchExamples.swift#L526) |
| `getSleepDataWithREM` | 在支持的固件上读取含 REM 的睡眠数据 / Read sleep including REM on compatible firmware | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSleepDataWithREM) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSleepDataWithREM) | [Swift](WatchSample/WatchExamples.swift#L530) |
| `getHistorySleepData` | 查询指定日期偏移的睡眠记录 / Read sleep for a given day offset | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHistorySleepData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHistorySleepData) | [Swift](WatchSample/WatchExamples.swift#L534) |
| `getNapsSleep` | 查询当天小睡列表 / Read today’s naps | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNapsSleep) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNapsSleep) | [Swift](WatchSample/WatchExamples.swift#L539) |
| `getNapsSleepHistory` | 按日查询历史小睡 / Read naps by day offset | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNapsSleepHistory) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNapsSleepHistory) | [Swift](WatchSample/WatchExamples.swift#L543) |
| `getSleepTime` | 读取睡眠检测时间范围 / Read the sleep detection window | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSleepTime) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSleepTime) | [Swift](WatchSample/WatchExamples.swift#L548) |
| `setSleepTime` | 写入新的睡眠检测时段 / Set the sleep detection window | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setSleepTime) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setSleepTime) | [Swift](WatchSample/WatchExamples.swift#L552) |

## §6 历史数据与日期 · History and day offsets

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getAllData` | 一次读取旧版步数与睡眠历史 / Read legacy activity and sleep history together | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAllData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAllData) | [Swift](WatchSample/WatchExamples.swift#L563) |
| `getAllDataWithREM` | 读取含 REM 的步数与睡眠历史 / Read activity and REM-enabled sleep history | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAllDataWithREM) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAllDataWithREM) | [Swift](WatchSample/WatchExamples.swift#L567) |

## §6 心率 · Heart rate

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `setStartSingleHR` | 启动一次心率测量 / Start a spot heart rate measurement | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStartSingleHR) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStartSingleHR) | [Swift](WatchSample/WatchExamples.swift#L578) |
| `receiveHeartRate` | 接收单次心率结果 / Receive the spot heart rate result | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveHeartRate) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveHeartRate) | [Swift](WatchSample/DelegateExamples.swift#L16) |
| `setStopSingleHR` | 结束单次测量 / Stop the spot measurement | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStopSingleHR) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStopSingleHR) | [Swift](WatchSample/WatchExamples.swift#L581) |
| `setStartHeart` | 开始动态心率监测 / Start a live heart rate session | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStartHeart) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStartHeart) | [Swift](WatchSample/WatchExamples.swift#L584) |
| `receiveRealTimeHeartRate` | 接收实时心率及 RRI / Receive live heart rate and RRI | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveRealTimeHeartRate) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveRealTimeHeartRate) | [Swift](WatchSample/DelegateExamples.swift#L20) |
| `setStopHeart` | 停止动态心率监测 / End the live session | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStopHeart) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStopHeart) | [Swift](WatchSample/WatchExamples.swift#L587) |
| `getHeartData` | 请求动态心率的完整数据 / Request the complete dynamic heart rate record | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHeartData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHeartData) | [Swift](WatchSample/WatchExamples.swift#L590) |
| `receiveHeartRateAll` | 接收整段动态心率采样 / Receive the full heart rate sample series | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveHeartRateAll) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveHeartRateAll) | [Swift](WatchSample/DelegateExamples.swift#L24) |
| `getHeartRecordData` | 读取单次心率测量记录 / Load prior spot heart rate measurements | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHeartRecordData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHeartRecordData) | [Swift](WatchSample/WatchExamples.swift#L593) |

## §6 定时心率与预警 · Heart rate schedules and alerts

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `get24HourHeartRateInterval` | 读取定时心率采样的间隔码 / Read the periodic heart rate interval code | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-get24HourHeartRateInterval) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-get24HourHeartRateInterval) | [Swift](WatchSample/WatchExamples.swift#L604) |
| `set24HourHeartRate` | 以 5 分钟为步长写入间隔，0 关闭 / Write the interval in five-minute units, or 0 to disable | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-set24HourHeartRate) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-set24HourHeartRate) | [Swift](WatchSample/WatchExamples.swift#L608) |
| `get24HourHeartRate` | 读取今日定时采样 / Read today’s scheduled readings | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-get24HourHeartRate) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-get24HourHeartRate) | [Swift](WatchSample/WatchExamples.swift#L612) |
| `getAgo24HourHeartRate` | 读取昨日定时采样 / Read yesterday’s scheduled readings | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAgo24HourHeartRate) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAgo24HourHeartRate) | [Swift](WatchSample/WatchExamples.swift#L616) |
| `getFullDayHeartRate` | 在一次回调中接收今天和昨天的数据 / Receive today and yesterday in one closure | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getFullDayHeartRate) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getFullDayHeartRate) | [Swift](WatchSample/WatchExamples.swift#L620) |
| `getHistoryHrData` | 按日读取历史心率数组 / Read a heart rate series by day | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHistoryHrData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHistoryHrData) | [Swift](WatchSample/WatchExamples.swift#L624) |
| `getHeartRateRemind` | 读取心率预警设置 / Read heart rate alert settings | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHeartRateRemind) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHeartRateRemind) | [Swift](WatchSample/WatchExamples.swift#L629) |
| `sendHeartRateRemind` | 保存用户选择的预警设置 / Save the user’s alert choices | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendHeartRateRemind) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendHeartRateRemind) | [Swift](WatchSample/WatchExamples.swift#L633) |

## §6 血氧 · Blood oxygen

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `setStartSpO2` | 启动单次血氧测量 / Start a spot oxygen reading | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStartSpO2) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStartSpO2) | [Swift](WatchSample/WatchExamples.swift#L644) |
| `receiveSpO2` | 接收血氧测量结果 / Receive the oxygen reading | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveSpO2) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveSpO2) | [Swift](WatchSample/DelegateExamples.swift#L28) |
| `setStopSpO2` | 结束血氧测量 / Stop the oxygen measurement | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStopSpO2) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStopSpO2) | [Swift](WatchSample/WatchExamples.swift#L647) |
| `getO2RecordData` | 读取单次血氧记录 / Read spot oxygen records | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getO2RecordData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getO2RecordData) | [Swift](WatchSample/WatchExamples.swift#L650) |
| `getAutoO2Interval` | 读取定时血氧的间隔码 / Read the scheduled oxygen interval | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAutoO2Interval) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAutoO2Interval) | [Swift](WatchSample/WatchExamples.swift#L654) |
| `setAutoO2` | 设置设备支持的血氧采样间隔 / Write a supported oxygen interval code | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setAutoO2) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setAutoO2) | [Swift](WatchSample/WatchExamples.swift#L658) |
| `getAutoO2Data` | 通过两个闭包分别读取今、昨血氧 / Read today’s and yesterday’s oxygen in separate closures | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAutoO2Data) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAutoO2Data) | [Swift](WatchSample/WatchExamples.swift#L662) |
| `getFullDayO2Status` | 查询全天血氧开关 / Read all-day oxygen status | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getFullDayO2Status) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getFullDayO2Status) | [Swift](WatchSample/WatchExamples.swift#L668) |
| `setFullDayO2Status` | 设置全天血氧开关 / Toggle all-day oxygen | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setFullDayO2Status) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setFullDayO2Status) | [Swift](WatchSample/WatchExamples.swift#L672) |
| `getFullDayO2Data` | 获取全天血氧序列 / Read the all-day oxygen series | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getFullDayO2Data) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getFullDayO2Data) | [Swift](WatchSample/WatchExamples.swift#L676) |
| `getHistoryO2Data` | 按旧协议读取历史血氧 / Read daily oxygen with the legacy protocol | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHistoryO2Data) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHistoryO2Data) | [Swift](WatchSample/WatchExamples.swift#L680) |

## §6 血压 · Blood pressure

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `setStartBlood` | 开始血压测量 / Start a blood pressure reading | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStartBlood) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStartBlood) | [Swift](WatchSample/WatchExamples.swift#L692) |
| `receiveBloodPressure` | 接收心率、收缩压和舒张压 / Receive heart rate, systolic and diastolic values | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveBloodPressure) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveBloodPressure) | [Swift](WatchSample/DelegateExamples.swift#L32) |
| `setStopBlood` | 停止血压测量 / Stop the measurement | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStopBlood) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStopBlood) | [Swift](WatchSample/WatchExamples.swift#L695) |
| `setCalibrationBlood` | 仅按厂商校准流程下发已确认的参考值 / Supply verified reference values only in the vendor calibration flow | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setCalibrationBlood) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setCalibrationBlood) | [Swift](WatchSample/WatchExamples.swift#L698) |
| `getBPRecordData` | 读取单次血压记录 / Read stored spot pressure readings | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getBPRecordData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getBPRecordData) | [Swift](WatchSample/WatchExamples.swift#L704) |
| `getFullDayBPStatus` | 查询全天血压开关 / Read all-day pressure status | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getFullDayBPStatus) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getFullDayBPStatus) | [Swift](WatchSample/WatchExamples.swift#L708) |
| `setFullDayBPStatus` | 开启或关闭全天血压采样 / Toggle all-day pressure readings | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setFullDayBPStatus) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setFullDayBPStatus) | [Swift](WatchSample/WatchExamples.swift#L712) |
| `getFullDayBPData` | 读取全天血压数据数组 / Read the daily pressure series | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getFullDayBPData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getFullDayBPData) | [Swift](WatchSample/WatchExamples.swift#L716) |

## §6 体温 · Temperature

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `sendSingleTemperatureStart` | 启动单次体温测量 / Start a spot temperature reading | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendSingleTemperatureStart) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendSingleTemperatureStart) | [Swift](WatchSample/WatchExamples.swift#L727) |
| `receiveRealTimeTemperature` | 接收实时温度 / Receive a live temperature value | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveRealTimeTemperature) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveRealTimeTemperature) | [Swift](WatchSample/DelegateExamples.swift#L36) |
| `receiveTemperature` | 接收测量状态而非温度值 / Handle the measurement state separately from the value | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveTemperature) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveTemperature) | [Swift](WatchSample/DelegateExamples.swift#L40) |
| `sendSingleTemperatureEnd` | 结束单次测量 / End the spot measurement | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendSingleTemperatureEnd) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendSingleTemperatureEnd) | [Swift](WatchSample/WatchExamples.swift#L730) |
| `getAutoTemperatureState` | 查询旧版自动测温开关 / Read the legacy automatic temperature switch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAutoTemperatureState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAutoTemperatureState) | [Swift](WatchSample/WatchExamples.swift#L733) |
| `sendAutoTemperature` | 修改自动测温开关 / Toggle automatic temperature readings | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendAutoTemperature) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendAutoTemperature) | [Swift](WatchSample/WatchExamples.swift#L737) |
| `getAutoTemperatureData` | 分别处理今日、昨日自动测温结果 / Handle today’s and yesterday’s readings separately | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAutoTemperatureData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAutoTemperatureData) | [Swift](WatchSample/WatchExamples.swift#L741) |
| `getTemperatureUnit` | 读取温度单位，0 摄氏度、1 华氏度 / Read temperature unit, 0 Celsius or 1 Fahrenheit | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getTemperatureUnit) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getTemperatureUnit) | [Swift](WatchSample/WatchExamples.swift#L747) |
| `setTemperatureUnit` | 设置温度单位 / Select a temperature unit | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setTemperatureUnit) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setTemperatureUnit) | [Swift](WatchSample/WatchExamples.swift#L751) |
| `getFullDayTemperatureStatus` | 查询新版全天体温开关 / Read all-day temperature status | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getFullDayTemperatureStatus) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getFullDayTemperatureStatus) | [Swift](WatchSample/WatchExamples.swift#L755) |
| `setFullDayTemperatureStatus` | 切换全天体温检测 / Toggle all-day temperature | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setFullDayTemperatureStatus) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setFullDayTemperatureStatus) | [Swift](WatchSample/WatchExamples.swift#L759) |
| `getFullDayTemperatureData` | 读取全天体温浮点数序列 / Load all-day temperature as floating-point samples | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getFullDayTemperatureData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getFullDayTemperatureData) | [Swift](WatchSample/WatchExamples.swift#L763) |

## §6 HRV 与压力 · HRV and stress

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getHRVIsSupport` | 查询新版 HRV 支持情况 / Check support for the newer HRV protocol | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHRVIsSupport) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHRVIsSupport) | [Swift](WatchSample/WatchExamples.swift#L774) |
| `setStartHRV` | 开始新版 HRV 测量 / Start a newer HRV measurement | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStartHRV) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStartHRV) | [Swift](WatchSample/WatchExamples.swift#L778) |
| `receiveHRV` | 接收 HRV 结果 / Receive a new HRV result | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveHRV) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveHRV) | [Swift](WatchSample/DelegateExamples.swift#L44) |
| `setStopHRV` | 结束新版 HRV 测量 / End the newer HRV measurement | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStopHRV) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStopHRV) | [Swift](WatchSample/WatchExamples.swift#L781) |
| `getHRVRecord` | 读取 HRV 单次记录 / Read HRV spot records | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHRVRecord) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHRVRecord) | [Swift](WatchSample/WatchExamples.swift#L784) |
| `getStressIsSupport` | 查询压力测量能力 / Check stress measurement support | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getStressIsSupport) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getStressIsSupport) | [Swift](WatchSample/WatchExamples.swift#L788) |
| `setStartStress` | 发起压力测量 / Start measuring stress | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStartStress) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStartStress) | [Swift](WatchSample/WatchExamples.swift#L792) |
| `receiveStress` | 接收压力值 / Receive a stress value | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveStress) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveStress) | [Swift](WatchSample/DelegateExamples.swift#L48) |
| `setStopStress` | 结束压力测量 / End the stress measurement | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStopStress) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStopStress) | [Swift](WatchSample/WatchExamples.swift#L795) |
| `getStressRecord` | 读取压力测量历史记录 / Read recorded stress measurements | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getStressRecord) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getStressRecord) | [Swift](WatchSample/WatchExamples.swift#L798) |

## §6 旧版 HRV 与压力记录 · Legacy HRV and stress

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getHRVInterval` | 读取旧版 HRV 定时设置 / Read the legacy HRV interval | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHRVInterval) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHRVInterval) | [Swift](WatchSample/WatchExamples.swift#L809) |
| `setHRV` | 设置旧版 HRV 间隔 / Write the legacy HRV interval code | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setHRV) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setHRV) | [Swift](WatchSample/WatchExamples.swift#L813) |
| `getHRVCount` | 先按天查询记录条数 / Count records for a given day first | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHRVCount) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHRVCount) | [Swift](WatchSample/WatchExamples.swift#L817) |
| `getHRVData` | 再按同一天和有效索引获取记录 / Load one record for that day and a valid index | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHRVData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHRVData) | [Swift](WatchSample/WatchExamples.swift#L822) |
| `startHRVMeasure` | 启动旧版疲劳度测量 / Start the legacy fatigue session | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startHRVMeasure) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startHRVMeasure) | [Swift](WatchSample/WatchExamples.swift#L828) |
| `receviceHRVRealTime` | 接收 HRV 数据模型及采样明细 / Receive the HRV data model and samples | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receviceHRVRealTime) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receviceHRVRealTime) | [Swift](WatchSample/DelegateExamples.swift#L52) |
| `stopHRVMeasure` | 停止旧版疲劳度测量 / End the legacy fatigue session | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-stopHRVMeasure) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-stopHRVMeasure) | [Swift](WatchSample/WatchExamples.swift#L831) |
| `getAutoStressInterval` | 读取旧版自动压力状态 / Read legacy automatic stress status | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAutoStressInterval) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAutoStressInterval) | [Swift](WatchSample/WatchExamples.swift#L834) |
| `setAutoStress` | 设置旧版自动压力开关，0 关、1 开 / Set legacy stress sampling to 0 off or 1 on | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setAutoStress) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setAutoStress) | [Swift](WatchSample/WatchExamples.swift#L838) |
| `getTodayAutoStressData` | 获取今日自动压力数据 / Read today’s automatic stress values | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getTodayAutoStressData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getTodayAutoStressData) | [Swift](WatchSample/WatchExamples.swift#L842) |
| `getYesterDayAutoStressData` | 获取昨日自动压力数据 / Read yesterday’s automatic stress values | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getYesterDayAutoStressData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getYesterDayAutoStressData) | [Swift](WatchSample/WatchExamples.swift#L846) |
| `getHistoryStressData` | 查询旧版指定日期的压力数据 / Read a legacy daily stress series | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHistoryStressData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHistoryStressData) | [Swift](WatchSample/WatchExamples.swift#L850) |

## §6 全天自动测量 · Automatic daily readings

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getNewHRVInterval` | 读取新版 HRV 间隔码 / Read the new HRV interval | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNewHRVInterval) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNewHRVInterval) | [Swift](WatchSample/WatchExamples.swift#L862) |
| `setNewHRVInterval` | 设置新版 HRV 间隔码 / Write the new HRV interval | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setNewHRVInterval) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setNewHRVInterval) | [Swift](WatchSample/WatchExamples.swift#L866) |
| `getNewAutoStressInterval` | 读取新版压力间隔码 / Read the new stress sampling interval | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNewAutoStressInterval) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNewAutoStressInterval) | [Swift](WatchSample/WatchExamples.swift#L870) |
| `setNewAutoStressInterval` | 设置新版压力间隔码 / Write the new stress sampling interval | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setNewAutoStressInterval) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setNewAutoStressInterval) | [Swift](WatchSample/WatchExamples.swift#L874) |
| `getNewHistoryHRVData` | 读取新版按日 HRV 数据 / Read a daily HRV series | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNewHistoryHRVData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNewHistoryHRVData) | [Swift](WatchSample/WatchExamples.swift#L878) |
| `getNewHistoryStressData` | 读取新版按日压力数据 / Read a daily stress series | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNewHistoryStressData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNewHistoryStressData) | [Swift](WatchSample/WatchExamples.swift#L883) |
| `getNewHistoryO2Data` | 读取新版按日血氧数据 / Read a daily oxygen series | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNewHistoryO2Data) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNewHistoryO2Data) | [Swift](WatchSample/WatchExamples.swift#L888) |

## §6 心电数据 · ECG data

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `isNewECGMeasurementVersion` | 判断心电测量协议版本 / Identify the ECG protocol generation | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-isNewECGMeasurementVersion) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-isNewECGMeasurementVersion) | [Swift](WatchSample/WatchExamples.swift#L900) |
| `startECGMeasure` | 启动心电采集 / Start ECG capture | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startECGMeasure) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startECGMeasure) | [Swift](WatchSample/WatchExamples.swift#L902) |
| `receiveECGDate` | 按状态处理采样数组和完成时间 / Process samples and completion time by state | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveECGDate) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveECGDate) | [Swift](WatchSample/DelegateExamples.swift#L56) |
| `stopECGMeasure` | 停止心电采集 / Stop ECG capture | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-stopECGMeasure) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-stopECGMeasure) | [Swift](WatchSample/WatchExamples.swift#L905) |
| `getLastMeasureECGData` | 请求上次心电测量数据 / Request the most recent ECG record | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getLastMeasureECGData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getLastMeasureECGData) | [Swift](WatchSample/WatchExamples.swift#L908) |
| `sendECGHeartRate` | 设备需要时回传已取得的心率 / Send the measured heart rate when required by the device | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendECGHeartRate) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendECGHeartRate) | [Swift](WatchSample/WatchExamples.swift#L911) |

## §6 锻炼记录 · Workouts

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getSportData` | 读取旧版运动记录数组 / Load legacy sport records | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSportData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSportData) | [Swift](WatchSample/WatchExamples.swift#L922) |
| `getSportRecordList` | 请求新版锻炼列表 / Request the newer workout list | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSportRecordList) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSportRecordList) | [Swift](WatchSample/WatchExamples.swift#L926) |
| `receiveSportList` | 取得列表并保留各条记录的 ID / Keep workout IDs from the returned list | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveSportList) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveSportList) | [Swift](WatchSample/DelegateExamples.swift#L60) |
| `getSportRecordData` | 按列表中的 ID 读取详情 / Load details by the selected workout ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSportRecordData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSportRecordData) | [Swift](WatchSample/WatchExamples.swift#L929) |
| `setSportState` | 向手表发送支持的运动类型 / Send a supported workout type to the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setSportState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setSportState) | [Swift](WatchSample/WatchExamples.swift#L934) |
| `receiveSportState` | 核对运动类型及状态错误码 / Check the workout type and error code | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveSportState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveSportState) | [Swift](WatchSample/DelegateExamples.swift#L64) |
| `receiveRealTimeSportData` | 接收运动中的时长、步数与距离 / Receive live duration, steps and distance | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveRealTimeSportData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveRealTimeSportData) | [Swift](WatchSample/DelegateExamples.swift#L68) |

## §6 平常日与锻炼日目标 · Ordinary and training day targets

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getNormalExerciseGoal` | 获取平常日的四项目标 / Read the four targets for ordinary days | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNormalExerciseGoal) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNormalExerciseGoal) | [Swift](WatchSample/WatchExamples.swift#L945) |
| `setNormalExerciseGoal` | 设置平常日步数、热量、距离与时长 / Save ordinary day steps, calories, distance and time | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setNormalExerciseGoal) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setNormalExerciseGoal) | [Swift](WatchSample/WatchExamples.swift#L949) |
| `getExerciseDayGoal` | 读取锻炼日目标 / Read training day targets | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getExerciseDayGoal) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getExerciseDayGoal) | [Swift](WatchSample/WatchExamples.swift#L953) |
| `setExerciseDayGoal` | 写入锻炼日目标 / Set training day targets | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setExerciseDayGoal) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setExerciseDayGoal) | [Swift](WatchSample/WatchExamples.swift#L957) |
| `getExerciseState` | 读取锻炼日开关和星期列表 / Read schedule state and weekdays | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getExerciseState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getExerciseState) | [Swift](WatchSample/WatchExamples.swift#L961) |
| `setExerciseState` | 设置锻炼日生效状态与星期 / Save the schedule and active weekdays | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setExerciseState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setExerciseState) | [Swift](WatchSample/WatchExamples.swift#L965) |

## §6 训练分析与恢复 · Training analysis and recovery

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getAthleticAbility` | 查询运动能力 / Request athletic ability | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAthleticAbility) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAthleticAbility) | [Swift](WatchSample/WatchExamples.swift#L976) |
| `receiveAthleticAbility` | 接收运动能力模型 / Receive athletic ability metrics | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveAthleticAbility) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveAthleticAbility) | [Swift](WatchSample/DelegateExamples.swift#L72) |
| `getTrainingAnalysis` | 查询训练负荷 / Request training load analysis | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getTrainingAnalysis) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getTrainingAnalysis) | [Swift](WatchSample/WatchExamples.swift#L980) |
| `receiveTrainingAnalysis` | 接收短期和长期训练负荷 / Receive short- and long-term load | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveTrainingAnalysis) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveTrainingAnalysis) | [Swift](WatchSample/DelegateExamples.swift#L76) |
| `getPhysicalRecovery` | 查询体力恢复 / Request recovery information | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getPhysicalRecovery) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getPhysicalRecovery) | [Swift](WatchSample/WatchExamples.swift#L984) |
| `receivePhysicalRecovery` | 接收恢复时间和运动结束时间 / Receive recovery time and workout end time | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receivePhysicalRecovery) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receivePhysicalRecovery) | [Swift](WatchSample/DelegateExamples.swift#L80) |
| `getConsumption` | 获取运动消耗 / Request workout consumption | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getConsumption) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getConsumption) | [Swift](WatchSample/WatchExamples.swift#L988) |
| `receiveConsumption` | 处理脂肪与碳水消耗数据 / Handle fat and carbohydrate consumption | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveConsumption) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveConsumption) | [Swift](WatchSample/DelegateExamples.swift#L84) |

## §6 AI 运动报告 · AI workout report

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `receiveAISportReportPermissionRequest` | 接收手表的授权状态查询 / Handle a report permission query | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveAISportReportPermissionRequest) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveAISportReportPermissionRequest) | [Swift](WatchSample/DelegateExamples.swift#L88) |
| `sendAISportReportPermissionState` | 按实际授权结果回复手表 / Return the actual authorization choice | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendAISportReportPermissionState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendAISportReportPermissionState) | [Swift](WatchSample/WatchExamples.swift#L999) |
| `receiveAISportReportRegeneration` | 接收重新生成报告的运动时间与类型 / Read the requested workout time and type | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveAISportReportRegeneration) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveAISportReportRegeneration) | [Swift](WatchSample/DelegateExamples.swift#L92) |
| `sendAISportReportGenerationState` | 发送报告生成状态 / Send the report generation state | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendAISportReportGenerationState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendAISportReportGenerationState) | [Swift](WatchSample/WatchExamples.swift#L1003) |
| `sendAISportReport` | 按请求的运动标识下发报告分段 / Deliver sections for the requested workout | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendAISportReport) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendAISportReport) | [Swift](WatchSample/WatchExamples.swift#L1007) |

## §7 查找手表与手机 · Find watch or phone

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `setFindDevice` | 让手表发出查找提示 / Trigger a find-watch alert | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setFindDevice) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setFindDevice) | [Swift](WatchSample/WatchExamples.swift#L1020) |
| `recevieFindPhone` | 接收手表发起的查找手机状态 / Receive the watch’s phone search state | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-recevieFindPhone) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-recevieFindPhone) | [Swift](WatchSample/DelegateExamples.swift#L96) |
| `sendFindingPhone` | 告知手表手机正在响应查找 / Tell the watch that the phone alert is active | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendFindingPhone) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendFindingPhone) | [Swift](WatchSample/WatchExamples.swift#L1023) |
| `stopFindPhone` | 结束手机查找提示 / Stop the phone search alert | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-stopFindPhone) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-stopFindPhone) | [Swift](WatchSample/WatchExamples.swift#L1026) |

## §7 通知开关 · Notification settings

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getNotifications` | 查询旧版通知设置 / Read legacy notification choices | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNotifications) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNotifications) | [Swift](WatchSample/WatchExamples.swift#L1036) |
| `setNotification` | 下发旧版通知类型集合 / Set the enabled legacy notification types | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setNotification) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setNotification) | [Swift](WatchSample/WatchExamples.swift#L1040) |
| `getNotificationSupportType` | 查询新版通知支持的类别 / Read the notification categories supported by the new protocol | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNotificationSupportType) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNotificationSupportType) | [Swift](WatchSample/WatchExamples.swift#L1044) |
| `getNotificationState` | 获取各类别当前开关 / Load the current switch vector | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNotificationState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNotificationState) | [Swift](WatchSample/WatchExamples.swift#L1048) |
| `setNotificationState` | 保持类别顺序，写入编辑后的开关数组 / Preserve category order when writing the edited switch array | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setNotificationState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setNotificationState) | [Swift](WatchSample/WatchExamples.swift#L1052) |

## §7 闹钟 · Alarms

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getAlarms` | 读取旧版闹钟列表 / Read the legacy alarms | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAlarms) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAlarms) | [Swift](WatchSample/WatchExamples.swift#L1063) |
| `setAlarm` | 写入旧版闹钟，复用设备槽位 ID / Save a legacy alarm using its device slot ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setAlarm) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setAlarm) | [Swift](WatchSample/WatchExamples.swift#L1067) |
| `getNewVerAlarm` | 查询新版闹钟及 ID / Read the newer alarm list and IDs | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNewVerAlarm) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNewVerAlarm) | [Swift](WatchSample/WatchExamples.swift#L1071) |
| `setNewVerAddAlarm` | 新增闹钟 / Add an alarm | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setNewVerAddAlarm) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setNewVerAddAlarm) | [Swift](WatchSample/WatchExamples.swift#L1075) |
| `setNewVerAlarm` | 按已有 ID 更新闹钟 / Edit an existing alarm by ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setNewVerAlarm) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setNewVerAlarm) | [Swift](WatchSample/WatchExamples.swift#L1079) |
| `setNewVerDeleteAlarm` | 删除用户指定的闹钟 / Remove the selected alarm | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setNewVerDeleteAlarm) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setNewVerDeleteAlarm) | [Swift](WatchSample/WatchExamples.swift#L1083) |
| `setNewVerDeleteAllAlarm` | 清空所有新版闹钟 / Clear all newer alarms | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setNewVerDeleteAllAlarm) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setNewVerDeleteAllAlarm) | [Swift](WatchSample/WatchExamples.swift#L1087) |

## §7 久坐、勿扰与用药 · Inactivity, quiet hours and medication

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getRemindersToMove` | 读取久坐提醒开关 / Read inactivity reminder status | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getRemindersToMove) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getRemindersToMove) | [Swift](WatchSample/WatchExamples.swift#L1097) |
| `setRemindersToMove` | 开关旧版久坐提醒 / Toggle legacy inactivity reminders | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setRemindersToMove) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setRemindersToMove) | [Swift](WatchSample/WatchExamples.swift#L1101) |
| `getSitRemindInfo` | 查询久坐提醒时段和间隔配置 / Read the inactivity schedule and interval | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSitRemindInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSitRemindInfo) | [Swift](WatchSample/WatchExamples.swift#L1105) |
| `setSitRemind` | 下发完整久坐提醒配置 / Save the full inactivity schedule | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setSitRemind) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setSitRemind) | [Swift](WatchSample/WatchExamples.swift#L1109) |
| `getDisturbTime` | 读取勿扰起止时间 / Read the quiet hours | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDisturbTime) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDisturbTime) | [Swift](WatchSample/WatchExamples.swift#L1113) |
| `setDisturbTime` | 更新勿扰时间段 / Change the quiet hours | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setDisturbTime) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setDisturbTime) | [Swift](WatchSample/WatchExamples.swift#L1117) |
| `getHandWashRemind` | 查询洗手提醒配置 / Read handwashing reminders | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getHandWashRemind) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getHandWashRemind) | [Swift](WatchSample/WatchExamples.swift#L1121) |
| `sendHandWashRemind` | 保存洗手定时提醒 / Save the handwashing schedule | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendHandWashRemind) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendHandWashRemind) | [Swift](WatchSample/WatchExamples.swift#L1125) |
| `getMedicineInfo` | 请求用药提醒容量和记录 / Request medication reminder capacity and entries | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getMedicineInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getMedicineInfo) | [Swift](WatchSample/WatchExamples.swift#L1129) |
| `receiveMedicineInfo` | 分别处理最大数量和可选的用药记录 / Handle capacity and the optional medication record | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveMedicineInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveMedicineInfo) | [Swift](WatchSample/DelegateExamples.swift#L100) |
| `setMedicine` | 按设备上限保存一条用药提醒 / Save a medication entry within device capacity | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setMedicine) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setMedicine) | [Swift](WatchSample/WatchExamples.swift#L1132) |
| `deleteMedicine` | 按 ID 删除一条用药提醒 / Delete a medication reminder by ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-deleteMedicine) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-deleteMedicine) | [Swift](WatchSample/WatchExamples.swift#L1136) |
| `deleteAllMedicine` | 清空设备用药提醒 / Clear all medication reminders | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-deleteAllMedicine) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-deleteAllMedicine) | [Swift](WatchSample/WatchExamples.swift#L1140) |

## §7 饮水提醒与记录 · Hydration

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getDrinkWaterRemind` | 查询旧版饮水提醒 / Read the legacy hydration reminder | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDrinkWaterRemind) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDrinkWaterRemind) | [Swift](WatchSample/WatchExamples.swift#L1150) |
| `sendDrinkWaterRemind` | 保存旧版饮水提醒 / Write the legacy hydration schedule | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendDrinkWaterRemind) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendDrinkWaterRemind) | [Swift](WatchSample/WatchExamples.swift#L1154) |
| `fatigueReminder` | 发送旧版即时提醒指令，当前实现调用饮水提醒通道 / Send a legacy one-shot alert via the hydration command in this build | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-fatigueReminder) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-fatigueReminder) | [Swift](WatchSample/WatchExamples.swift#L1158) |
| `readNewDrinkWaterRemind` | 读取新版饮水提醒时段、次数与间隔 / Read the newer hydration window, count and interval | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-readNewDrinkWaterRemind) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-readNewDrinkWaterRemind) | [Swift](WatchSample/WatchExamples.swift#L1161) |
| `setNewDrinkWaterRemind` | 保存新版饮水提醒配置 / Save the newer hydration schedule | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setNewDrinkWaterRemind) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setNewDrinkWaterRemind) | [Swift](WatchSample/WatchExamples.swift#L1165) |
| `getDrinkWaterGoal` | 查询饮水目标 / Read the hydration goal | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDrinkWaterGoal) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDrinkWaterGoal) | [Swift](WatchSample/WatchExamples.swift#L1169) |
| `setDrinkWaterGoal` | 设置目标饮水量 / Set the target amount | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setDrinkWaterGoal) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setDrinkWaterGoal) | [Swift](WatchSample/WatchExamples.swift#L1173) |
| `getTodayDrinkWaterTotalValue` | 读取今日累计饮水量 / Read today’s hydration total | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getTodayDrinkWaterTotalValue) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getTodayDrinkWaterTotalValue) | [Swift](WatchSample/WatchExamples.swift#L1177) |
| `setTodayDrinkWaterTotalValue` | 设置今日累计值，避免重复累加 / Set today’s absolute total without double counting | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setTodayDrinkWaterTotalValue) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setTodayDrinkWaterTotalValue) | [Swift](WatchSample/WatchExamples.swift#L1181) |

## §7 饮水记录双向同步 · Two-way hydration sync

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getDrinkWaterRecord` | 获取设备的饮水明细 / Load the watch hydration records | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDrinkWaterRecord) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDrinkWaterRecord) | [Swift](WatchSample/WatchExamples.swift#L1192) |
| `addDrinkWater` | 新增带时间和饮水量的记录 / Add an entry with time and amount | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-addDrinkWater) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-addDrinkWater) | [Swift](WatchSample/WatchExamples.swift#L1196) |
| `modifyDrinkWater` | 按来源更新记录并保留 ID / Update by source and keep the record ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-modifyDrinkWater) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-modifyDrinkWater) | [Swift](WatchSample/WatchExamples.swift#L1200) |
| `deleteDrinkWater` | 指定记录来源和 ID 删除 / Delete by source and record ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-deleteDrinkWater) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-deleteDrinkWater) | [Swift](WatchSample/WatchExamples.swift#L1205) |
| `setDrinkWaterRecord` | 按设备请求同步应用侧记录 / Supply app records on watch request | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setDrinkWaterRecord) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setDrinkWaterRecord) | [Swift](WatchSample/WatchExamples.swift#L1210) |
| `receiveAddDrinkWaterRecord` | 手表新增记录后合并本地数据 / Merge an entry added on the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveAddDrinkWaterRecord) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveAddDrinkWaterRecord) | [Swift](WatchSample/DelegateExamples.swift#L104) |
| `receiveModifyDrinkWaterRecord` | 按来源和 ID 更新对应行 / Update the row identified by source and ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveModifyDrinkWaterRecord) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveModifyDrinkWaterRecord) | [Swift](WatchSample/DelegateExamples.swift#L108) |
| `receiveDeleteDrinkWaterRecord` | 删除相同来源下指定 ID 的记录 / Remove the matching source and ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveDeleteDrinkWaterRecord) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveDeleteDrinkWaterRecord) | [Swift](WatchSample/DelegateExamples.swift#L112) |
| `receiveRequestAppDrinkWaterRecord` | 收到手表请求后准备应用侧记录 / Prepare app records when the watch requests them | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveRequestAppDrinkWaterRecord) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveRequestAppDrinkWaterRecord) | [Swift](WatchSample/DelegateExamples.swift#L116) |

## §7 日历 · Calendar

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getCalendarConfig` | 读取日历容量与现有记录索引 / Read the calendar limit and occupied IDs | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getCalendarConfig) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getCalendarConfig) | [Swift](WatchSample/WatchExamples.swift#L1221) |
| `getCalendar` | 按已用 ID 读取日程详情 / Retrieve an event by its existing ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getCalendar) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getCalendar) | [Swift](WatchSample/WatchExamples.swift#L1225) |
| `setCalendar` | 保存日程模型 / Save a calendar entry | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setCalendar) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setCalendar) | [Swift](WatchSample/WatchExamples.swift#L1230) |
| `deleteCalendar` | 删除选中的日程 / Delete a selected calendar entry | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-deleteCalendar) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-deleteCalendar) | [Swift](WatchSample/WatchExamples.swift#L1235) |
| `deleteAllCalendar` | 清空手表日程 / Clear calendar entries on the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-deleteAllCalendar) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-deleteAllCalendar) | [Swift](WatchSample/WatchExamples.swift#L1239) |
| `getCalendarReminder` | 查询日历提醒的开关和提前量 / Read calendar alert status and lead time | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getCalendarReminder) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getCalendarReminder) | [Swift](WatchSample/WatchExamples.swift#L1242) |
| `setCalendarReminder` | 更新提醒开关及提醒时间 / Set calendar alert status and time | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setCalendarReminder) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setCalendarReminder) | [Swift](WatchSample/WatchExamples.swift#L1246) |

## §7 生理周期提醒 · Cycle reminders

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getPhysiological` | 读取用户已授权的生理周期设置 / Read authorized cycle settings | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getPhysiological) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getPhysiological) | [Swift](WatchSample/WatchExamples.swift#L1257) |
| `setPhysiological` | 同步周期信息与用户选择的提醒 / Sync cycle data and selected reminders | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setPhysiological) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setPhysiological) | [Swift](WatchSample/WatchExamples.swift#L1261) |

## §8 内置表盘切换 · Built-in watch faces

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getDial` | 读取当前内置表盘序号 / Read the active built-in face index | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDial) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDial) | [Swift](WatchSample/WatchExamples.swift#L1272) |
| `setDial` | 选择内置表盘 / Select a built-in face | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setDial) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setDial) | [Swift](WatchSample/WatchExamples.swift#L1276) |

## §8 新版市场 · 设备参数 · New catalog · Device parameters

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getWatchFaceSupportModel` | 读取普通模板数组和当前 ID / Read standard templates and the current ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getWatchFaceSupportModel) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getWatchFaceSupportModel) | [Swift](WatchSample/WatchExamples.swift#L1287) |
| `getNewWatchFaceSupportModel` | 读取新版模板、当前 ID 及可用大小 / Read new templates, current ID and size limit | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNewWatchFaceSupportModel) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNewWatchFaceSupportModel) | [Swift](WatchSample/WatchExamples.swift#L1291) |
| `getUDTMaxSize` | 查询单个传输文件的容量限制 / Query the transfer file size limit | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getUDTMaxSize) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getUDTMaxSize) | [Swift](WatchSample/WatchExamples.swift#L1295) |
| `getJLScreenMarketVersionInfo` | 读取杰里市场功能版本和组件版本 / Read JieLi catalog and component versions | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getJLScreenMarketVersionInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getJLScreenMarketVersionInfo) | [Swift](WatchSample/WatchExamples.swift#L1299) |
| `getZKScreenMarketVersionInfo` | 读取 ZK 市场版本 / Read the ZK marketplace version | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getZKScreenMarketVersionInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getZKScreenMarketVersionInfo) | [Swift](WatchSample/WatchExamples.swift#L1303) |

## §8 新版市场 · 查询标签 · New catalog · Query tags

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getNewWatchFaceTagList` | 按固件和模板拉取市场分类 / Load catalog tags by firmware and template | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNewWatchFaceTagList) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNewWatchFaceTagList) | [Swift](WatchSample/WatchExamples.swift#L1314) |

## §8 新版市场 · 按标签分页 · New catalog · Browse a tag

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getNewWatchFaceList` | 使用所选标签 ID 请求一页表盘 / Fetch a page for the selected tag ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNewWatchFaceList) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNewWatchFaceList) | [Swift](WatchSample/WatchExamples.swift#L1332) |

## §8 新版市场 · 查询详情 · New catalog · Face details

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getNewWatchFaceInfo` | 读取选定表盘的下载及预览信息 / Read download and preview details by face ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getNewWatchFaceInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNewWatchFaceInfo) | [Swift](WatchSample/WatchExamples.swift#L1351) |

## §8 旧版市场 · 查询表盘 · Legacy catalog · Query faces

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getWatchFaceInfo` | 按普通模板查询旧版列表 / Query the legacy catalog by template | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getWatchFaceInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getWatchFaceInfo) | [Swift](WatchSample/WatchExamples.swift#L1368) |
| `getWatchFaceInfoByID` | 按市场 ID 查询旧版表盘数据 / Look up legacy face information by catalog ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getWatchFaceInfoByID) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getWatchFaceInfoByID) | [Swift](WatchSample/WatchExamples.swift#L1375) |

## §8 市场表盘传输与验证 · Transfer and verify a catalog face

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `startChangeWatchFace` | 将旧版市场条目交给 SDK 下载并发送 / Ask the SDK to download and transfer a legacy face | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startChangeWatchFace) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startChangeWatchFace) | [Swift](WatchSample/WatchExamples.swift#L1387) |
| `startChangeWatchFaceFromFile` | 从本地路径传输已下载的表盘文件 / Transfer a downloaded face from a local path | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startChangeWatchFaceFromFile) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startChangeWatchFaceFromFile) | [Swift](WatchSample/WatchExamples.swift#L1392) |
| `stopChangeWatchFace` | 中止当前市场表盘传输 / Cancel a catalog transfer | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-stopChangeWatchFace) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-stopChangeWatchFace) | [Swift](WatchSample/WatchExamples.swift#L1397) |
| `receiveUpgradeScreen` | 区分表盘传输进度、完成和失败 / Distinguish transfer progress, completion and failure | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveUpgradeScreen) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveUpgradeScreen) | [Swift](WatchSample/DelegateExamples.swift#L120) |

## §8 已安装表盘管理 · Installed catalog faces

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getMultityScreenMarketList` | 读取已安装的多个市场表盘 ID / Read installed catalog IDs | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getMultityScreenMarketList) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getMultityScreenMarketList) | [Swift](WatchSample/WatchExamples.swift#L1407) |
| `deleteMultityScreenMarket` | 按选中的 ID 集合删除表盘 / Delete selected face IDs | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-deleteMultityScreenMarket) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-deleteMultityScreenMarket) | [Swift](WatchSample/WatchExamples.swift#L1411) |
| `receiveMultipleWatchFaceDeleteResult` | 按删除结果重新加载列表 / Refresh the list after deletion | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveMultipleWatchFaceDeleteResult) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveMultipleWatchFaceDeleteResult) | [Swift](WatchSample/DelegateExamples.swift#L124) |

## §8 自定义背景 · Custom background

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getScreenContent` | 获取普通背景布局、尺寸和压缩类型 / Read ordinary face layout, size and compression | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getScreenContent) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getScreenContent) | [Swift](WatchSample/WatchExamples.swift#L1422) |
| `startChangeScreen` | 发送适配目标屏幕的背景图 / Send a correctly sized background | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startChangeScreen) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startChangeScreen) | [Swift](WatchSample/WatchExamples.swift#L1426) |
| `stopChangeScreen` | 取消普通背景传输 / Cancel the ordinary background transfer | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-stopChangeScreen) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-stopChangeScreen) | [Swift](WatchSample/WatchExamples.swift#L1434) |
| `setupScreenContent` | 修改背景的时间位置、内容与颜色 / Update time position, content and color | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setupScreenContent) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setupScreenContent) | [Swift](WatchSample/WatchExamples.swift#L1437) |

## §8 杰里 707 相册表盘 · JieLi 707 album faces

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getJL707WatchFaceSizeInfo` | 读取相册图片及预览图尺寸 / Read album and preview dimensions | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getJL707WatchFaceSizeInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getJL707WatchFaceSizeInfo) | [Swift](WatchSample/WatchExamples.swift#L1448) |
| `getJL707WatchFaceMemorySize` | 获取相册容量、图片数和元素数限制 / Check storage, picture and element limits | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getJL707WatchFaceMemorySize) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getJL707WatchFaceMemorySize) | [Swift](WatchSample/WatchExamples.swift#L1452) |
| `getJL707WatchFaceElementSetConfig` | 查询相册布局 / Read the album layout | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getJL707WatchFaceElementSetConfig) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getJL707WatchFaceElementSetConfig) | [Swift](WatchSample/WatchExamples.swift#L1456) |
| `setJL707WatchFaceElementSetConfig` | 保存相册元素及指针配置 / Apply album elements and hands | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setJL707WatchFaceElementSetConfig) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setJL707WatchFaceElementSetConfig) | [Swift](WatchSample/WatchExamples.swift#L1460) |
| `getJL707WatchFaceImageInfo` | 查询已有图片和指针支持信息 / Read stored pictures and hand support | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getJL707WatchFaceImageInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getJL707WatchFaceImageInfo) | [Swift](WatchSample/WatchExamples.swift#L1464) |
| `startJL707WatchFacePhotoAlbum` | 传输相册图集与预览图 / Transfer album images and a preview | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startJL707WatchFacePhotoAlbum) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startJL707WatchFacePhotoAlbum) | [Swift](WatchSample/WatchExamples.swift#L1468) |
| `clearJL707WatchFaceImage` | 清空相册图片 / Clear album images | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-clearJL707WatchFaceImage) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-clearJL707WatchFaceImage) | [Swift](WatchSample/WatchExamples.swift#L1476) |
| `receiveMultipleFilesState` | 分别处理成功与失败的文件列表 / Separate completed and failed file paths | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveMultipleFilesState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveMultipleFilesState) | [Swift](WatchSample/DelegateExamples.swift#L128) |

## §8 杰里 707 表盘指针 · JieLi 707 watch hands

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getJL707WatchFaceAPIVerison` | 读取杰里 707 指针支持类型 / Read the JieLi 707 hand support type | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getJL707WatchFaceAPIVerison) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getJL707WatchFaceAPIVerison) | [Swift](WatchSample/WatchExamples.swift#L1486) |
| `getWatchFacePointerList` | 按指针支持类型查列表 / List hands for a supported type | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getWatchFacePointerList) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getWatchFacePointerList) | [Swift](WatchSample/WatchExamples.swift#L1490) |
| `getWatchFacePointerBy` | 按指针 ID 查询详情 / Fetch hands by ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getWatchFacePointerBy) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getWatchFacePointerBy) | [Swift](WatchSample/WatchExamples.swift#L1498) |

## §8 杰里 707 AI 表盘 · JieLi 707 AI faces

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getJL707AIWatchFaceMemorySize` | 读取 AI 表盘的容量限制 / Read AI face capacity limits | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getJL707AIWatchFaceMemorySize) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getJL707AIWatchFaceMemorySize) | [Swift](WatchSample/WatchExamples.swift#L1510) |
| `getJL707AIWatchFaceElementConfig` | 读取 AI 表盘布局 / Read the AI face layout | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getJL707AIWatchFaceElementConfig) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getJL707AIWatchFaceElementConfig) | [Swift](WatchSample/WatchExamples.swift#L1514) |
| `setJL707AIWatchFaceElementConfig` | 设置 AI 表盘元素 / Set AI face elements | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setJL707AIWatchFaceElementConfig) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setJL707AIWatchFaceElementConfig) | [Swift](WatchSample/WatchExamples.swift#L1518) |
| `getJL707AIWatchFaceImageInfo` | 查询 AI 图片与指针信息 / Read AI pictures and hands | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getJL707AIWatchFaceImageInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getJL707AIWatchFaceImageInfo) | [Swift](WatchSample/WatchExamples.swift#L1522) |
| `setJL707GPTPreImage` | 响应杰里 707 的 AI 预览请求 / Provide a JieLi 707 AI preview | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setJL707GPTPreImage) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setJL707GPTPreImage) | [Swift](WatchSample/WatchExamples.swift#L1526) |
| `startJL707AIWatchFace` | 下发带预览图的 AI 表盘 / Transfer an AI face with its preview | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startJL707AIWatchFace) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startJL707AIWatchFace) | [Swift](WatchSample/WatchExamples.swift#L1530) |
| `clearJL707AIWatchFaceImage` | 清空 AI 表盘图片 / Clear AI face pictures | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-clearJL707AIWatchFaceImage) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-clearJL707AIWatchFaceImage) | [Swift](WatchSample/WatchExamples.swift#L1538) |

## §8 通用 AI 表盘背景 · Standard AI backgrounds

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `receiveRequestGPTPreviewImage` | 按手表指定尺寸生成预览图 / Prepare a preview at the requested dimensions | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveRequestGPTPreviewImage) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveRequestGPTPreviewImage) | [Swift](WatchSample/DelegateExamples.swift#L132) |
| `setGPTPreImage` | 发送通用 AI 预览图 / Send a standard AI preview | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setGPTPreImage) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setGPTPreImage) | [Swift](WatchSample/WatchExamples.swift#L1548) |
| `stopGPTPreImage` | 取消 AI 预览传输 / Cancel an AI preview transfer | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-stopGPTPreImage) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-stopGPTPreImage) | [Swift](WatchSample/WatchExamples.swift#L1552) |
| `receiveRequestGPTImage` | 接收正式背景图请求 / Handle a full-size background request | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveRequestGPTImage) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveRequestGPTImage) | [Swift](WatchSample/DelegateExamples.swift#L136) |
| `getGPTScreenContent` | 读取 AI 背景参数 / Read AI background parameters | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getGPTScreenContent) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getGPTScreenContent) | [Swift](WatchSample/WatchExamples.swift#L1555) |
| `setupGPTScreenContent` | 设置 AI 背景上的显示布局 / Save the AI background layout | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setupGPTScreenContent) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setupGPTScreenContent) | [Swift](WatchSample/WatchExamples.swift#L1559) |
| `startGPTScreen` | 传输完整 AI 背景图 / Transfer the full AI background | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startGPTScreen) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startGPTScreen) | [Swift](WatchSample/WatchExamples.swift#L1563) |
| `stopGPTScreen` | 中止 AI 背景图传输 / Cancel the AI background transfer | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-stopGPTScreen) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-stopGPTScreen) | [Swift](WatchSample/WatchExamples.swift#L1570) |

## §8 联系人与电子名片 · Contacts and business cards

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getContactProfile` | 读取姓名长度、头像尺寸和容量 / Read name limits, avatar dimensions and capacity | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getContactProfile) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getContactProfile) | [Swift](WatchSample/WatchExamples.swift#L1580) |
| `getContactSupportVer` | 查询号码可用符号，版本 1 支持 +、* 和 # / Check number symbols, version 1 accepts +, * and # | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getContactSupportVer) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getContactSupportVer) | [Swift](WatchSample/WatchExamples.swift#L1584) |
| `getContactCount` | 读取已存联系人数量 / Count stored contacts | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getContactCount) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getContactCount) | [Swift](WatchSample/WatchExamples.swift#L1588) |
| `setContact` | 按设备规格写入已授权的联系人 / Sync permitted contacts using device constraints | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setContact) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setContact) | [Swift](WatchSample/WatchExamples.swift#L1592) |
| `deleteContact` | 按联系人 ID 删除 / Delete by contact ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-deleteContact) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-deleteContact) | [Swift](WatchSample/WatchExamples.swift#L1598) |
| `cleanAllContact` | 清空手表通讯录 / Clear the watch address book | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-cleanAllContact) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-cleanAllContact) | [Swift](WatchSample/WatchExamples.swift#L1602) |

## §8 电子名片 · Business cards

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getECardProfile` | 获取名片容量、URL 限制和已用 ID / Read card capacity, URL limit and used IDs | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getECardProfile) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getECardProfile) | [Swift](WatchSample/WatchExamples.swift#L1612) |
| `getECardInfo` | 按名片 ID 查询内容 / Read card content by ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getECardInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getECardInfo) | [Swift](WatchSample/WatchExamples.swift#L1616) |
| `setECard` | 结合设备配置写入电子名片 / Write a card with the retrieved profile | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setECard) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setECard) | [Swift](WatchSample/WatchExamples.swift#L1621) |
| `setECardSequenceArray` | 按展示顺序发送 ID 列表 / Send IDs in display order | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setECardSequenceArray) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setECardSequenceArray) | [Swift](WatchSample/WatchExamples.swift#L1627) |
| `deleteECard` | 删除所选电子名片 / Delete a selected card | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-deleteECard) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-deleteECard) | [Swift](WatchSample/WatchExamples.swift#L1631) |

## §8 紧急联系人与 SOS · Emergency contacts and SOS

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getEmergencyContact` | 读取当前紧急联系人 / Read the emergency contact | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getEmergencyContact) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getEmergencyContact) | [Swift](WatchSample/WatchExamples.swift#L1642) |
| `setEmergencyContact` | 写入经用户确认的紧急联系人 / Save a user-confirmed emergency contact | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setEmergencyContact) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setEmergencyContact) | [Swift](WatchSample/WatchExamples.swift#L1646) |
| `getSOSSwitch` | 读取 SOS 开关 / Read SOS status | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSOSSwitch) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSOSSwitch) | [Swift](WatchSample/WatchExamples.swift#L1650) |
| `setSOSSwitch` | 修改 SOS 开关 / Toggle SOS | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setSOSSwitch) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setSOSSwitch) | [Swift](WatchSample/WatchExamples.swift#L1654) |
| `receiveSOS` | 处理手表发来的 SOS 事件 / Handle a watch SOS event | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveSOS) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveSOS) | [Swift](WatchSample/DelegateExamples.swift#L140) |

## §8 世界时钟 · World clock

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getWorldClockInfo` | 获取世界时钟数量限制和已用 ID / Read world clock limits and assigned IDs | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getWorldClockInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getWorldClockInfo) | [Swift](WatchSample/WatchExamples.swift#L1665) |
| `getWorldClockDetail` | 按 ID 读取城市和时差 / Read city and offset by ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getWorldClockDetail) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getWorldClockDetail) | [Swift](WatchSample/WatchExamples.swift#L1669) |
| `setWorldClock` | 写入城市及时间偏移 / Save a city and time offset | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setWorldClock) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setWorldClock) | [Swift](WatchSample/WatchExamples.swift#L1674) |
| `setWorldClockSequence` | 按 ID 更新显示顺序 / Reorder displayed city IDs | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setWorldClockSequence) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setWorldClockSequence) | [Swift](WatchSample/WatchExamples.swift#L1678) |
| `deleteWorldClock` | 删除一个时钟 / Delete one world clock | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-deleteWorldClock) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-deleteWorldClock) | [Swift](WatchSample/WatchExamples.swift#L1682) |
| `setClearWorldClock` | 清空手表世界时钟 / Clear all world clocks | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setClearWorldClock) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setClearWorldClock) | [Swift](WatchSample/WatchExamples.swift#L1686) |

## §8 相机与蓝牙音频 · Camera and Bluetooth audio

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `switchCameraView` | 切换手表相机控制界面 / Switch the watch camera control view | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-switchCameraView) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-switchCameraView) | [Swift](WatchSample/WatchExamples.swift#L1696) |
| `recevieTakePhoto` | 在相机界面处理手表快门请求 / Handle a remote shutter request in the camera view | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-recevieTakePhoto) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-recevieTakePhoto) | [Swift](WatchSample/DelegateExamples.swift#L144) |
| `exitCameraView` | 通知手表退出相机页 / Tell the watch to leave camera mode | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-exitCameraView) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-exitCameraView) | [Swift](WatchSample/WatchExamples.swift#L1699) |
| `receiveExitCameraView` | 手表退出相机时清理会话 / Clean up after a watch camera exit | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveExitCameraView) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveExitCameraView) | [Swift](WatchSample/DelegateExamples.swift#L148) |
| `getTalkBluetoothName` | 读取通话蓝牙的广播名称 / Read the calling Bluetooth name | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getTalkBluetoothName) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getTalkBluetoothName) | [Swift](WatchSample/WatchExamples.swift#L1702) |
| `getTalkBluetoothConnectState` | 读取媒体蓝牙状态，255 表示不支持控制 / Read media status, 255 indicates unsupported control | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getTalkBluetoothConnectState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getTalkBluetoothConnectState) | [Swift](WatchSample/WatchExamples.swift#L1706) |
| `setA2DPControl` | 修改支持的 A2DP 状态 / Request a supported A2DP state | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setA2DPControl) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setA2DPControl) | [Swift](WatchSample/WatchExamples.swift#L1710) |
| `receiveCalling` | 处理手表呼叫请求 / Handle a watch call request | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveCalling) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveCalling) | [Swift](WatchSample/DelegateExamples.swift#L152) |
| `receivePhoneNumber` | 接收号码，先请用户确认呼叫 / Receive a phone number for user confirmation | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receivePhoneNumber) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receivePhoneNumber) | [Swift](WatchSample/DelegateExamples.swift#L156) |

## §9 查询当前版本 · Read firmware version

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getSoftver` | 读取固件版本，升级前后各核对一次 / Read firmware version before and after an update | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSoftver) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSoftver) | [Swift](WatchSample/WatchExamples.swift#L1721) |
| `checkDFUState` | 检查设备是否已进入 DFU 状态 / Check whether DFU is already active | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-checkDFUState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-checkDFUState) | [Swift](WatchSample/WatchExamples.swift#L1725) |

## §9 检查更新 · Check for updates

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `checkLatest` | 按固件版本和设备地址查询主包及 TP 更新 / Query firmware and touch updates by version and address | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-checkLatest) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-checkLatest) | [Swift](WatchSample/WatchExamples.swift#L1736) |

## §9 杰里与 Nordic 固件升级 · JieLi and Nordic firmware updates

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `startUpgrede` | 使用在线主固件信息发起升级 / Start an update from online firmware metadata | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startUpgrede) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startUpgrede) | [Swift](WatchSample/WatchExamples.swift#L1749) |
| `startUpgradeFromFile` | 从匹配的本地包启动升级 / Start from a matching local package | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startUpgradeFromFile) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startUpgradeFromFile) | [Swift](WatchSample/WatchExamples.swift#L1753) |
| `stopUpgrade` | 请求停止当前固件升级 / Request firmware update cancellation | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-stopUpgrade) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-stopUpgrade) | [Swift](WatchSample/WatchExamples.swift#L1757) |

## §9 传输与升级错误码 · Transfer states and errors

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `receiveUpgrede` | 接收固件升级进度及最终状态 / Receive firmware update progress and final state | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveUpgrede) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveUpgrede) | [Swift](WatchSample/DelegateExamples.swift#L160) |

## §9 其他平台升级入口 · Other platform entry points

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getOTAMac` | 先查询汉天下升级模式专用地址 / Read the Huntersun OTA address first | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getOTAMac) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getOTAMac) | [Swift](WatchSample/WatchExamples.swift#L1767) |
| `startHTXOTA` | 用升级地址和在线包启动汉天下升级 / Start an online Huntersun update with the OTA address | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startHTXOTA) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startHTXOTA) | [Swift](WatchSample/WatchExamples.swift#L1771) |
| `startOTAFromFile` | 使用 OTA 地址和本地 ZIP 升级 / Update using the OTA address and local ZIP | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startOTAFromFile) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startOTAFromFile) | [Swift](WatchSample/WatchExamples.swift#L1778) |
| `HTXConnect` | 连接已发现的汉天下升级设备，区分本地和在线包 / Use a discovered Huntersun OTA device and select a local or online source | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-HTXConnect) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-HTXConnect) | [Swift](WatchSample/WatchExamples.swift#L1785) |
| `reconnectHTX` | 用 OTA 地址恢复汉天下扫描连接 / Resume Huntersun discovery with the OTA address | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-reconnectHTX) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-reconnectHTX) | [Swift](WatchSample/WatchExamples.swift#L1792) |
| `stopHTXOTA` | 请求停止汉天下升级 / Stop a Huntersun update | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-stopHTXOTA) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-stopHTXOTA) | [Swift](WatchSample/WatchExamples.swift#L1796) |
| `startRealTekUpgrade` | 从在线版本信息启动 Realtek 升级 / Start a Realtek update using online metadata | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startRealTekUpgrade) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startRealTekUpgrade) | [Swift](WatchSample/WatchExamples.swift#L1799) |
| `startRealTekUpgradeFromFile` | 使用本地文件启动 Realtek 升级 / Start Realtek from a local file | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startRealTekUpgradeFromFile) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startRealTekUpgradeFromFile) | [Swift](WatchSample/WatchExamples.swift#L1804) |
| `startTpUpgrade` | 用查询返回的触控包信息升级 TP / Apply the returned touch panel update | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startTpUpgrade) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startTpUpgrade) | [Swift](WatchSample/WatchExamples.swift#L1809) |
| `startTpUpgradeFromFile` | 用对应硬件的起始偏移写入本地 TP 包 / Use the correct hardware offset with a local touch package | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startTpUpgradeFromFile) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startTpUpgradeFromFile) | [Swift](WatchSample/WatchExamples.swift#L1813) |
| `startGoodixUpgradeFromFile` | 用本地 ZIP 启动 Goodix 升级 / Start a Goodix update with a local ZIP | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startGoodixUpgradeFromFile) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startGoodixUpgradeFromFile) | [Swift](WatchSample/WatchExamples.swift#L1818) |

## §10 GPS 轨迹与辅助数据 · GPS tracks and assistance

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getGPSDataRecordList` | 请求运动轨迹的时间索引 / Request a timestamp index of saved tracks | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getGPSDataRecordList) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getGPSDataRecordList) | [Swift](WatchSample/WatchExamples.swift#L1829) |
| `receiveGPSDataRecordList` | 从列表选择原始时间作为查询键 / Select the original track timestamp as a lookup key | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveGPSDataRecordList) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveGPSDataRecordList) | [Swift](WatchSample/DelegateExamples.swift#L164) |
| `getGPSRecordData` | 读取一条轨迹及其坐标数组 / Fetch one track and its coordinates | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getGPSRecordData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getGPSRecordData) | [Swift](WatchSample/WatchExamples.swift#L1832) |
| `receiveGPSRealTime` | 在定位页面接收实时坐标 / Receive live coordinates in the location view | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveGPSRealTime) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveGPSRealTime) | [Swift](WatchSample/DelegateExamples.swift#L168) |
| `receiveGPSAuxiliaryRequest` | 处理设备的辅助定位请求 / Handle an assisted location request | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveGPSAuxiliaryRequest) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveGPSAuxiliaryRequest) | [Swift](WatchSample/DelegateExamples.swift#L172) |
| `syncGPSAuxiliary` | 同步已授权的定位坐标 / Supply authorized assistance coordinates | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-syncGPSAuxiliary) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-syncGPSAuxiliary) | [Swift](WatchSample/WatchExamples.swift#L1837) |
| `receiveEPORequest` | 按请求中的 EPO 类型选择资源 / Choose a resource for the requested EPO type | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveEPORequest) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveEPORequest) | [Swift](WatchSample/DelegateExamples.swift#L176) |
| `startSyncEPO` | 从指定本地路径同步辅助文件 / Sync assistance data from a local path | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startSyncEPO) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startSyncEPO) | [Swift](WatchSample/WatchExamples.swift#L1841) |
| `startSyncEPOWithSDK` | 交给 SDK 下载和同步指定类型的 EPO / Let the SDK download and sync EPO by type | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startSyncEPOWithSDK) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startSyncEPOWithSDK) | [Swift](WatchSample/WatchExamples.swift#L1846) |
| `receiveEPOSync` | 按 EPO 状态和进度刷新页面 / Update EPO status and progress | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveEPOSync) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveEPOSync) | [Swift](WatchSample/DelegateExamples.swift#L180) |
| `requestSyncAltitude` | 处理手表请求的海拔同步 / Handle an altitude request from the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-requestSyncAltitude) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-requestSyncAltitude) | [Swift](WatchSample/DelegateExamples.swift#L184) |
| `setAltitude` | 将已取得的海拔数据同步到手表 / Send an available altitude value to the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setAltitude) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setAltitude) | [Swift](WatchSample/WatchExamples.swift#L1850) |

## §10 简易导航 · Navigation

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getSupportNavigation` | 请求简易导航能力 / Query turn-by-turn support | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getSupportNavigation) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSupportNavigation) | [Swift](WatchSample/WatchExamples.swift#L1861) |
| `receiveNavigationSupport` | 更新导航功能可用性 / Update navigation availability | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveNavigationSupport) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveNavigationSupport) | [Swift](WatchSample/DelegateExamples.swift#L188) |
| `startNavigation` | 进入或退出导航模式 / Enter or leave navigation mode | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startNavigation) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startNavigation) | [Swift](WatchSample/WatchExamples.swift#L1865) |
| `receiveNavigationImageInfo` | 获取设备所需图标尺寸与目录 / Read required icon size and directory | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveNavigationImageInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveNavigationImageInfo) | [Swift](WatchSample/DelegateExamples.swift#L192) |
| `setupCurrentNavigationInfo` | 校验导航模型后下发道路、转向与剩余行程 / Validate and send road, turn and remaining route | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setupCurrentNavigationInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setupCurrentNavigationInfo) | [Swift](WatchSample/WatchExamples.swift#L1869) |
| `finishNavigation` | 区分正常完成与取消 / Signal arrival or cancellation | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-finishNavigation) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-finishNavigation) | [Swift](WatchSample/WatchExamples.swift#L1874) |
| `receiveNavigationDidEnd` | 手表端结束后停止后续更新 / Stop updates when navigation ends on the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveNavigationDidEnd) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveNavigationDidEnd) | [Swift](WatchSample/DelegateExamples.swift#L196) |

## §10 离线地图 · Offline maps

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getOfflineMapProfile` | 查询地图中心、级别和可用空间 / Read map center, zoom levels and free space | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getOfflineMapProfile) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getOfflineMapProfile) | [Swift](WatchSample/WatchExamples.swift#L1885) |
| `receiveOfflineMapProfile` | 接收设备上报的地图配置 / Receive the device map profile | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveOfflineMapProfile) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveOfflineMapProfile) | [Swift](WatchSample/DelegateExamples.swift#L200) |
| `getOfflineMapLicenseID` | 读取地图授权标识 / Read the map license identifier | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getOfflineMapLicenseID) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getOfflineMapLicenseID) | [Swift](WatchSample/WatchExamples.swift#L1889) |
| `receiveOfflineMapLicenseID` | 接收授权标识并检查非空 / Check the received license ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveOfflineMapLicenseID) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveOfflineMapLicenseID) | [Swift](WatchSample/DelegateExamples.swift#L204) |
| `getOfflineMapDeviceID` | 读取地图设备标识 / Read the map device identifier | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getOfflineMapDeviceID) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getOfflineMapDeviceID) | [Swift](WatchSample/WatchExamples.swift#L1893) |
| `receiveOfflineMapDeviceID` | 核对设备标识是否存在 / Check that a device ID was received | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveOfflineMapDeviceID) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveOfflineMapDeviceID) | [Swift](WatchSample/DelegateExamples.swift#L208) |
| `clearOfflineMapCredentials` | 切换手表时清除旧设备的授权缓存 / Clear cached credentials when switching devices | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-clearOfflineMapCredentials) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-clearOfflineMapCredentials) | [Swift](WatchSample/WatchExamples.swift#L1897) |
| `startOfflineMapTransfer` | 提交按缩放级别分组的瓦片并监控进度 / Submit tiles grouped by zoom and track progress | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-startOfflineMapTransfer) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startOfflineMapTransfer) | [Swift](WatchSample/WatchExamples.swift#L1900) |
| `sendOfflineMapDataInfo` | 手动模式下声明文件总数、总大小与各级数量 / Declare total files, bytes and per-zoom counts for manual transfer | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendOfflineMapDataInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendOfflineMapDataInfo) | [Swift](WatchSample/WatchExamples.swift#L1911) |
| `receiveOfflineMapTransmissionRequest` | 根据缩放级别和索引定位请求的瓦片 / Identify a requested tile by zoom and index | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveOfflineMapTransmissionRequest) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveOfflineMapTransmissionRequest) | [Swift](WatchSample/DelegateExamples.swift#L212) |
| `sendOfflineMapData` | 手动模式下回复当前文件大小或结束标记 / Reply with file size or a completion marker in manual mode | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendOfflineMapData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendOfflineMapData) | [Swift](WatchSample/WatchExamples.swift#L1920) |
| `receiveOfflineMapSync` | 观察地图传输状态和进度 / Observe map transfer status and progress | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveOfflineMapSync) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveOfflineMapSync) | [Swift](WatchSample/DelegateExamples.swift#L216) |
| `deleteOfflineMapOnDevice` | 确认后删除手表本地的离线地图 / Delete offline maps on the watch after confirmation | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-deleteOfflineMapOnDevice) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-deleteOfflineMapOnDevice) | [Swift](WatchSample/WatchExamples.swift#L1924) |
| `receiveOfflineMapDeleteResult` | 接收删除结果后重新查询空间 / Refresh free space after deletion | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveOfflineMapDeleteResult) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveOfflineMapDeleteResult) | [Swift](WatchSample/DelegateExamples.swift#L220) |

## §10 AI 能力查询 · AI capabilities

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getAISupport` | 查询 AI 平台和支持的功能编号 / Read the AI platform and available functions | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAISupport) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAISupport) | [Swift](WatchSample/WatchExamples.swift#L1934) |
| `receiveAISupport` | 接收 AI 功能清单 / Receive the AI function list | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveAISupport) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveAISupport) | [Swift](WatchSample/DelegateExamples.swift#L224) |
| `getAIAgentSupport` | 查询可用智能体类型 / Query available agent types | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAIAgentSupport) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAIAgentSupport) | [Swift](WatchSample/WatchExamples.swift#L1938) |
| `receiveAIAgentSupport` | 接收智能体能力列表 / Receive supported agent types | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveAIAgentSupport) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveAIAgentSupport) | [Swift](WatchSample/DelegateExamples.swift#L228) |

## §10 AI 对话与流式回答 · AI chat and streaming

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getGPTSupportType` | 查询 GPT 类型及流式回复能力 / Read GPT type and streaming capability | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getGPTSupportType) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getGPTSupportType) | [Swift](WatchSample/WatchExamples.swift#L1949) |
| `receiveGPTState` | 接收请求类型、状态和载荷 / Receive GPT request type, state and payload | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveGPTState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveGPTState) | [Swift](WatchSample/DelegateExamples.swift#L232) |
| `setGPTState` | 向手表反馈当前请求状态 / Send the current request state | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setGPTState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setGPTState) | [Swift](WatchSample/WatchExamples.swift#L1953) |
| `setGPTQuestion` | 同步识别后的提问文本 / Send the recognized question | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setGPTQuestion) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setGPTQuestion) | [Swift](WatchSample/WatchExamples.swift#L1958) |
| `receiveRequestGPTAnswer` | 处理手表发起的回答请求 / Handle an answer request from the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveRequestGPTAnswer) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveRequestGPTAnswer) | [Swift](WatchSample/DelegateExamples.swift#L236) |
| `setGPTAnswer` | 一次性下发完整回答 / Send a complete answer | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setGPTAnswer) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setGPTAnswer) | [Swift](WatchSample/WatchExamples.swift#L1963) |
| `setGPTStreamAnswer` | 从 1 开始按序发送分段，仅末段标记结束 / Send chunks starting at 1 and mark only the last as final | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setGPTStreamAnswer) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setGPTStreamAnswer) | [Swift](WatchSample/WatchExamples.swift#L1967) |

## §10 AI Agent 与健康报告 · AI agents and health reports

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `receiveAIAgentWake` | 按唤醒的智能体类型创建会话 / Start a session for the requested agent type | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveAIAgentWake) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveAIAgentWake) | [Swift](WatchSample/DelegateExamples.swift#L240) |
| `sendAIAgentState` | 通过状态枚举通知手表会话进展 / Signal agent session progress | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendAIAgentState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendAIAgentState) | [Swift](WatchSample/WatchExamples.swift#L1980) |
| `receiveAIAgentAudioData` | 按接收次序保存音频片段 / Collect audio chunks in receive order | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveAIAgentAudioData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveAIAgentAudioData) | [Swift](WatchSample/DelegateExamples.swift#L244) |
| `receiveAIAgentAudioFinished` | 按音频结束事件携带的编码类型解码 / Select the decoder using the final audio event | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveAIAgentAudioFinished) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveAIAgentAudioFinished) | [Swift](WatchSample/DelegateExamples.swift#L248) |
| `sendAIAgentQuestion` | 向对应智能体同步识别文本 / Send recognized text for the active agent | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendAIAgentQuestion) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendAIAgentQuestion) | [Swift](WatchSample/WatchExamples.swift#L1984) |
| `receiveAIAgentAnswerRequest` | 收到请求后准备回答 / Prepare an answer when requested | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveAIAgentAnswerRequest) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveAIAgentAnswerRequest) | [Swift](WatchSample/DelegateExamples.swift#L252) |
| `sendAIAgentAnswering` | 按顺序发送智能体回答的中间片段 / Send intermediate agent answer chunks in order | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendAIAgentAnswering) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendAIAgentAnswering) | [Swift](WatchSample/WatchExamples.swift#L1989) |
| `sendAIAgentAnswer` | 发送对应智能体的最终回答 / Deliver the final answer for that agent | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendAIAgentAnswer) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendAIAgentAnswer) | [Swift](WatchSample/WatchExamples.swift#L1995) |
| `receiveAIAgentCancel` | 取消进行中的业务处理并释放音频缓存 / Cancel pending work and release buffered audio | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveAIAgentCancel) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveAIAgentCancel) | [Swift](WatchSample/DelegateExamples.swift#L256) |

## §10 健康建议与健康报告 · Health advice and reports

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `receiveHealthAdviceRequest` | 处理健康建议请求 / Handle a health advice request | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveHealthAdviceRequest) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveHealthAdviceRequest) | [Swift](WatchSample/DelegateExamples.swift#L260) |
| `sendHealthAdvice` | 按建议类型发送已获授权的内容 / Deliver authorized advice by type | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendHealthAdvice) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendHealthAdvice) | [Swift](WatchSample/WatchExamples.swift#L2007) |
| `sendHealthAdviceState` | 反馈建议发送结果或业务错误 / Report completion or an advice service error | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendHealthAdviceState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendHealthAdviceState) | [Swift](WatchSample/WatchExamples.swift#L2012) |
| `receiveHealthAdviceCancel` | 中止当前建议生成 / Cancel advice generation | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveHealthAdviceCancel) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveHealthAdviceCancel) | [Swift](WatchSample/DelegateExamples.swift#L264) |
| `receiveHealthReportRequest` | 接收健康报告请求 / Handle a health report request | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveHealthReportRequest) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveHealthReportRequest) | [Swift](WatchSample/DelegateExamples.swift#L268) |
| `sendHealthReport` | 按报告类型同步已生成的内容 / Send prepared report content by type | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendHealthReport) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendHealthReport) | [Swift](WatchSample/WatchExamples.swift#L2016) |
| `sendHealthReportState` | 回复报告状态或失败原因 / Send the health report status or failure reason | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendHealthReportState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendHealthReportState) | [Swift](WatchSample/WatchExamples.swift#L2021) |
| `receiveHealthReportCancel` | 停止生成待发送的报告 / Stop generating the pending report | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveHealthReportCancel) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveHealthReportCancel) | [Swift](WatchSample/DelegateExamples.swift#L272) |

## §10 腾讯新闻 · Tencent News

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `receiveTCNewsQRCodeRequest` | 读取登录二维码请求的目标目录和尺寸 / Read the target path and size for a login QR request | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveTCNewsQRCodeRequest) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveTCNewsQRCodeRequest) | [Swift](WatchSample/DelegateExamples.swift#L276) |
| `sendTCNewsLoginQRCode · [UInt8]` | 使用字节数组发送登录二维码 / Send a login QR payload as a byte array | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendTCNewsLoginQRCode) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendTCNewsLoginQRCode) | [Swift](WatchSample/WatchExamples.swift#L2032) |
| `sendTCNewsLoginQRCode · Data` | 使用 Swift Data 发送登录二维码 / Send a login QR payload as Swift Data | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendTCNewsLoginQRCode-data) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendTCNewsLoginQRCode-data) | [Swift](WatchSample/WatchExamples.swift#L2036) |
| `sendTCNewsLoginStatus · [UInt8]` | 通过字节数组反馈登录状态 / Send login status as a byte array | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendTCNewsLoginStatus) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendTCNewsLoginStatus) | [Swift](WatchSample/WatchExamples.swift#L2040) |
| `sendTCNewsLoginStatus · Data` | 通过 Swift Data 反馈登录状态 / Send login status as Swift Data | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendTCNewsLoginStatus-data) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendTCNewsLoginStatus-data) | [Swift](WatchSample/WatchExamples.swift#L2044) |
| `receiveTCNewsDataRequest` | 读取数据请求类型和文件路径 / Read the requested data type and file path | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveTCNewsDataRequest) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveTCNewsDataRequest) | [Swift](WatchSample/DelegateExamples.swift#L280) |
| `sendTCNewsDataFinish` | 使用本次请求类型通知数据已发送 / Signal delivery using the original request type | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendTCNewsDataFinish) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendTCNewsDataFinish) | [Swift](WatchSample/WatchExamples.swift#L2048) |
| `sendTCNewsState` | 反馈新闻业务错误状态 / Report a news service error state | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendTCNewsState) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendTCNewsState) | [Swift](WatchSample/WatchExamples.swift#L2052) |

## §10 天气与股票 · Weather and stocks

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `recevieWeather` | 手表请求刷新天气时准备数据 / Prepare a refresh when the watch requests weather | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-recevieWeather) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-recevieWeather) | [Swift](WatchSample/DelegateExamples.swift#L284) |
| `sendCityName` | 发送当前天气对应的城市名 / Send the city for the current forecast | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendCityName) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendCityName) | [Swift](WatchSample/WatchExamples.swift#L2063) |
| `setWeather` | 同步旧版实时天气 / Send legacy current conditions | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setWeather) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setWeather) | [Swift](WatchSample/WatchExamples.swift#L2067) |
| `setForecastWeather` | 同步旧版多日预报 / Send a legacy multi-day forecast | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setForecastWeather) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setForecastWeather) | [Swift](WatchSample/WatchExamples.swift#L2071) |
| `setNewVerWeather` | 同步新版天气模型 / Send the newer weather model | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setNewVerWeather) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setNewVerWeather) | [Swift](WatchSample/WatchExamples.swift#L2075) |

## §10 自选股与行情刷新 · Stocks and quote refresh

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getStockSupportInfo` | 查询自选股功能与设备限制 / Read stock support and device limits | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getStockSupportInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getStockSupportInfo) | [Swift](WatchSample/WatchExamples.swift#L2086) |
| `receiveStockRequestUpdateInfo` | 收到手表刷新请求时拉取最新行情 / Refresh quotes on a watch request | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveStockRequestUpdateInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveStockRequestUpdateInfo) | [Swift](WatchSample/DelegateExamples.swift#L288) |
| `setStockData` | 写入单支股票的行情模型 / Send one stock quote model | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStockData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStockData) | [Swift](WatchSample/WatchExamples.swift#L2090) |
| `setStockSequence` | 按用户选定顺序排列股票 ID / Order stock IDs as selected | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setStockSequence) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStockSequence) | [Swift](WatchSample/WatchExamples.swift#L2094) |
| `deleteStock` | 按 ID 移除股票 / Remove a stock by ID | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-deleteStock) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-deleteStock) | [Swift](WatchSample/WatchExamples.swift#L2098) |
| `setNullStockData` | 没有可同步的股票时发送空数据 / Send an empty payload when no quotes are available | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setNullStockData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setNullStockData) | [Swift](WatchSample/WatchExamples.swift#L2102) |

## §10 祈祷时间与赞念提醒 · Prayer times and Tasbih reminders

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getTasbihReminder` | 查询赞念提醒时间、间隔和星期 / Read the Tasbih schedule, interval and weekdays | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getTasbihReminder) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getTasbihReminder) | [Swift](WatchSample/WatchExamples.swift#L2112) |
| `setTasbihReminder` | 保存赞念提醒设置 / Save the Tasbih schedule | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setTasbihReminder) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setTasbihReminder) | [Swift](WatchSample/WatchExamples.swift#L2116) |
| `receivePrayerAuxiliaryRequest` | 响应手表的祈祷辅助信息请求 / Handle a prayer assistance request | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receivePrayerAuxiliaryRequest) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receivePrayerAuxiliaryRequest) | [Swift](WatchSample/DelegateExamples.swift#L292) |
| `setPrayerLocationInfo` | 同步用户授权的位置，经纬度由 SDK 转换 / Provide an authorized location for SDK coordinate conversion | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setPrayerLocationInfo) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setPrayerLocationInfo) | [Swift](WatchSample/WatchExamples.swift#L2120) |
| `getDuasRemindeSwitch` | 查询祈祷时段提醒开关 / Read prayer time reminder settings | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDuasRemindeSwitch) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDuasRemindeSwitch) | [Swift](WatchSample/WatchExamples.swift#L2124) |
| `setDuasRemindeSwitch` | 下发总开关与启用时段 / Set the main switch and active prayer times | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setDuasRemindeSwitch) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setDuasRemindeSwitch) | [Swift](WatchSample/WatchExamples.swift#L2128) |
| `getDuascalcMethods` | 获取当前计算方法和法学派设置 / Read calculation method and Asr convention | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDuascalcMethods) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDuascalcMethods) | [Swift](WatchSample/WatchExamples.swift#L2132) |
| `setDuascalcMethods` | 保存用户选择的计算方法 / Save the chosen calculation method | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setDuascalcMethods) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setDuascalcMethods) | [Swift](WatchSample/WatchExamples.swift#L2136) |
| `getPrayerCalibrationTimes` | 读取七个时刻的校准偏移 / Read offsets for the seven prayer times | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getPrayerCalibrationTimes) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getPrayerCalibrationTimes) | [Swift](WatchSample/WatchExamples.swift#L2140) |
| `setPrayerCalibrationTime` | 按规定次序写入七项偏移 / Send seven offsets in the specified order | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setPrayerCalibrationTime) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setPrayerCalibrationTime) | [Swift](WatchSample/WatchExamples.swift#L2144) |

## §10 尊名与祈祷词 · Names and Duas

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `getAllahName` | 读取当前已选尊名 ID / Read selected name IDs | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getAllahName) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAllahName) | [Swift](WatchSample/WatchExamples.swift#L2155) |
| `setAllahName` | 添加指定的尊名 / Add selected names | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setAllahName) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setAllahName) | [Swift](WatchSample/WatchExamples.swift#L2159) |
| `setCancelAllahName` | 取消指定的尊名 / Remove selected names | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setCancelAllahName) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setCancelAllahName) | [Swift](WatchSample/WatchExamples.swift#L2163) |
| `receiveDeleteAllahName` | 同步手表删除的尊名 ID / Handle a name removed on the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveDeleteAllahName) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveDeleteAllahName) | [Swift](WatchSample/DelegateExamples.swift#L296) |
| `getDuas` | 查询已选祈祷词 ID / Read selected Dua IDs | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-getDuas) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDuas) | [Swift](WatchSample/WatchExamples.swift#L2167) |
| `setDuas` | 添加指定祈祷词 / Add selected Duas | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setDuas) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setDuas) | [Swift](WatchSample/WatchExamples.swift#L2171) |
| `setCancelDuas` | 取消指定祈祷词 / Remove selected Duas | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-setCancelDuas) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setCancelDuas) | [Swift](WatchSample/WatchExamples.swift#L2175) |
| `receiveDeleteDuas` | 处理手表删除祈祷词的事件 / Handle a Dua removed on the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveDeleteDuas) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveDeleteDuas) | [Swift](WatchSample/DelegateExamples.swift#L300) |

## §10 离线语音授权 · Offline voice authorization

| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |
| --- | --- | --- | --- |
| `receiveVoiceAuth` | 根据授权、未授权或时间异常更新界面 / Handle authorized, unauthorized or clock-error states | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveVoiceAuth) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveVoiceAuth) | [Swift](WatchSample/DelegateExamples.swift#L304) |
| `receiveVoiceAuthData` | 接收授权数据并交给授权服务处理 / Route the payload to the authorization service | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#callback-receiveVoiceAuthData) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-receiveVoiceAuthData) | [Swift](WatchSample/DelegateExamples.swift#L308) |
| `sendVoiceAuth` | 向手表传输离线语音授权数据 / Send offline voice authorization data to the watch | [中文](https://moyoung-dev.github.io/watch-sdk-ios/#use-sendVoiceAuth) · [EN](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-sendVoiceAuth) | [Swift](WatchSample/WatchExamples.swift#L2186) |
