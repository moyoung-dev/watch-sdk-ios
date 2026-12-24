# Release notes · 版本说明

## 3.20.0

- Install via CocoaPods from the GitHub tag `v3.20.0` or use the manual integration steps.
- This repository packages CRPSmartBand.xcframework for iPhone (arm64) and the simulator (arm64 and x86_64). Simulator dependencies are link-only placeholders. The SwiftUI sample runs on iOS 16 or later and includes a simulator demo.
- The bilingual guide and Swift index cover 78 modules, 364 method declarations and 80 delegate callbacks. Examples include watch face transfers, firmware updates and offline maps.
- Apps must enable the `bluetooth-central` background mode for Bluetooth state restoration.

- 支持通过 CocoaPods 从 GitHub 标签 `v3.20.0` 安装，保留手动集成方式。
- 提供 CRPSmartBand.xcframework，包含 arm64 真机切片和 arm64、x86_64 模拟器切片。模拟器依赖仅用于链接。SwiftUI 示例支持 iOS 16 及以上，包含模拟器演示模式。
- 双语指南与 Swift 索引覆盖 78 个模块、364 个方法声明和 80 个代理回调，包含表盘传输、固件升级和离线地图示例。
- 宿主应用须启用 `bluetooth-central` 后台模式以支持蓝牙状态恢复。
