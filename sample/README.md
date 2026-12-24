# Da Fit Watch · Swift Sample

English · [简体中文](README_CN.md) · [Download offline guide (HTML)](https://github.com/moyoung-dev/watch-sdk-ios/releases/download/v3.20.0/MoYoung-Watch-iOS-Guide-3.20.0.html)

Scan for a watch, connect, read battery level and run examples from the catalog. Device, Features and Logs share one [DeviceSession](WatchSample/DeviceSession.swift). The SwiftUI sample targets iOS 16 or later and uses SDK 3.20.0. Built with Xcode 26.3.

<img src="../screenshots/en-device.png" width="31%" alt="Device"> <img src="../screenshots/en-features.png" width="31%" alt="Features"> <img src="../screenshots/en-logs.png" width="31%" alt="Logs">

## Run the sample

The sample includes the SDK manually. You can open it without running `pod install`. See [CocoaPods installation](../README.md#cocoapods-github) for your own app.

1. Open `sample/WatchSample.xcodeproj` and select **WatchSample**. Keep [sdk/](../sdk/) beside sample/ in both a clone and an extracted ZIP. CRPSmartBand.xcframework and its dependencies are included. No dependency download or SDK source checkout is required.
2. **Simulator** — Select an iPhone simulator and press ⌘R. Demo mode uses [illustrative data](WatchSample/SimulatorExamples.swift), with no vendor frameworks or BLE. The screenshots show this mode. Press ⌘U to run [the UI tests](Tests/WatchSampleUITests.swift).
3. **iPhone** — Set up [local signing](#local-signing). Select your phone and press ⌘R. The app follows system language. To switch between English and Simplified Chinese use Scheme → Run → Options.
4. Enable Bluetooth. In Device, tap **Scan for watches** and grant permission. Scanning runs for 10 seconds after `didBluetoothState(.poweredOn)`. If denied, open Settings. The SDK may reconnect to a saved watch automatically.
5. Watches are sorted by RSSI, strongest first. Repeat discoveries update the existing row. Ties are sorted by MAC address and unknown signals appear last. Check the name and full MAC address before connecting. Selecting a result stops the scan and calls `connet`. Confirm pairing if requested through `receiveConnectConfirm(.wairPair)`. Wait for `didState(.connected)` and an automatic `getBattery` reading.
6. Open Features and search for `getGoal`. Tap **Read**. To edit the goal, enter a value after a successful query and confirm. The sample calls `setGoal`, waits about 0.8 seconds, then reads the goal back for comparison.
7. Filter Logs by method or event type. Copy the filtered list or long-press a single entry. The last 250 events stay in memory. Copied entries expire after five minutes on the local device. Identifiers, personal readings and free-form firmware strings are omitted.
8. **Disconnect** keeps the binding for `reConnet`. Confirm **Unpair watch** to call `remove` and clear the SDK binding. Some models maintain separate call-audio pairing in system Bluetooth settings.

**Required on iPhone** — SDK 3.20.0 uses Bluetooth state restoration. The sample’s [Info.plist](WatchSample/Info.plist) includes `bluetooth-central` in `UIBackgroundModes`. In your own app target, select **Uses Bluetooth LE accessories** under Signing & Capabilities → Background Modes and keep the `NSBluetoothAlwaysUsageDescription` usage description. Omitting the background mode crashes initialization even for foreground scans.

## Local signing

For an iPhone build, create `Signing.local.xcconfig` next to `WatchSample.xcodeproj`. Replace the placeholder with your Apple developer team ID. Omit the second line if the default bundle identifier works for your team.

```xcconfig
DEVELOPMENT_TEAM = <TEAM_ID>
PRODUCT_BUNDLE_IDENTIFIER = com.example.mywatch
```

The [shared configuration](Signing.xcconfig) loads this file for Debug and Release. Edit the local file to keep team and bundle ID changes out of the shared Xcode project. Git ignores this file. Simulator builds work without it.

## Explore by chapter

The [example index](EXAMPLES.md) links 78 modules, 364 method declarations including two overload pairs and 80 delegate callbacks to both guide translations and the Swift source. Setup is covered by the project and quick start.

Filter by chapter or search for a method, English or Chinese name. Tap the method name at the top of a detail page to see every operation, or swipe through the buttons below it. Select enum values, enter comma-separated integers and add rows for lists. Use Files to select images, binary data or firmware. Temporary copies are removed on next launch.

| Chapter | Try this |
| --- | --- |
| §2, §4 Session and connection | Trigger scanning, pairing and reconnection on Device. Search for `didState` to inspect state. Leave `showLog` off unless debugging. The SDK may print sensitive information. |
| §5 Settings | Read `getQuickView`, switch to `setQuickView`, toggle and confirm. Tap the readback shortcut and run the query. `getLanguage` shows both callbacks. |
| §6 Health and fitness | Run `setStartSingleHR`, inspect `receiveHeartRate` and stop with `setStopSingleHR`. `getAutoO2Data` shows separate results for today and yesterday. |
| §7 Reminders | Read `getAlarms`, edit the ID, time and repeat days in `setAlarm`, confirm and read back. |
| §8 Faces and tools | Open prerequisites on `getNewWatchFaceTagList` to query version, templates, platform and market version. Verify the fields, then run `getNewWatchFaceList` by tag and `getNewWatchFaceInfo` by ID. Transfer a compatible local file with `startChangeWatchFaceFromFile` and watch `receiveUpgradeScreen`. Query `getContactProfile` before sending contacts. |
| §9 Firmware | Run `getSoftver`, `getMac` and `checkLatest`. Nordic and JieLi share `startUpgrede` or `startUpgradeFromFile`, `receiveUpgrede` and `stopUpgrade`. Use matching test hardware and firmware with stable power. Use the address returned by `getOTAMac` for Huntersun. Follow the guide for other platforms. |
| §10 Extensions | Check zoom levels with `getOfflineMapProfile`, select tiles by zoom for `startOfflineMapTransfer` and inspect progress and completion. For AI and weather, inspect incoming requests and use the matching send action to reply. |

## Results and diagnostics

[Device calls](WatchSample/WatchExamples.swift) and [delegate callbacks](WatchSample/DelegateExamples.swift) share [session handling](WatchSample/GuideSession.swift). The first response timeout is 30 seconds for ordinary queries and 10 minutes for transfers. A UI timeout does not cancel the device operation. Verify the watch before retrying. Fire-and-forget actions show a sent status. 86 operations offer a readback shortcut. Event cards show the latest result and time. Large arrays and binary data are summarized.

Cached response objects are cleared on disconnect. The simulator uses fixtures and offers a Simulate callback button for events. Device support depends on the model, firmware, file format and service permissions. No firmware, map tiles, credentials or AI backend are supplied.

Run `python3 Tests/verify_examples.py` from sample to compare both guide translations, the catalog and Swift call sites. It checks SDK method names, overload counts and delegate callbacks across the device and simulator interfaces. Use `--write` to update the index after source changes. With an iPhone simulator running, use `./Tests/check-simulator.sh` to validate example inputs, event rendering, OTA address selection and connection state handling offline. Run the [UI tests](Tests/WatchSampleUITests.swift) with ⌘U on a simulator. Verify permission denial, cancellation, reconnect, device responses and transfers separately on hardware. Record the iOS version, watch model and firmware.

Xcode selects and embeds the device slice of `../sdk/CRPSmartBand.xcframework`. Simulator builds exclude the SDK and placeholder frameworks. The [build phase](embed-device-frameworks.sh) embeds SpeexKit, JLBmpConvertKit, JLLogHelper, RTKOTASDK and RTKLEFoundation on device. OTAFramework is a compile-time dependency and is excluded from the app bundle. Keep versions matched and confirm licensing before distributing any binaries.
