#if targetEnvironment(simulator)
import Foundation

// Offline fixtures only. Simulator builds never link or call the BLE SDK.
extension DeviceSession {
    func simulate(_ action: GuideAction, _ args: ExampleInput, _ token: UUID,
                  _ reply: @escaping (ExampleResponse) -> Void) {
        later(0.25) { session in
            guard session.tokens[action.id] == token else { return }
            if let key = action.readback {
                var fields: Values = args.values
                if let goal = try? args.int("goal") { fields = ["value": goal] }
                session.fixtures[key] = fields
            }
            if let names = action.callbacks {
                for name in names where action.kind != .transfer {
                    let values = name == "supportLanguagesHander" ? ["value": [0, 1, 2, 4]] :
                        session.fixtures[action.id] ?? session.fixture(action.id)
                    reply(.received(name, values))
                }
            } else if action.kind == .read && action.event == nil {
                reply(.value(session.fixture(action.id)))
            } else { reply(.sent) }
            guard let event = action.event else { return }
            if action.kind == .transfer {
                for i in 1...5 {
                    session.later(Double(i) * 0.7) { s in
                        guard s.transfer == action.id, s.tokens[action.id] == token else { return }
                        let values: Values = ["state": i == 5 ? "completed" : "uploading", "progress": i * 20]
                        s.deliver(event, values)
                        if action.callbacks != nil {
                            reply(.received(i == 5 ? "completionHandler" : "progressHandler", values))
                        }
                    }
                }
            } else { session.demoEvent(event) }
        }
    }

    func demoEvent(_ event: String) {
        guard let action = GuideModule.byID[event], action.kind == .event else { return }
        let values: Values
        switch event {
        case "receiveHeartRate": values = ["heartRate": 72]
        case "receiveRealTimeHeartRate": values = ["heartRate": 72, "rri": 833]
        case "receiveBloodPressure": values = ["heartRate": 72, "sbp": 116, "dbp": 75]
        case "receiveSpO2": values = ["o2": 98]
        case "receiveSteps": values = fixture("getSteps")
        case "receiveSportList": values = ["list": [101, 102]]
        case "receiveGPSDataRecordList": values = ["time": [1712700000]]
        case "receiveOfflineMapProfile": values = fixture("getOfflineMapProfile")
        case "receiveHRV": values = ["hrv": 42]
        case "receiveStress": values = ["stress": 32]
        default: values = action.demo == "✓" ? [:] : ["demo": action.demo ?? action.method]
        }
        deliver(event, values)
    }

    private func fixture(_ id: String) -> Values {
        switch id {
        case "getBattery": return ["value": 86]
        case "getGoal": return ["value": 8000]
        case "getSoftver": return ["value": "DEMO-1.2"]
        case "getMac": return ["value": "02:00:00:00:02:A2"]
        case "getOTAMac": return ["value": "02:00:00:00:02:A3"]
        case "getDevicePlatformInfo": return ["platform": 6, "chip": 1]
        case "checkLatest": return ["version": "DEMO-1.3", "tpVersion": "DEMO-1.4"]
        case "getBrightnessInfo": return ["value": 3, "max": 5]
        case "getQuickViewTime","getSleepTime","getDisturbTime": return ["start": "08:00", "end": "22:00"]
        case "getProfile": return ["height": 170, "weight": 65, "age": 30]
        case "getSteps","getHistoryStepData": return ["steps": 4260, "kcal": 156, "distance": 2900]
        case "getSleepData","getSleepDataWithREM","getHistorySleepData","getNapsSleep","getNapsSleepHistory":
            return ["deep": 130, "light": 315]
        case "getBPRecordData","getFullDayBPData": return ["sbp": 116, "dbp": 75]
        case "getAlarms","getNewVerAlarm": return ["hour": 7, "minute": 30, "weekday": [1,2,3,4,5]]
        case "getDrinkWaterGoal": return ["goal": 2000]
        case "getTodayDrinkWaterTotalValue","getDrinkWaterRecord": return ["ml": 250]
        case "getWorldClockInfo": return ["count": 2, "max": 5]
        case "getWorldClockDetail": return ["city": "Beijing", "offset": 8]
        case "getWatchFaceSupportModel","getNewWatchFaceSupportModel": return ["supportModel": [12,14,18], "udtMaxSize": 524288]
        case "getNewWatchFaceTagList": return ["tagList": ["1 · Sport","2 · Classic"]]
        case "getWatchFacePointerList","getWatchFacePointerBy": return ["id": 5]
        case "getWatchFaceInfo","getWatchFaceInfoByID","getNewWatchFaceList","getNewWatchFaceInfo","getMultityScreenMarketList":
            return ["id": 123, "name": "Classic"]
        case "getJLScreenMarketVersionInfo","getZKScreenMarketVersionInfo": return ["apiVersion": 1, "funcVersion": 2]
        case "getUDTMaxSize","getJL707WatchFaceMemorySize","getJL707AIWatchFaceMemorySize": return ["value": 524288]
        case "getContactProfile","getECardProfile": return ["max": 10, "width": 96, "height": 96]
        case "getOfflineMapProfile": return ["zooms": [13,14,15], "free": 4194304]
        case "getExerciseDayGoal","getNormalExerciseGoal": return ["steps": 10000, "kcal": 350]
        case "getCalendar","getCalendarReminder": return ["title": "Demo", "time": Date()]
        case "getEmergencyContact","getECardInfo": return ["name": "Demo"]
        case "getTalkBluetoothName": return ["name": "Demo Audio"]
        case "getOfflineMapDeviceID","getOfflineMapLicenseID": return ["value": "DEMO-ID"]
        case "getConnectedBand","retrievePeripherals": return ["name": "Demo Watch"]
        case "getGPSRecordData": return ["latitude": 31.23, "longitude": 121.47]
        case "getUnit","getTemperatureUnit","checkDFUState": return ["value": 0]
        case "getPrayerCalibrationTimes": return ["times": [0,0,0,0,0,0,0]]
        default:
            if id.contains("Interval") { return ["interval": 30] }
            if id.contains("O2") && id.contains("Data") { return ["o2": [97,98,99]] }
            if id.contains("TemperatureData") { return ["temp": [36.5,36.6]] }
            if id.contains("Heart") || id.contains("HrData") { return ["bpm": [72,75,73]] }
            if id.contains("Stress") || id.contains("HRV") { return ["value": 36] }
            if id.contains("Image") || id.contains("Screen") || id.contains("Size") { return ["width": 240,"height": 280] }
            if id.contains("Support") || id.contains("Notification") { return ["types": [1,3,4]] }
            if id.contains("Data") || id.contains("24Hour") { return ["values": [10,20,30]] }
            return ["value": 1]
        }
    }
}
#endif
