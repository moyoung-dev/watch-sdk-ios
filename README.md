# Da Fit Watch iOS SDK

**English** · [简体中文](README_CN.md)

[![SDK](https://img.shields.io/badge/SDK-3.20.0-3157B7)](sdk/)
![iPhone](https://img.shields.io/badge/iPhone-arm64-14775B)
![Sample](https://img.shields.io/badge/SwiftUI_Sample-iOS_16%2B-14775B)

The **MO YOUNG LIMITED** SDK connects supported **Da Fit smartwatches** to iOS apps over Bluetooth Low Energy. This repository includes CRPSmartBand.xcframework, a SwiftUI sample and a bilingual developer guide. The sample groups settings, activity, health, reminders, watch faces and firmware updates into 78 modules.

[Developer guide](https://moyoung-dev.github.io/watch-sdk-ios/#en-home) · [API reference](https://moyoung-dev.github.io/watch-sdk-ios/#en-api-reference) · [FAQ](https://moyoung-dev.github.io/watch-sdk-ios/#en-12-faq) · [Download offline guide (HTML)](https://github.com/moyoung-dev/watch-sdk-ios/releases/download/v3.20.0/MoYoung-Watch-iOS-Guide-3.20.0.html) · [Download SDK and sample](https://github.com/moyoung-dev/watch-sdk-ios/archive/refs/heads/main.zip)

<img src="screenshots/en-device.png" width="30%" alt="Nearby watches"> <img src="screenshots/en-features.png" width="30%" alt="Feature catalog"> <img src="screenshots/en-logs.png" width="30%" alt="API calls and callbacks">

Use the [versioned guide](https://moyoung-dev.github.io/watch-sdk-ios/versions/3.20.0/#en-home) for SDK 3.20.0. Open the downloaded HTML file or the SDK archive’s `docs/index.html` in a browser to switch languages, search and copy examples offline. Swift source links in the guide require an internet connection. The [example index](sample/EXAMPLES.md) lists local source files.

## Add the SDK

Choose one installation method per app target. When migrating, remove the previous manual SDK references, dedicated search paths and embed script to avoid duplicates.

### CocoaPods (GitHub)

Use the full Xcode installation and CocoaPods 1.12 or later. Add this line inside your app target in the Podfile.

```ruby
pod 'CRPSmartBand', :git => 'https://github.com/moyoung-dev/watch-sdk-ios.git', :tag => 'v3.20.0'
```

Run `pod install` in the Podfile directory and open the generated `.xcworkspace`. Keep `$(inherited)` in your Xcode build settings. Complete the Bluetooth setup below.

Installation verifies the SDK files and packages five dynamic dependencies as XCFrameworks in the Pod working directory. Use the Git tag because `:path` skips preparation. The simulator loads the OTA stub from the local Pods directory. Rebuild after moving the project. Test Bluetooth and vendor features on an iPhone.

### Manual installation

1. Copy the entire [sdk/](sdk/) directory. In the app target, open General → Frameworks, Libraries, and Embedded Content, add [CRPSmartBand.xcframework](sdk/CRPSmartBand.xcframework/) and select **Embed & Sign**. Xcode selects the platform slice. Add the XCFramework just once.
2. Under Framework Search Paths → **Any iOS Device SDK**, add the directory containing the vendor libraries, for example `$(PROJECT_DIR)/sdk`. Configure the libraries as shown below. Check [dependency compatibility](https://moyoung-dev.github.io/watch-sdk-ios/#en-dependencies) before sharing a vendor library with another SDK. Embed one copy of each dynamic library.

| Framework | Version | iPhone configuration |
| --- | --- | --- |
| CRPSmartBand.xcframework | 3.20.0 | arm64, Embed & Sign |
| SpeexKit, JLBmpConvertKit, JLLogHelper | 1.0 | Embed and sign for device builds only |
| RTKOTASDK, RTKLEFoundation | 1.14.0 | Embed and sign the matched pair for device builds only |
| OTAFramework | 1.0 | Keep on the search path for module imports. Already statically linked into the SDK. Skip linking and embedding |

**Simulator** — The XCFramework includes arm64 and x86_64 simulator support. To compile and link the SDK, set Framework Search Paths for **Any iOS Simulator SDK** to `$(PROJECT_DIR)/sdk/SimulatorDependencies`. If your simulator app loads the SDK, embed the six placeholder frameworks from that directory in simulator builds only. These provide symbols for linking. Never call vendor features through them or include them in a device archive. The sample uses demo data and skips loading the SDK on the simulator.

### Required setup for both methods

1. Describe Bluetooth use with `NSBluetoothAlwaysUsageDescription` in Info.plist. In Signing & Capabilities → Background Modes, enable **Uses Bluetooth LE accessories**. SDK 3.20.0 uses Bluetooth state restoration and crashes during initialization if [bluetooth-central](sample/WatchSample/Info.plist) is missing.
2. Use `import CRPSmartBand` in Swift and access `CRPSmartBandSDK.sharedInstance`. See [DeviceSession](sample/WatchSample/DeviceSession.swift) for delegate setup and connection handling.

## Run the sample

1. Open `sample/WatchSample.xcodeproj` and select **WatchSample**. The sample requires iOS 16 or later and was built with Xcode 26.3. For a device build, follow the [local signing instructions](sample/README.md#local-signing), select an iPhone and press ⌘R.
2. Turn on Bluetooth, choose **Device → Scan for watches** and allow access. Check the watch name and full MAC address before selecting it and confirming pairing.
3. Wait for `didState(.connected)`. The sample calls `getBattery` automatically and displays the percentage on Device.
4. Search for `getGoal` in **Features**, run the query and check the callback in **Logs**. Choose **Device → Disconnect** to end the session.

Features depend on the model, firmware and service access. Use files matched to your test watch. Verify Bluetooth, watch face transfers and firmware updates on hardware. See the [sample instructions](sample/README.md).

## Example index

The [full index](sample/EXAMPLES.md) covers 364 method declarations and 80 delegate callbacks.

| Guide | Swift |
| --- | --- |
| [§2 Device capabilities](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDevicePlatformInfo) | [`getDevicePlatformInfo`](sample/WatchSample/WatchExamples.swift#L172) |
| [§4 Scan for watches](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-scan) | [`scan`](sample/WatchSample/DeviceSession.swift#L138) |
| [§4 Connect](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-connet) | [`connet`](sample/WatchSample/DeviceSession.swift#L199) |
| [§4 Connection state](https://moyoung-dev.github.io/watch-sdk-ios/#en-callback-didState) | [`didState`](sample/WatchSample/DeviceSession.swift#L380) |
| [§5 Battery](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getBattery) | [`getBattery`](sample/WatchSample/WatchExamples.swift#L236) |
| [§5 Sync time](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setTime) | [`setTime`](sample/WatchSample/WatchExamples.swift#L247) |
| [§5 Step goal](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getGoal) | [`getGoal`](sample/WatchSample/WatchExamples.swift#L258) |
| [§5 Raise to wake](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setQuickView) | [`setQuickView`](sample/WatchSample/WatchExamples.swift#L343) |
| [§5 Watch language](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getLanguage) | [`getLanguage`](sample/WatchSample/WatchExamples.swift#L307) |
| [§6 Daily steps](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSteps) | [`getSteps`](sample/WatchSample/WatchExamples.swift#L481) |
| [§6 Sleep](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSleepData) | [`getSleepData`](sample/WatchSample/WatchExamples.swift#L526) |
| [§6 Heart rate](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-setStartSingleHR) | [`setStartSingleHR`](sample/WatchSample/WatchExamples.swift#L578) |
| [§6 Blood oxygen history](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAutoO2Data) | [`getAutoO2Data`](sample/WatchSample/WatchExamples.swift#L662) |
| [§7 Alarms](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAlarms) | [`getAlarms`](sample/WatchSample/WatchExamples.swift#L1063) |
| [§7 Hydration goal](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getDrinkWaterGoal) | [`getDrinkWaterGoal`](sample/WatchSample/WatchExamples.swift#L1169) |
| [§8 Watch face tags](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getNewWatchFaceTagList) | [`getNewWatchFaceTagList`](sample/WatchSample/WatchExamples.swift#L1314) |
| [§8 Watch face transfer](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startChangeWatchFaceFromFile) | [`startChangeWatchFaceFromFile`](sample/WatchSample/WatchExamples.swift#L1392) |
| [§8 Contact capacity](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getContactProfile) | [`getContactProfile`](sample/WatchSample/WatchExamples.swift#L1580) |
| [§9 Firmware version](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getSoftver) | [`getSoftver`](sample/WatchSample/WatchExamples.swift#L1721) |
| [§9 Online firmware update](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-startUpgrede) | [`startUpgrede`](sample/WatchSample/WatchExamples.swift#L1749) |
| [§10 GPS tracks](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getGPSDataRecordList) | [`getGPSDataRecordList`](sample/WatchSample/WatchExamples.swift#L1829) |
| [§10 Offline maps](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getOfflineMapProfile) | [`getOfflineMapProfile`](sample/WatchSample/WatchExamples.swift#L1885) |
| [§10 AI support](https://moyoung-dev.github.io/watch-sdk-ios/#en-use-getAISupport) | [`getAISupport`](sample/WatchSample/WatchExamples.swift#L1934) |

## Support and licensing

[Release notes](CHANGELOG.md) · [Support](SUPPORT.md) · [Report a security issue](SECURITY.md)

[Sample and documentation copyright](LICENSE) · [Commercial SDK license](https://cdn.moyoung.com/HTML/sdk-license.html) · [Third-party notices](THIRD_PARTY_NOTICES.txt)