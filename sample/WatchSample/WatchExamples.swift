// iOS SDK 3.20.0 · Direct calls, grouped in the same order as the guide.
// Device discovery, pairing replies, connection and unbinding live in DeviceSession.
#if !targetEnvironment(simulator)
import UIKit
import CoreBluetooth
import CoreLocation
import CRPSmartBand

enum WatchExamples {
    typealias Reply = (ExampleResponse) -> Void

    static func run(_ command: GuideAction, sdk: CRPSmartBandSDK, input: ExampleInput,
                    reply: @escaping Reply) throws {
        switch command.id {
        case "getDevicePlatformInfo":
            try capabilities(command.id, sdk, input, reply)
        case "sendFirstConnect":
            try connection(command.id, sdk, input, reply)
        case "getMac", "getConnectedBand", "retrievePeripherals":
            try peripherals(command.id, sdk, input, reply)
        case "connectConfirm", "connectConfirmByRandomCode":
            try pairing(command.id, sdk, input, reply)
        case "removeBond":
            try unbind(command.id, sdk, input, reply)
        case "getBattery":
            try battery(command.id, sdk, input, reply)
        case "setTime":
            try time(command.id, sdk, input, reply)
        case "getGoal", "setGoal":
            try goal(command.id, sdk, input, reply)
        case "getTimeformat", "setTimeFormat", "getUnit", "setUnit":
            try clock(command.id, sdk, input, reply)
        case "setLanguageVersion":
            try watch_edition(command.id, sdk, input, reply)
        case "getLanguage", "setLanguage":
            try watch_language(command.id, sdk, input, reply)
        case "getBrightnessInfo", "setBrightness":
            try brightness(command.id, sdk, input, reply)
        case "getQuickView", "setQuickView", "getQuickViewTime", "setQuickViewTime", "getAutoLockTime", "sendAutoLockTime", "readTapToWake", "setTapToWake":
            try wrist(command.id, sdk, input, reply)
        case "getProfile", "setProfile", "setStepLength":
            try profile(command.id, sdk, input, reply)
        case "getActionButton", "getExerciseSupportTypes", "getGameSupportTypes", "setActionButton", "getVibrationStrength", "setVibrationStrength", "getDeviceNameMaxLength", "setDeviceName", "getViews", "setViews":
            try system(command.id, sdk, input, reply)
        case "getPowerSaveState", "setPowerSaveState", "getDeviceMode", "setDeviceUserMode", "restart", "shutDown", "reset":
            try power(command.id, sdk, input, reply)
        case "getSteps", "get24HourSteps", "getAgo24HourSteps", "get24HourCals", "getAgo24HourCals", "get24HourDistances", "getAgo24HourDistances", "getHistoryStepData", "getHistorySegmentSteps":
            try steps(command.id, sdk, input, reply)
        case "getSleepData", "getSleepDataWithREM", "getHistorySleepData", "getNapsSleep", "getNapsSleepHistory", "getSleepTime", "setSleepTime":
            try sleep(command.id, sdk, input, reply)
        case "getAllData", "getAllDataWithREM":
            try history(command.id, sdk, input, reply)
        case "setStartSingleHR", "setStopSingleHR", "setStartHeart", "setStopHeart", "getHeartData", "getHeartRecordData":
            try heart_rate(command.id, sdk, input, reply)
        case "get24HourHeartRateInterval", "set24HourHeartRate", "get24HourHeartRate", "getAgo24HourHeartRate", "getFullDayHeartRate", "getHistoryHrData", "getHeartRateRemind", "sendHeartRateRemind":
            try heart_schedule(command.id, sdk, input, reply)
        case "setStartSpO2", "setStopSpO2", "getO2RecordData", "getAutoO2Interval", "setAutoO2", "getAutoO2Data", "getFullDayO2Status", "setFullDayO2Status", "getFullDayO2Data", "getHistoryO2Data":
            try oxygen(command.id, sdk, input, reply)
        case "setStartBlood", "setStopBlood", "setCalibrationBlood", "getBPRecordData", "getFullDayBPStatus", "setFullDayBPStatus", "getFullDayBPData":
            try pressure(command.id, sdk, input, reply)
        case "sendSingleTemperatureStart", "sendSingleTemperatureEnd", "getAutoTemperatureState", "sendAutoTemperature", "getAutoTemperatureData", "getTemperatureUnit", "setTemperatureUnit", "getFullDayTemperatureStatus", "setFullDayTemperatureStatus", "getFullDayTemperatureData":
            try temperature(command.id, sdk, input, reply)
        case "getHRVIsSupport", "setStartHRV", "setStopHRV", "getHRVRecord", "getStressIsSupport", "setStartStress", "setStopStress", "getStressRecord":
            try hrv(command.id, sdk, input, reply)
        case "getHRVInterval", "setHRV", "getHRVCount", "getHRVData", "startHRVMeasure", "stopHRVMeasure", "getAutoStressInterval", "setAutoStress", "getTodayAutoStressData", "getYesterDayAutoStressData", "getHistoryStressData":
            try legacy_hrv(command.id, sdk, input, reply)
        case "getNewHRVInterval", "setNewHRVInterval", "getNewAutoStressInterval", "setNewAutoStressInterval", "getNewHistoryHRVData", "getNewHistoryStressData", "getNewHistoryO2Data":
            try daily(command.id, sdk, input, reply)
        case "isNewECGMeasurementVersion", "startECGMeasure", "stopECGMeasure", "getLastMeasureECGData", "sendECGHeartRate":
            try ecg(command.id, sdk, input, reply)
        case "getSportData", "getSportRecordList", "getSportRecordData", "setSportState":
            try workouts(command.id, sdk, input, reply)
        case "getNormalExerciseGoal", "setNormalExerciseGoal", "getExerciseDayGoal", "setExerciseDayGoal", "getExerciseState", "setExerciseState":
            try exercise_goals(command.id, sdk, input, reply)
        case "getAthleticAbility", "getTrainingAnalysis", "getPhysicalRecovery", "getConsumption":
            try analysis(command.id, sdk, input, reply)
        case "sendAISportReportPermissionState", "sendAISportReportGenerationState", "sendAISportReport":
            try ai_report(command.id, sdk, input, reply)
        case "setFindDevice", "sendFindingPhone", "stopFindPhone":
            try find(command.id, sdk, input, reply)
        case "getNotifications", "setNotification", "getNotificationSupportType", "getNotificationState", "setNotificationState":
            try notifications(command.id, sdk, input, reply)
        case "getAlarms", "setAlarm", "getNewVerAlarm", "setNewVerAddAlarm", "setNewVerAlarm", "setNewVerDeleteAlarm", "setNewVerDeleteAllAlarm":
            try alarms(command.id, sdk, input, reply)
        case "getRemindersToMove", "setRemindersToMove", "getSitRemindInfo", "setSitRemind", "getDisturbTime", "setDisturbTime", "getHandWashRemind", "sendHandWashRemind", "getMedicineInfo", "setMedicine", "deleteMedicine", "deleteAllMedicine":
            try reminders(command.id, sdk, input, reply)
        case "getDrinkWaterRemind", "sendDrinkWaterRemind", "fatigueReminder", "readNewDrinkWaterRemind", "setNewDrinkWaterRemind", "getDrinkWaterGoal", "setDrinkWaterGoal", "getTodayDrinkWaterTotalValue", "setTodayDrinkWaterTotalValue":
            try hydration(command.id, sdk, input, reply)
        case "getDrinkWaterRecord", "addDrinkWater", "modifyDrinkWater", "deleteDrinkWater", "setDrinkWaterRecord":
            try water_records(command.id, sdk, input, reply)
        case "getCalendarConfig", "getCalendar", "setCalendar", "deleteCalendar", "deleteAllCalendar", "getCalendarReminder", "setCalendarReminder":
            try calendar(command.id, sdk, input, reply)
        case "getPhysiological", "setPhysiological":
            try cycle(command.id, sdk, input, reply)
        case "getDial", "setDial":
            try dial(command.id, sdk, input, reply)
        case "getWatchFaceSupportModel", "getNewWatchFaceSupportModel", "getUDTMaxSize", "getJLScreenMarketVersionInfo", "getZKScreenMarketVersionInfo":
            try market_inputs(command.id, sdk, input, reply)
        case "getNewWatchFaceTagList":
            try face_tags(command.id, sdk, input, reply)
        case "getNewWatchFaceList":
            try face_list(command.id, sdk, input, reply)
        case "getNewWatchFaceInfo":
            try face_detail(command.id, sdk, input, reply)
        case "getWatchFaceInfo", "getWatchFaceInfoByID":
            try legacy_market(command.id, sdk, input, reply)
        case "startChangeWatchFace", "startChangeWatchFaceFromFile", "stopChangeWatchFace":
            try face_install(command.id, sdk, input, reply)
        case "getMultityScreenMarketList", "deleteMultityScreenMarket":
            try installed_faces(command.id, sdk, input, reply)
        case "getScreenContent", "startChangeScreen", "stopChangeScreen", "setupScreenContent":
            try custom_face(command.id, sdk, input, reply)
        case "getJL707WatchFaceSizeInfo", "getJL707WatchFaceMemorySize", "getJL707WatchFaceElementSetConfig", "setJL707WatchFaceElementSetConfig", "getJL707WatchFaceImageInfo", "startJL707WatchFacePhotoAlbum", "clearJL707WatchFaceImage":
            try jl707(command.id, sdk, input, reply)
        case "getJL707WatchFaceAPIVerison", "getWatchFacePointerList", "getWatchFacePointerBy":
            try pointers(command.id, sdk, input, reply)
        case "getJL707AIWatchFaceMemorySize", "getJL707AIWatchFaceElementConfig", "setJL707AIWatchFaceElementConfig", "getJL707AIWatchFaceImageInfo", "setJL707GPTPreImage", "startJL707AIWatchFace", "clearJL707AIWatchFaceImage":
            try ai_face(command.id, sdk, input, reply)
        case "setGPTPreImage", "stopGPTPreImage", "getGPTScreenContent", "setupGPTScreenContent", "startGPTScreen", "stopGPTScreen":
            try gpt_face(command.id, sdk, input, reply)
        case "getContactProfile", "getContactSupportVer", "getContactCount", "setContact", "deleteContact", "cleanAllContact":
            try contacts(command.id, sdk, input, reply)
        case "getECardProfile", "getECardInfo", "setECard", "setECardSequenceArray", "deleteECard":
            try cards(command.id, sdk, input, reply)
        case "getEmergencyContact", "setEmergencyContact", "getSOSSwitch", "setSOSSwitch":
            try sos(command.id, sdk, input, reply)
        case "getWorldClockInfo", "getWorldClockDetail", "setWorldClock", "setWorldClockSequence", "deleteWorldClock", "setClearWorldClock":
            try world(command.id, sdk, input, reply)
        case "switchCameraView", "exitCameraView", "getTalkBluetoothName", "getTalkBluetoothConnectState", "setA2DPControl":
            try media(command.id, sdk, input, reply)
        case "getSoftver", "checkDFUState":
            try firmware_version(command.id, sdk, input, reply)
        case "checkLatest":
            try latest(command.id, sdk, input, reply)
        case "startUpgrede", "startUpgradeFromFile", "stopUpgrade":
            try nordic_jieli(command.id, sdk, input, reply)
        case "getOTAMac", "startHTXOTA", "startOTAFromFile", "HTXConnect", "reconnectHTX", "stopHTXOTA", "startRealTekUpgrade", "startRealTekUpgradeFromFile", "startTpUpgrade", "startTpUpgradeFromFile", "startGoodixUpgradeFromFile":
            try other_firmware(command.id, sdk, input, reply)
        case "getGPSDataRecordList", "getGPSRecordData", "syncGPSAuxiliary", "startSyncEPO", "startSyncEPOWithSDK", "setAltitude":
            try gps(command.id, sdk, input, reply)
        case "getSupportNavigation", "startNavigation", "setupCurrentNavigationInfo", "finishNavigation":
            try navigation(command.id, sdk, input, reply)
        case "getOfflineMapProfile", "getOfflineMapLicenseID", "getOfflineMapDeviceID", "clearOfflineMapCredentials", "startOfflineMapTransfer", "sendOfflineMapDataInfo", "sendOfflineMapData", "deleteOfflineMapOnDevice":
            try offline_maps(command.id, sdk, input, reply)
        case "getAISupport", "getAIAgentSupport":
            try ai_support(command.id, sdk, input, reply)
        case "getGPTSupportType", "setGPTState", "setGPTQuestion", "setGPTAnswer", "setGPTStreamAnswer":
            try chat(command.id, sdk, input, reply)
        case "sendAIAgentState", "sendAIAgentQuestion", "sendAIAgentAnswering", "sendAIAgentAnswer":
            try agent(command.id, sdk, input, reply)
        case "sendHealthAdvice", "sendHealthAdviceState", "sendHealthReport", "sendHealthReportState":
            try health_content(command.id, sdk, input, reply)
        case "sendTCNewsLoginQRCode", "sendTCNewsLoginQRCode-data", "sendTCNewsLoginStatus", "sendTCNewsLoginStatus-data", "sendTCNewsDataFinish", "sendTCNewsState":
            try news(command.id, sdk, input, reply)
        case "sendCityName", "setWeather", "setForecastWeather", "setNewVerWeather":
            try weatherExamples(command.id, sdk, input, reply)
        case "getStockSupportInfo", "setStockData", "setStockSequence", "deleteStock", "setNullStockData":
            try stocks(command.id, sdk, input, reply)
        case "getTasbihReminder", "setTasbihReminder", "setPrayerLocationInfo", "getDuasRemindeSwitch", "setDuasRemindeSwitch", "getDuascalcMethods", "setDuascalcMethods", "getPrayerCalibrationTimes", "setPrayerCalibrationTime":
            try prayer(command.id, sdk, input, reply)
        case "getAllahName", "setAllahName", "setCancelAllahName", "getDuas", "setDuas", "setCancelDuas":
            try prayer_items(command.id, sdk, input, reply)
        case "sendVoiceAuth":
            try voice_auth(command.id, sdk, input, reply)
        default: throw InputError(command.id)
        }
    }

    // MARK: §2 设备能力 · Device capabilities
    private static func capabilities(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getDevicePlatformInfo":
            sdk.getDevicePlatformInfo({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §4 连接与重连 · Connect and reconnect
    private static func connection(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "sendFirstConnect":
            sdk.sendFirstConnect()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §4 查找已知外设 · Known peripherals
    private static func peripherals(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getMac":
            sdk.getMac({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getConnectedBand":
            sdk.getConnectedBand({ peripherals, error in
                reply(.callback("handler", ["peripherals": peripherals], error))
            })
        case "retrievePeripherals":
            let identifier = try input.uuid("identifier")
            reply(.value(["result": sdk.retrievePeripherals(identifier: identifier)]))
        default: throw InputError(method)
        }
    }

    // MARK: §4 配对确认 · Pairing confirmation
    private static func pairing(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "connectConfirm":
            let dataValue = try input.bytes("data")
            sdk.connectConfirm(data: dataValue)
            reply(.sent)
        case "connectConfirmByRandomCode":
            let randomCode = try input.int("randomCode")
            sdk.connectConfirmByRandomCode(randomCode: randomCode)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §4 断开与解绑 · Disconnect and unbind
    private static func unbind(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "removeBond":
            sdk.removeBond()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §5 电量 · Battery
    private static func battery(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getBattery":
            sdk.getBattery({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §5 同步时间 · Sync time
    private static func time(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "setTime":
            let timestamp = try input.int("timestamp")
            sdk.setTime(timestamp)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §5 目标步数 · Step goal
    private static func goal(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getGoal":
            sdk.getGoal({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setGoal":
            let goal = try input.int("goal")
            sdk.setGoal(goal)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §5 时间制式与单位 · Clock and units
    private static func clock(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getTimeformat":
            sdk.getTimeformat({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setTimeFormat":
            let typeValue = try input.int("type")
            sdk.setTimeFormat(typeValue)
            reply(.sent)
        case "getUnit":
            sdk.getUnit({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setUnit":
            let unit = try input.int("unit")
            sdk.setUnit(unit)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §5 手表版本 · Watch edition
    private static func watch_edition(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "setLanguageVersion":
            let isChinese = input.flag("isChinese")
            sdk.setLanguageVersion(isChinese)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §5 手表语言 · Watch language
    private static func watch_language(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getLanguage":
            sdk.getLanguage({ value, error in
                reply(.callback("handler", ["value": value], error))
            }, { value, error in
                reply(.callback("supportLanguagesHander", ["value": value], error))
            })
        case "setLanguage":
            let lang = try input.int("lang")
            sdk.setLanguage(lang)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §5 屏幕亮度 · Brightness
    private static func brightness(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getBrightnessInfo":
            sdk.getBrightnessInfo({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "setBrightness":
            let value = try input.int("value")
            sdk.setBrightness(value: value)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §5 抬腕与自动锁屏 · Raise to wake and screen timeout
    private static func wrist(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getQuickView":
            sdk.getQuickView({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setQuickView":
            let isOn = input.flag("isOn")
            sdk.setQuickView(isOn)
            reply(.sent)
        case "getQuickViewTime":
            sdk.getQuickViewTime({ periodTime, error in
                reply(.callback("handler", ["periodTime": periodTime], error))
            })
        case "setQuickViewTime":
            let periodTime = try periodTimeModel(startHour: input.int("periodTime.startHour"), startMin: input.int("periodTime.startMin"), endHour: input.int("periodTime.endHour"), endMin: input.int("periodTime.endMin"))
            sdk.setQuickViewTime(periodTime)
            reply(.sent)
        case "getAutoLockTime":
            sdk.getAutoLockTime({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "sendAutoLockTime":
            let time = try input.int("time")
            sdk.sendAutoLockTime(time)
            reply(.sent)
        case "readTapToWake":
            sdk.readTapToWake({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setTapToWake":
            let openValue = input.flag("open")
            sdk.setTapToWake(open: openValue)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §5 个人资料与步长 · Profile and step length
    private static func profile(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getProfile":
            sdk.getProfile({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setProfile":
            let profile = try ProfileModel(height: input.int("profile.height"), weight: input.int("profile.weight"), age: input.int("profile.age"), gender: input.pick(GenderOption.self, input.int("profile.gender")))
            sdk.setProfile(profile)
            reply(.sent)
        case "setStepLength":
            let length = try input.int("length")
            sdk.setStepLength(length: length)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §5 系统设置与自定义按键 · System settings and buttons
    private static func system(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getActionButton":
            sdk.getActionButton({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getExerciseSupportTypes":
            sdk.getExerciseSupportTypes({ types, error in
                reply(.callback("handler", ["types": types], error))
            })
        case "getGameSupportTypes":
            sdk.getGameSupportTypes({ types, error in
                reply(.callback("handler", ["types": types], error))
            })
        case "setActionButton":
            let model = try CRPWatchButtonActionModel(openType: input.pick(CRPOpenAction.self, input.int("model.openType")), exerciseType: input.pick(CRPOptionsExerciseType.self, input.int("model.exerciseType")), actionType: input.pick(CRPActionEnumeType.self, input.int("model.actionType")), goal: input.int("model.goal"))
            sdk.setActionButton(model: model)
            reply(.sent)
        case "getVibrationStrength":
            sdk.getVibrationStrength(handler: { value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setVibrationStrength":
            let typeValue = try input.int("type")
            sdk.setVibrationStrength(type: typeValue)
            reply(.sent)
        case "getDeviceNameMaxLength":
            sdk.getDeviceNameMaxLength({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setDeviceName":
            let name = input.string("name")
            sdk.getDeviceNameMaxLength { limit, error in
                guard error == .none, name.utf8.count <= limit else {
                    reply(.failure(error == .none ? "name > \\(limit) bytes" : error.label))
                    return
                }
                sdk.setDeviceName(name)
                reply(.sent)
            }
        case "getViews":
            sdk.getViews({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setViews":
            let views = try input.integers("views")
            sdk.setViews(views)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §5 省电与设备维护 · Power and maintenance
    private static func power(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getPowerSaveState":
            sdk.getPowerSaveState({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setPowerSaveState":
            let openValue = input.flag("open")
            sdk.setPowerSaveState(open: openValue)
            reply(.sent)
        case "getDeviceMode":
            sdk.getDeviceMode({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setDeviceUserMode":
            sdk.setDeviceUserMode()
            reply(.sent)
        case "restart":
            sdk.restart()
            reply(.sent)
        case "shutDown":
            sdk.shutDown()
            reply(.sent)
        case "reset":
            sdk.reset()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §6 活动步数 · Activity and steps
    private static func steps(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getSteps":
            sdk.getSteps({ stepModel, error in
                reply(.callback("handler", ["stepModel": stepModel], error))
            })
        case "get24HourSteps":
            sdk.get24HourSteps({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getAgo24HourSteps":
            sdk.getAgo24HourSteps({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "get24HourCals":
            sdk.get24HourCals({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getAgo24HourCals":
            sdk.getAgo24HourCals({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "get24HourDistances":
            sdk.get24HourDistances({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getAgo24HourDistances":
            sdk.getAgo24HourDistances({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getHistoryStepData":
            let day = try input.int("day")
            sdk.getHistoryStepData(day: day, handler: { day, stepModel, error in
                reply(.callback("handler", ["day": day, "stepModel": stepModel], error))
            })
        case "getHistorySegmentSteps":
            let day = try input.int("day")
            sdk.getHistorySegmentSteps(day: day, hanlder: { day, models, error in
                reply(.callback("hanlder", ["day": day, "models": models], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §6 睡眠与小睡 · Sleep and naps
    private static func sleep(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getSleepData":
            sdk.getSleepData({ sleepModel, error in
                reply(.callback("handler", ["sleepModel": sleepModel], error))
            })
        case "getSleepDataWithREM":
            sdk.getSleepDataWithREM({ sleepModel, error in
                reply(.callback("handler", ["sleepModel": sleepModel], error))
            })
        case "getHistorySleepData":
            let day = try input.int("day")
            sdk.getHistorySleepData(day: day, handler: { day, sleepModel, error in
                reply(.callback("handler", ["day": day, "sleepModel": sleepModel], error))
            })
        case "getNapsSleep":
            sdk.getNapsSleep({ napSleepModel, error in
                reply(.callback("handler", ["napSleepModel": napSleepModel], error))
            })
        case "getNapsSleepHistory":
            let day = try input.int("day")
            sdk.getNapsSleepHistory(day: day, handler: { day, napSleepModel, error in
                reply(.callback("handler", ["day": day, "napSleepModel": napSleepModel], error))
            })
        case "getSleepTime":
            sdk.getSleepTime(handler: { info, error in
                reply(.callback("handler", ["info": info], error))
            })
        case "setSleepTime":
            let info = try CRPSleepDetectionInfo(startHour: input.int("info.startHour"), endHour: input.int("info.endHour"))
            sdk.setSleepTime(info: info)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §6 历史数据与日期 · History and day offsets
    private static func history(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getAllData":
            sdk.getAllData({ stepModels, sleepModels, error in
                reply(.callback("handler", ["stepModels": stepModels, "sleepModels": sleepModels], error))
            })
        case "getAllDataWithREM":
            sdk.getAllDataWithREM({ stepModels, sleepModels, error in
                reply(.callback("handler", ["stepModels": stepModels, "sleepModels": sleepModels], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §6 心率 · Heart rate
    private static func heart_rate(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "setStartSingleHR":
            sdk.setStartSingleHR()
            reply(.sent)
        case "setStopSingleHR":
            sdk.setStopSingleHR()
            reply(.sent)
        case "setStartHeart":
            sdk.setStartHeart()
            reply(.sent)
        case "setStopHeart":
            sdk.setStopHeart()
            reply(.sent)
        case "getHeartData":
            sdk.getHeartData()
            reply(.sent)
        case "getHeartRecordData":
            sdk.getHeartRecordData({ heartRecordModels, error in
                reply(.callback("handler", ["heartRecordModels": heartRecordModels], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §6 定时心率与预警 · Heart rate schedules and alerts
    private static func heart_schedule(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "get24HourHeartRateInterval":
            sdk.get24HourHeartRateInterval({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "set24HourHeartRate":
            let interval = try input.int("interval")
            sdk.set24HourHeartRate(interval)
            reply(.sent)
        case "get24HourHeartRate":
            sdk.get24HourHeartRate({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getAgo24HourHeartRate":
            sdk.getAgo24HourHeartRate({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getFullDayHeartRate":
            sdk.getFullDayHeartRate({ today, yesterday, error in
                reply(.callback("handler", ["today": today, "yesterday": yesterday], error))
            })
        case "getHistoryHrData":
            let day = try input.int("day")
            sdk.getHistoryHrData(day: day, handler: { day, value, error in
                reply(.callback("handler", ["day": day, "value": value], error))
            })
        case "getHeartRateRemind":
            sdk.getHeartRateRemind({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "sendHeartRateRemind":
            let remind = try hrRemind(isRemind: input.flag("remind.isRemind"), max: input.int("remind.max"))
            sdk.sendHeartRateRemind(remind)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §6 血氧 · Blood oxygen
    private static func oxygen(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "setStartSpO2":
            sdk.setStartSpO2()
            reply(.sent)
        case "setStopSpO2":
            sdk.setStopSpO2()
            reply(.sent)
        case "getO2RecordData":
            sdk.getO2RecordData({ o2RecordModels, error in
                reply(.callback("handler", ["o2RecordModels": o2RecordModels], error))
            })
        case "getAutoO2Interval":
            sdk.getAutoO2Interval({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setAutoO2":
            let interval = try input.int("interval")
            sdk.setAutoO2(interval)
            reply(.sent)
        case "getAutoO2Data":
            sdk.getAutoO2Data({ value, error in
                reply(.callback("todayHandler", ["value": value], error))
            }, { value, error in
                reply(.callback("yesterdayHandler", ["value": value], error))
            })
        case "getFullDayO2Status":
            sdk.getFullDayO2Status({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setFullDayO2Status":
            let openValue = input.flag("open")
            sdk.setFullDayO2Status(open: openValue)
            reply(.sent)
        case "getFullDayO2Data":
            sdk.getFullDayO2Data({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getHistoryO2Data":
            let day = try input.int("day")
            sdk.getHistoryO2Data(day: day, handler: { day, value, error in
                reply(.callback("handler", ["day": day, "value": value], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §6 血压 · Blood pressure
    private static func pressure(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "setStartBlood":
            sdk.setStartBlood()
            reply(.sent)
        case "setStopBlood":
            sdk.setStopBlood()
            reply(.sent)
        case "setCalibrationBlood":
            let heartRate = try input.int("heartRate")
            let SBP = try input.int("SBP")
            let DBP = try input.int("DBP")
            sdk.setCalibrationBlood(heartRate, SBP, DBP)
            reply(.sent)
        case "getBPRecordData":
            sdk.getBPRecordData({ bpRecordModels, error in
                reply(.callback("handler", ["bpRecordModels": bpRecordModels], error))
            })
        case "getFullDayBPStatus":
            sdk.getFullDayBPStatus({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setFullDayBPStatus":
            let openValue = input.flag("open")
            sdk.setFullDayBPStatus(open: openValue)
            reply(.sent)
        case "getFullDayBPData":
            sdk.getFullDayBPData({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §6 体温 · Temperature
    private static func temperature(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "sendSingleTemperatureStart":
            sdk.sendSingleTemperatureStart()
            reply(.sent)
        case "sendSingleTemperatureEnd":
            sdk.sendSingleTemperatureEnd()
            reply(.sent)
        case "getAutoTemperatureState":
            sdk.getAutoTemperatureState({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "sendAutoTemperature":
            let isOpen = input.flag("isOpen")
            sdk.sendAutoTemperature(isOpen)
            reply(.sent)
        case "getAutoTemperatureData":
            sdk.getAutoTemperatureData({ value, error in
                reply(.callback("todayHandler", ["value": value], error))
            }, { value, error in
                reply(.callback("yesterdayHandler", ["value": value], error))
            })
        case "getTemperatureUnit":
            sdk.getTemperatureUnit({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setTemperatureUnit":
            let unit = try input.int("unit")
            sdk.setTemperatureUnit(unit)
            reply(.sent)
        case "getFullDayTemperatureStatus":
            sdk.getFullDayTemperatureStatus({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setFullDayTemperatureStatus":
            let openValue = input.flag("open")
            sdk.setFullDayTemperatureStatus(open: openValue)
            reply(.sent)
        case "getFullDayTemperatureData":
            sdk.getFullDayTemperatureData({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §6 HRV 与压力 · HRV and stress
    private static func hrv(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getHRVIsSupport":
            sdk.getHRVIsSupport({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setStartHRV":
            sdk.setStartHRV()
            reply(.sent)
        case "setStopHRV":
            sdk.setStopHRV()
            reply(.sent)
        case "getHRVRecord":
            sdk.getHRVRecord({ hrvRecordModels, error in
                reply(.callback("handler", ["hrvRecordModels": hrvRecordModels], error))
            })
        case "getStressIsSupport":
            sdk.getStressIsSupport({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setStartStress":
            sdk.setStartStress()
            reply(.sent)
        case "setStopStress":
            sdk.setStopStress()
            reply(.sent)
        case "getStressRecord":
            sdk.getStressRecord({ stressRecordModels, error in
                reply(.callback("handler", ["stressRecordModels": stressRecordModels], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §6 旧版 HRV 与压力记录 · Legacy HRV and stress
    private static func legacy_hrv(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getHRVInterval":
            sdk.getHRVInterval({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setHRV":
            let interval = try input.int("interval")
            sdk.setHRV(interval)
            reply(.sent)
        case "getHRVCount":
            let dayIndex = try input.int("dayIndex")
            sdk.getHRVCount(dayIndex, { value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getHRVData":
            let dayIndex = try input.int("dayIndex")
            let index = try input.int("index")
            sdk.getHRVData(dayIndex, index, { data, error in
                reply(.callback("handler", ["data": data], error))
            })
        case "startHRVMeasure":
            sdk.startHRVMeasure()
            reply(.sent)
        case "stopHRVMeasure":
            sdk.stopHRVMeasure()
            reply(.sent)
        case "getAutoStressInterval":
            sdk.getAutoStressInterval({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setAutoStress":
            let interval = try input.int("interval")
            sdk.setAutoStress(interval)
            reply(.sent)
        case "getTodayAutoStressData":
            sdk.getTodayAutoStressData({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getYesterDayAutoStressData":
            sdk.getYesterDayAutoStressData({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getHistoryStressData":
            let day = try input.int("day")
            sdk.getHistoryStressData(day: day, handler: { day, value, error in
                reply(.callback("handler", ["day": day, "value": value], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §6 全天自动测量 · Automatic daily readings
    private static func daily(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getNewHRVInterval":
            sdk.getNewHRVInterval({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setNewHRVInterval":
            let interval = try input.int("interval")
            sdk.setNewHRVInterval(interval)
            reply(.sent)
        case "getNewAutoStressInterval":
            sdk.getNewAutoStressInterval({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setNewAutoStressInterval":
            let interval = try input.int("interval")
            sdk.setNewAutoStressInterval(interval)
            reply(.sent)
        case "getNewHistoryHRVData":
            let day = try input.int("day")
            sdk.getNewHistoryHRVData(day: day, handler: { day, value, error in
                reply(.callback("handler", ["day": day, "value": value], error))
            })
        case "getNewHistoryStressData":
            let day = try input.int("day")
            sdk.getNewHistoryStressData(day: day, handler: { day, value, error in
                reply(.callback("handler", ["day": day, "value": value], error))
            })
        case "getNewHistoryO2Data":
            let day = try input.int("day")
            sdk.getNewHistoryO2Data(day: day, handler: { day, value, error in
                reply(.callback("handler", ["day": day, "value": value], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §6 心电数据 · ECG data
    private static func ecg(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "isNewECGMeasurementVersion":
            reply(.value(["result": sdk.isNewECGMeasurementVersion()]))
        case "startECGMeasure":
            sdk.startECGMeasure()
            reply(.sent)
        case "stopECGMeasure":
            sdk.stopECGMeasure()
            reply(.sent)
        case "getLastMeasureECGData":
            sdk.getLastMeasureECGData()
            reply(.sent)
        case "sendECGHeartRate":
            let heartRate = try input.int("heartRate")
            sdk.sendECGHeartRate(heartRate: heartRate)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §6 锻炼记录 · Workouts
    private static func workouts(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getSportData":
            sdk.getSportData({ sportModels, error in
                reply(.callback("handler", ["sportModels": sportModels], error))
            })
        case "getSportRecordList":
            sdk.getSportRecordList()
            reply(.sent)
        case "getSportRecordData":
            let id = try input.int("id")
            sdk.getSportRecordData(id: id, { sportModel, error in
                reply(.callback("handler", ["sportModel": sportModel], error))
            })
        case "setSportState":
            let state = try input.pick(SportType.self, input.int("state"))
            sdk.setSportState(state: state)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §6 平常日与锻炼日目标 · Ordinary and training day targets
    private static func exercise_goals(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getNormalExerciseGoal":
            sdk.getNormalExerciseGoal({ exerciseGoalsModel, error in
                reply(.callback("handler", ["exerciseGoalsModel": exerciseGoalsModel], error))
            })
        case "setNormalExerciseGoal":
            let goals = try CRPExerciseGoalsModel(step: input.int("goals.step"), kcal: input.int("goals.kcal"), distance: input.int("goals.distance"), exerciseTime: input.int("goals.exerciseTime"))
            sdk.setNormalExerciseGoal(goals)
            reply(.sent)
        case "getExerciseDayGoal":
            sdk.getExerciseDayGoal({ exerciseGoalsModel, error in
                reply(.callback("handler", ["exerciseGoalsModel": exerciseGoalsModel], error))
            })
        case "setExerciseDayGoal":
            let goals = try CRPExerciseGoalsModel(step: input.int("goals.step"), kcal: input.int("goals.kcal"), distance: input.int("goals.distance"), exerciseTime: input.int("goals.exerciseTime"))
            sdk.setExerciseDayGoal(goals)
            reply(.sent)
        case "getExerciseState":
            sdk.getExerciseState({ exerciseGoalsStateModel, error in
                reply(.callback("handler", ["exerciseGoalsStateModel": exerciseGoalsStateModel], error))
            })
        case "setExerciseState":
            let state = try CRPExerciseGoalStateModel(state: input.int("state.state"), weekday: input.integers("state.weekday"))
            sdk.setExerciseState(state)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §6 训练分析与恢复 · Training analysis and recovery
    private static func analysis(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getAthleticAbility":
            sdk.getAthleticAbility({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getTrainingAnalysis":
            sdk.getTrainingAnalysis({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getPhysicalRecovery":
            sdk.getPhysicalRecovery({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getConsumption":
            sdk.getConsumption({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §6 AI 运动报告 · AI workout report
    private static func ai_report(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "sendAISportReportPermissionState":
            let isEnabled = input.flag("isEnabled")
            sdk.sendAISportReportPermissionState(isEnabled)
            reply(.sent)
        case "sendAISportReportGenerationState":
            let state = try input.pick(CRPAISportReportGenerationState.self, input.int("state"))
            sdk.sendAISportReportGenerationState(state)
            reply(.sent)
        case "sendAISportReport":
            let timestamp = try input.int("timestamp")
            let sportType = try input.pick(SportType.self, input.int("sportType"))
            let sections = try input.rows("sections").map { row in CRPAISportReportSection(title: row.string("title"), content: row.string("content")) }
            sdk.sendAISportReport(timestamp: timestamp, sportType: sportType, sections: sections)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §7 查找手表与手机 · Find watch or phone
    private static func find(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "setFindDevice":
            sdk.setFindDevice()
            reply(.sent)
        case "sendFindingPhone":
            sdk.sendFindingPhone()
            reply(.sent)
        case "stopFindPhone":
            sdk.stopFindPhone()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §7 通知开关 · Notification settings
    private static func notifications(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getNotifications":
            sdk.getNotifications({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setNotification":
            let switchs = try input.integers("switchs").map { try input.pick(NotificationType.self, $0) }
            sdk.setNotification(switchs)
            reply(.sent)
        case "getNotificationSupportType":
            sdk.getNotificationSupportType({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getNotificationState":
            sdk.getNotificationState({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setNotificationState":
            let states = try input.integers("states")
            sdk.setNotificationState(states)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §7 闹钟 · Alarms
    private static func alarms(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getAlarms":
            sdk.getAlarms({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setAlarm":
            let alarm = try AlarmModel(id: input.int("alarm.id"), enable: input.int("alarm.enable"), type: input.pick(AlarmType.self, input.int("alarm.type")), hour: input.int("alarm.hour"), minute: input.int("alarm.minute"), year: input.int("alarm.year"), month: input.int("alarm.month"), day: input.int("alarm.day"), weekday: input.integers("alarm.weekday"))
            sdk.setAlarm(alarm)
            reply(.sent)
        case "getNewVerAlarm":
            sdk.getNewVerAlarm({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setNewVerAddAlarm":
            let alarm = try AlarmModel(id: input.int("alarm.id"), enable: input.int("alarm.enable"), type: input.pick(AlarmType.self, input.int("alarm.type")), hour: input.int("alarm.hour"), minute: input.int("alarm.minute"), year: input.int("alarm.year"), month: input.int("alarm.month"), day: input.int("alarm.day"), weekday: input.integers("alarm.weekday"))
            sdk.setNewVerAddAlarm(alarm)
            reply(.sent)
        case "setNewVerAlarm":
            let alarm = try AlarmModel(id: input.int("alarm.id"), enable: input.int("alarm.enable"), type: input.pick(AlarmType.self, input.int("alarm.type")), hour: input.int("alarm.hour"), minute: input.int("alarm.minute"), year: input.int("alarm.year"), month: input.int("alarm.month"), day: input.int("alarm.day"), weekday: input.integers("alarm.weekday"))
            sdk.setNewVerAlarm(alarm)
            reply(.sent)
        case "setNewVerDeleteAlarm":
            let id = try input.int("id")
            sdk.setNewVerDeleteAlarm(id)
            reply(.sent)
        case "setNewVerDeleteAllAlarm":
            sdk.setNewVerDeleteAllAlarm()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §7 久坐、勿扰与用药 · Inactivity, quiet hours and medication
    private static func reminders(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getRemindersToMove":
            sdk.getRemindersToMove({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setRemindersToMove":
            let isOn = input.flag("isOn")
            sdk.setRemindersToMove(isOn)
            reply(.sent)
        case "getSitRemindInfo":
            sdk.getSitRemindInfo({ sitRemind, error in
                reply(.callback("handler", ["sitRemind": sitRemind], error))
            })
        case "setSitRemind":
            let sitRemind = try SitRemindModel(period: input.int("sitRemind.period"), steps: input.int("sitRemind.steps"), startHour: input.int("sitRemind.startHour"), endHour: input.int("sitRemind.endHour"))
            sdk.setSitRemind(sitRemind)
            reply(.sent)
        case "getDisturbTime":
            sdk.getDisturbTime({ periodTime, error in
                reply(.callback("handler", ["periodTime": periodTime], error))
            })
        case "setDisturbTime":
            let periodTime = try periodTimeModel(startHour: input.int("periodTime.startHour"), startMin: input.int("periodTime.startMin"), endHour: input.int("periodTime.endHour"), endMin: input.int("periodTime.endMin"))
            sdk.setDisturbTime(periodTime)
            reply(.sent)
        case "getHandWashRemind":
            sdk.getHandWashRemind({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "sendHandWashRemind":
            let remind = try eventRemind(isRemind: input.flag("remind.isRemind"), startHour: input.int("remind.startHour"), startMinute: input.int("remind.startMinute"), remindCount: input.int("remind.remindCount"), remindTimeInterval: input.int("remind.remindTimeInterval"))
            sdk.sendHandWashRemind(remind)
            reply(.sent)
        case "getMedicineInfo":
            sdk.getMedicineInfo()
            reply(.sent)
        case "setMedicine":
            let medicine = try CRPMedicineReminderModel(medincineID: input.int("medicine.medincineID"), pastDay: input.int("medicine.pastDay"), medincineName: input.string("medicine.medincineName"), cycleTime: input.int("medicine.cycleTime"), reminderTimes: input.rows("medicine.reminderTimes").map { row in try CRPMedicineTimeModel(remindTimeHour: row.int("remindTimeHour"), remindTimeMinute: row.int("remindTimeMinute"), pillCount: row.int("pillCount")) })
            sdk.setMedicine(medicine: medicine)
            reply(.sent)
        case "deleteMedicine":
            let id = try input.int("id")
            sdk.deleteMedicine(id: id)
            reply(.sent)
        case "deleteAllMedicine":
            sdk.deleteAllMedicine()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §7 饮水提醒与记录 · Hydration
    private static func hydration(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getDrinkWaterRemind":
            sdk.getDrinkWaterRemind({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "sendDrinkWaterRemind":
            let remind = try drinkWaterRemind(isRemind: input.flag("remind.isRemind"), startHour: input.int("remind.startHour"), startMinute: input.int("remind.startMinute"), remindCount: input.int("remind.remindCount"), remindTimeInterval: input.int("remind.remindTimeInterval"), waterIntake: input.int("remind.waterIntake"))
            sdk.sendDrinkWaterRemind(remind)
            reply(.sent)
        case "fatigueReminder":
            sdk.fatigueReminder()
            reply(.sent)
        case "readNewDrinkWaterRemind":
            sdk.readNewDrinkWaterRemind({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "setNewDrinkWaterRemind":
            let model = try CRPNewDrinkWaterRemind(isRemind: input.flag("model.isRemind"), startHour: input.int("model.startHour"), startMinute: input.int("model.startMinute"), remindCount: input.int("model.remindCount"), remindTimeInterval: input.int("model.remindTimeInterval"))
            sdk.setNewDrinkWaterRemind(model: model)
            reply(.sent)
        case "getDrinkWaterGoal":
            sdk.getDrinkWaterGoal({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setDrinkWaterGoal":
            let goal = try input.int("goal")
            sdk.setDrinkWaterGoal(goal: goal)
            reply(.sent)
        case "getTodayDrinkWaterTotalValue":
            sdk.getTodayDrinkWaterTotalValue({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setTodayDrinkWaterTotalValue":
            let value = try input.int("value")
            sdk.setTodayDrinkWaterTotalValue(value: value)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §7 饮水记录双向同步 · Two-way hydration sync
    private static func water_records(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getDrinkWaterRecord":
            sdk.getDrinkWaterRecord({ records, error in
                reply(.callback("handler", ["records": records], error))
            })
        case "addDrinkWater":
            let record = try CRPNewDrinkWaterRecord(id: input.int("record.id"), hour: input.int("record.hour"), minute: input.int("record.minute"), waterIntake: input.int("record.waterIntake"))
            sdk.addDrinkWater(record: record)
            reply(.sent)
        case "modifyDrinkWater":
            let source = try input.pick(CRPDrinkWaterSource.self, input.int("source"))
            let record = try CRPNewDrinkWaterRecord(id: input.int("record.id"), hour: input.int("record.hour"), minute: input.int("record.minute"), waterIntake: input.int("record.waterIntake"))
            sdk.modifyDrinkWater(source: source, record: record)
            reply(.sent)
        case "deleteDrinkWater":
            let source = try input.pick(CRPDrinkWaterSource.self, input.int("source"))
            let recordID = try input.int("recordID")
            sdk.deleteDrinkWater(source: source, recordID: recordID)
            reply(.sent)
        case "setDrinkWaterRecord":
            let records = try input.rows("records").map { row in try CRPNewDrinkWaterRecord(id: row.int("id"), hour: row.int("hour"), minute: row.int("minute"), waterIntake: row.int("waterIntake")) }
            sdk.setDrinkWaterRecord(records: records)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §7 日历 · Calendar
    private static func calendar(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getCalendarConfig":
            sdk.getCalendarConfig(handler: { model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getCalendar":
            let id = try input.int("id")
            sdk.getCalendar(id: id, handler: { model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "setCalendar":
            let calendar = try CRPCalendarModel(id: input.int("calendar.id"), title: input.string("calendar.title"), startTime: input.date("calendar.startTime"), endTime: input.date("calendar.endTime"))
            try input.require(calendar.startTime < calendar.endTime, "startTime < endTime")
            sdk.setCalendar(calendar: calendar)
            reply(.sent)
        case "deleteCalendar":
            let id = try input.int("id")
            sdk.deleteCalendar(id: id)
            reply(.sent)
        case "deleteAllCalendar":
            sdk.deleteAllCalendar()
            reply(.sent)
        case "getCalendarReminder":
            sdk.getCalendarReminder(handler: { model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "setCalendarReminder":
            let model = try CRPCalendarRemindModel(isRemind: input.flag("model.isRemind"), remindTime: input.int("model.remindTime"))
            sdk.setCalendarReminder(model: model)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §7 生理周期提醒 · Cycle reminders
    private static func cycle(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getPhysiological":
            sdk.getPhysiological({ physiological, error in
                reply(.callback("handler", ["physiological": physiological], error))
            })
        case "setPhysiological":
            let physiological = try Physiological(reminderModels: input.integers("physiological.reminderModels"), cycleTime: input.int("physiological.cycleTime"), menstruationTime: input.int("physiological.menstruationTime"), lastTimeMonth: input.int("physiological.lastTimeMonth"), lastTimeDay: input.int("physiological.lastTimeDay"), remindTimeHour: input.int("physiological.remindTimeHour"), remindTimeMinute: input.int("physiological.remindTimeMinute"))
            sdk.setPhysiological(physiological)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §8 内置表盘切换 · Built-in watch faces
    private static func dial(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getDial":
            sdk.getDial({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setDial":
            let typeValue = try input.int("type")
            sdk.setDial(typeValue)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §8 新版市场 · 设备参数 · New catalog · Device parameters
    private static func market_inputs(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getWatchFaceSupportModel":
            sdk.getWatchFaceSupportModel({ supportModel, error in
                reply(.callback("handler", ["supportModel": supportModel], error))
            })
        case "getNewWatchFaceSupportModel":
            sdk.getNewWatchFaceSupportModel({ supportModel, error in
                reply(.callback("handler", ["supportModel": supportModel], error))
            })
        case "getUDTMaxSize":
            sdk.getUDTMaxSize({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getJLScreenMarketVersionInfo":
            sdk.getJLScreenMarketVersionInfo({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getZKScreenMarketVersionInfo":
            sdk.getZKScreenMarketVersionInfo({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §8 新版市场 · 查询标签 · New catalog · Query tags
    private static func face_tags(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getNewWatchFaceTagList":
            let supportModel = try input.integers("supportModel")
            let ver = input.string("ver")
            let currentPage = try input.int("currentPage")
            let perPage = try input.int("perPage")
            let memorySize = try input.int("memorySize")
            let platform = try input.pick(CRPPlatform.self, input.int("platform"))
            let model = try CRPScreenMarketVersionModel(apiVersion: input.int("model.apiVersion"), funcVersion: input.int("model.funcVersion"), api_ver_all: input.mapping("model.api_ver_all"))
            sdk.getNewWatchFaceTagList(supportModel: supportModel, ver: ver, currentPage: currentPage, perPage: perPage, memorySize: memorySize, platform: platform, model: model, { tagList, error in
                reply(.callback("handler", ["tagList": tagList], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §8 新版市场 · 按标签分页 · New catalog · Browse a tag
    private static func face_list(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getNewWatchFaceList":
            let tag_id = try input.int("tag_id")
            let ver = input.string("ver")
            let supportModel = try input.integers("supportModel")
            let currentPage = try input.int("currentPage")
            let perPage = try input.int("perPage")
            let memorySize = try input.int("memorySize")
            let platform = try input.pick(CRPPlatform.self, input.int("platform"))
            let model = try CRPScreenMarketVersionModel(apiVersion: input.int("model.apiVersion"), funcVersion: input.int("model.funcVersion"), api_ver_all: input.mapping("model.api_ver_all"))
            sdk.getNewWatchFaceList(tag_id: tag_id, ver: ver, supportModel: supportModel, currentPage: currentPage, perPage: perPage, memorySize: memorySize, platform: platform, model: model, { list, error in
                reply(.callback("handler", ["list": list], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §8 新版市场 · 查询详情 · New catalog · Face details
    private static func face_detail(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getNewWatchFaceInfo":
            let screenId = try input.int("screenId")
            let ver = input.string("ver")
            let supportModel = try input.integers("supportModel")
            let memorySize = try input.int("memorySize")
            let platform = try input.pick(CRPPlatform.self, input.int("platform"))
            let model = try CRPScreenMarketVersionModel(apiVersion: input.int("model.apiVersion"), funcVersion: input.int("model.funcVersion"), api_ver_all: input.mapping("model.api_ver_all"))
            sdk.getNewWatchFaceInfo(screenId: screenId, ver: ver, supportModel: supportModel, memorySize: memorySize, platform: platform, model: model, { watchFaceInfo, error in
                reply(.callback("handler", ["watchFaceInfo": watchFaceInfo as Any], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §8 旧版市场 · 查询表盘 · Legacy catalog · Query faces
    private static func legacy_market(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getWatchFaceInfo":
            let supportModel = try input.integers("supportModel")
            let currentPage = try input.int("currentPage")
            let perPage = try input.int("perPage")
            sdk.getWatchFaceInfo(supportModel, currentPage: currentPage, perPage: perPage, { watchFace, total, count, error in
                reply(.callback("handler", ["watchFace": watchFace, "total": total, "count": count], error))
            })
        case "getWatchFaceInfoByID":
            let id = try input.int("id")
            sdk.getWatchFaceInfoByID(id, { watchFace, total, count, error in
                reply(.callback("handler", ["watchFace": watchFace, "total": total, "count": count], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §8 市场表盘传输与验证 · Transfer and verify a catalog face
    private static func face_install(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "startChangeWatchFace":
            let infoValue = try input.legacyFace(id: input.int("Info"))
            let watchFaceID = try input.int("watchFaceID")
            sdk.startChangeWatchFace(infoValue, watchFaceID)
            reply(.sent)
        case "startChangeWatchFaceFromFile":
            let path = try input.file("path")
            let watchFaceID = try input.int("watchFaceID")
            sdk.startChangeWatchFaceFromFile(path: path, watchFaceID)
            reply(.sent)
        case "stopChangeWatchFace":
            sdk.stopChangeWatchFace()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §8 已安装表盘管理 · Installed catalog faces
    private static func installed_faces(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getMultityScreenMarketList":
            sdk.getMultityScreenMarketList(handler: { value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "deleteMultityScreenMarket":
            let ids = try input.integers("ids")
            sdk.deleteMultityScreenMarket(ids: ids)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §8 自定义背景 · Custom background
    private static func custom_face(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getScreenContent":
            sdk.getScreenContent({ content, imageSize, compressionType, error in
                reply(.callback("handler", ["content": content, "imageSize": imageSize, "compressionType": compressionType], error))
            })
        case "startChangeScreen":
            let image = try input.image("image")
            let imageSize = try ScreenImageSize(originalWidth: input.int("imageSize.originalWidth"), originalHeight: input.int("imageSize.originalHeight"), abbreviatedWidth: input.int("imageSize.abbreviatedWidth"), abbreviatedHeight: input.int("imageSize.abbreviatedHeight"))
            let isCricle = input.flag("isCricle")
            let compressionType = try input.int("compressionType")
            let thumbnailImage = try input.optionalImage("thumbnailImage")
            sdk.startChangeScreen(image, imageSize, isCricle, compressionType, thumbnailImage)
            reply(.sent)
        case "stopChangeScreen":
            sdk.stopChangeScreen()
            reply(.sent)
        case "setupScreenContent":
            let content = try ScreenContent(position: input.pick(ContentPosition.self, input.int("content.position")), upperContent: input.pick(Content.self, input.int("content.upperContent")), underContent: input.pick(Content.self, input.int("content.underContent")), contentColor: input.color("content.contentColor"), md5: input.string("content.md5"))
            sdk.setupScreenContent(content: content)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §8 杰里 707 相册表盘 · JieLi 707 album faces
    private static func jl707(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getJL707WatchFaceSizeInfo":
            sdk.getJL707WatchFaceSizeInfo({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getJL707WatchFaceMemorySize":
            sdk.getJL707WatchFaceMemorySize({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getJL707WatchFaceElementSetConfig":
            sdk.getJL707WatchFaceElementSetConfig({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "setJL707WatchFaceElementSetConfig":
            let model = try CRPJLWatchFaceElementModel(type: input.pick(CRPWatchFaceType.self, input.int("model.type")), isShowPointer: input.flag("model.isShowPointer"), watchFaceDisplayMode: input.int("model.watchFaceDisplayMode"), preViewImageId: input.int("model.preViewImageId"), textColor: input.color("model.textColor"), elementPositions: input.rows("model.elementPositions").map { row in try CRPJLWatchFaceElementPositionModel(type: row.int("type"), wedgetInfoType: row.pick(CRPJLWatchFaceWedgetInfoType.self, row.int("wedgetInfoType")), position: CGPoint(x: row.double("position.x"), y: row.double("position.y"))) })
            sdk.setJL707WatchFaceElementSetConfig(model: model)
            reply(.sent)
        case "getJL707WatchFaceImageInfo":
            sdk.getJL707WatchFaceImageInfo({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "startJL707WatchFacePhotoAlbum":
            let photoAlbumImages = try input.rows("photoAlbumImages").map { row in try CRPJLPhotoAlbumImageModel(image: row.image("image"), imageName: row.int("imageName")) }
            let preViewImage = try input.image("preViewImage")
            let style = try input.pick(CRPWatchFaceTimeStyle.self, input.int("style"))
            let pointer = try input.pointer()
            let watchFaceSize = try input.cached(CRPWatchFaceSizeModel.self, from: "getJL707WatchFaceSizeInfo")
            sdk.startJL707WatchFacePhotoAlbum(photoAlbumImages: photoAlbumImages, preViewImage: preViewImage, style: style, pointer: pointer, watchFaceSize: watchFaceSize)
            reply(.sent)
        case "clearJL707WatchFaceImage":
            sdk.clearJL707WatchFaceImage()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §8 杰里 707 表盘指针 · JieLi 707 watch hands
    private static func pointers(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getJL707WatchFaceAPIVerison":
            sdk.getJL707WatchFaceAPIVerison({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getWatchFacePointerList":
            let supportModel = try input.int("supportModel")
            let ver = input.string("ver")
            let currentPage = try input.int("currentPage")
            let perPage = try input.int("perPage")
            sdk.getWatchFacePointerList(supportModel: supportModel, ver: ver, currentPage: currentPage, perPage: perPage, { list, error in
                reply(.callback("handler", ["list": list], error))
            })
        case "getWatchFacePointerBy":
            let id = try input.int("id")
            sdk.getWatchFacePointerBy(id: id, { watchFacePointerInfo, error in
                reply(.callback("handler", ["watchFacePointerInfo": watchFacePointerInfo as Any], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §8 杰里 707 AI 表盘 · JieLi 707 AI faces
    private static func ai_face(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getJL707AIWatchFaceMemorySize":
            sdk.getJL707AIWatchFaceMemorySize({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getJL707AIWatchFaceElementConfig":
            sdk.getJL707AIWatchFaceElementConfig({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "setJL707AIWatchFaceElementConfig":
            let model = try CRPJLWatchFaceElementModel(type: input.pick(CRPWatchFaceType.self, input.int("model.type")), isShowPointer: input.flag("model.isShowPointer"), watchFaceDisplayMode: input.int("model.watchFaceDisplayMode"), preViewImageId: input.int("model.preViewImageId"), textColor: input.color("model.textColor"), elementPositions: input.rows("model.elementPositions").map { row in try CRPJLWatchFaceElementPositionModel(type: row.int("type"), wedgetInfoType: row.pick(CRPJLWatchFaceWedgetInfoType.self, row.int("wedgetInfoType")), position: CGPoint(x: row.double("position.x"), y: row.double("position.y"))) })
            sdk.setJL707AIWatchFaceElementConfig(model: model)
            reply(.sent)
        case "getJL707AIWatchFaceImageInfo":
            sdk.getJL707AIWatchFaceImageInfo({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "setJL707GPTPreImage":
            let image = try input.image("image")
            sdk.setJL707GPTPreImage(image: image)
            reply(.sent)
        case "startJL707AIWatchFace":
            let photoAlbumImages = try input.rows("photoAlbumImages").map { row in try CRPJLPhotoAlbumImageModel(image: row.image("image"), imageName: row.int("imageName")) }
            let preViewImage = try input.image("preViewImage")
            let style = try input.pick(CRPWatchFaceTimeStyle.self, input.int("style"))
            let pointer = try input.pointer()
            let watchFaceSize = try input.cached(CRPWatchFaceSizeModel.self, from: "getJL707WatchFaceSizeInfo")
            sdk.startJL707AIWatchFace(photoAlbumImages: photoAlbumImages, preViewImage: preViewImage, style: style, pointer: pointer, watchFaceSize: watchFaceSize)
            reply(.sent)
        case "clearJL707AIWatchFaceImage":
            sdk.clearJL707AIWatchFaceImage()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §8 通用 AI 表盘背景 · Standard AI backgrounds
    private static func gpt_face(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "setGPTPreImage":
            let image = try input.image("image")
            sdk.setGPTPreImage(image: image)
            reply(.sent)
        case "stopGPTPreImage":
            sdk.stopGPTPreImage()
            reply(.sent)
        case "getGPTScreenContent":
            sdk.getGPTScreenContent({ content, imageSize, compressionType, error in
                reply(.callback("handler", ["content": content, "imageSize": imageSize, "compressionType": compressionType], error))
            })
        case "setupGPTScreenContent":
            let content = try ScreenContent(position: input.pick(ContentPosition.self, input.int("content.position")), upperContent: input.pick(Content.self, input.int("content.upperContent")), underContent: input.pick(Content.self, input.int("content.underContent")), contentColor: input.color("content.contentColor"), md5: input.string("content.md5"))
            sdk.setupGPTScreenContent(content: content)
            reply(.sent)
        case "startGPTScreen":
            let image = try input.image("image")
            let imageSize = try ScreenImageSize(originalWidth: input.int("imageSize.originalWidth"), originalHeight: input.int("imageSize.originalHeight"), abbreviatedWidth: input.int("imageSize.abbreviatedWidth"), abbreviatedHeight: input.int("imageSize.abbreviatedHeight"))
            let isCricle = input.flag("isCricle")
            let compressionType = try input.int("compressionType")
            sdk.startGPTScreen(image, imageSize, isCricle, compressionType)
            reply(.sent)
        case "stopGPTScreen":
            sdk.stopGPTScreen()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §8 联系人与电子名片 · Contacts and business cards
    private static func contacts(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getContactProfile":
            sdk.getContactProfile({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getContactSupportVer":
            sdk.getContactSupportVer({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getContactCount":
            sdk.getContactCount({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setContact":
            let profile = try input.cached(contactProfileModel.self, from: "getContactProfile")
            let contacts = try input.rows("contacts").map { row in try CRPContact(contactID: row.int("contactID"), fullName: row.string("fullName"), image: row.image("image"), phoneNumber: row.string("phoneNumber")) }
            try input.require(contacts.count <= profile.contactMax && contacts.allSatisfy { $0.fullName.utf8.count <= profile.contactNameLimit }, "contactMax / contactNameLimit")
            sdk.setContact(profile: profile, contacts: contacts)
            reply(.sent)
        case "deleteContact":
            let contactID = try input.int("contactID")
            sdk.deleteContact(contactID: contactID)
            reply(.sent)
        case "cleanAllContact":
            sdk.cleanAllContact()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §8 电子名片 · Business cards
    private static func cards(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getECardProfile":
            sdk.getECardProfile(handler: { model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getECardInfo":
            let id = try input.int("id")
            sdk.getECardInfo(id: id, { model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "setECard":
            let profile = try input.cached(CRPEcardProfileModel.self, from: "getECardProfile")
            let eCard = try CRPECard(id: input.int("eCard.id"), title: input.string("eCard.title"), url: input.string("eCard.url"))
            try input.require(eCard.url.utf8.count <= profile.eCardURLLimit, "eCardURLLimit")
            sdk.setECard(profile: profile, eCard: eCard)
            reply(.sent)
        case "setECardSequenceArray":
            let ids = try input.integers("ids")
            sdk.setECardSequenceArray(ids: ids)
            reply(.sent)
        case "deleteECard":
            let id = try input.int("id")
            sdk.deleteECard(id: id)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §8 紧急联系人与 SOS · Emergency contacts and SOS
    private static func sos(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getEmergencyContact":
            sdk.getEmergencyContact({ contact, error in
                reply(.callback("handler", ["contact": contact], error))
            })
        case "setEmergencyContact":
            let contact = CRPEmergencyContact(name: input.string("contact.name"), phoneNumber: input.string("contact.phoneNumber"))
            sdk.setEmergencyContact(contact: contact)
            reply(.sent)
        case "getSOSSwitch":
            sdk.getSOSSwitch({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setSOSSwitch":
            let openValue = input.flag("open")
            sdk.setSOSSwitch(open: openValue)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §8 世界时钟 · World clock
    private static func world(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getWorldClockInfo":
            sdk.getWorldClockInfo({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getWorldClockDetail":
            let id = try input.int("id")
            sdk.getWorldClockDetail(id: id, { model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "setWorldClock":
            let worldClock = try CRPWorldClockModel(id: input.int("worldClock.id"), timeInterval: input.int("worldClock.timeInterval"), cityName: input.string("worldClock.cityName"), longitude: input.double("worldClock.longitude"), latitude: input.double("worldClock.latitude"))
            sdk.setWorldClock(worldClock: worldClock)
            reply(.sent)
        case "setWorldClockSequence":
            let ids = try input.integers("ids")
            sdk.setWorldClockSequence(ids: ids)
            reply(.sent)
        case "deleteWorldClock":
            let id = try input.int("id")
            sdk.deleteWorldClock(id: id)
            reply(.sent)
        case "setClearWorldClock":
            sdk.setClearWorldClock()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §8 相机与蓝牙音频 · Camera and Bluetooth audio
    private static func media(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "switchCameraView":
            sdk.switchCameraView()
            reply(.sent)
        case "exitCameraView":
            sdk.exitCameraView()
            reply(.sent)
        case "getTalkBluetoothName":
            sdk.getTalkBluetoothName({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getTalkBluetoothConnectState":
            sdk.getTalkBluetoothConnectState({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setA2DPControl":
            let state = try input.int("state")
            sdk.setA2DPControl(state: state)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §9 查询当前版本 · Read firmware version
    private static func firmware_version(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getSoftver":
            sdk.getSoftver({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "checkDFUState":
            sdk.checkDFUState({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §9 检查更新 · Check for updates
    private static func latest(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "checkLatest":
            let version = input.string("version")
            let mac = input.string("mac")
            sdk.checkLatest(version, mac, handler: { info, tpInfo, error in
                reply(.callback("handler", ["info": info as Any, "tpInfo": tpInfo as Any], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §9 杰里与 Nordic 固件升级 · JieLi and Nordic firmware updates
    private static func nordic_jieli(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "startUpgrede":
            let info = try input.cached(newVersionInfo.self, from: "checkLatest")
            sdk.startUpgrede(info: info)
            reply(.sent)
        case "startUpgradeFromFile":
            let path = try input.file("path")
            sdk.startUpgradeFromFile(path: path)
            reply(.sent)
        case "stopUpgrade":
            sdk.stopUpgrade()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §9 其他平台升级入口 · Other platform entry points
    private static func other_firmware(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getOTAMac":
            sdk.getOTAMac({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "startHTXOTA":
            let info = try input.cached(newVersionInfo.self, from: "checkLatest")
            let upgradeMac = input.string("upgradeMac")
            let isUser = input.flag("isUser")
            let isPatch = input.flag("isPatch")
            sdk.startHTXOTA(info: info, upgradeMac: upgradeMac, isUser: isUser, isPatch)
            reply(.sent)
        case "startOTAFromFile":
            let mac = input.string("mac")
            let zipFilePath = try input.file("zipFilePath")
            let isUser = input.flag("isUser")
            let isPatch = input.flag("isPatch")
            sdk.startOTAFromFile(mac: mac, zipFilePath: zipFilePath, isUser: isUser, isPatch)
            reply(.sent)
        case "HTXConnect":
            let discovery = try input.peripheral()
            let isFromLocal = input.flag("isFromLocal")
            let url = try input.source("url")
            let isUser = input.flag("isUser")
            sdk.HTXConnect(discovery: discovery, isFromLocal: isFromLocal, url: url, isUser: isUser)
            reply(.sent)
        case "reconnectHTX":
            let OTAMac = input.string("OTAMac")
            sdk.reconnectHTX(OTAMac: OTAMac)
            reply(.sent)
        case "stopHTXOTA":
            sdk.stopHTXOTA()
            reply(.sent)
        case "startRealTekUpgrade":
            let info = try input.cached(newVersionInfo.self, from: "checkLatest")
            let timeoutInterval = try input.double("timeoutInterval")
            sdk.startRealTekUpgrade(info: info, timeoutInterval: timeoutInterval)
            reply(.sent)
        case "startRealTekUpgradeFromFile":
            let path = try input.file("path")
            let timeoutInterval = try input.double("timeoutInterval")
            sdk.startRealTekUpgradeFromFile(path: path, timeoutInterval: timeoutInterval)
            reply(.sent)
        case "startTpUpgrade":
            let tpInfo = try input.cached(newVersionTpInfo.self, from: "checkLatest")
            sdk.startTpUpgrade(tpInfo: tpInfo)
            reply(.sent)
        case "startTpUpgradeFromFile":
            let path = try input.file("path")
            let offset = try input.int("offset")
            sdk.startTpUpgradeFromFile(path: path, offset)
            reply(.sent)
        case "startGoodixUpgradeFromFile":
            let zipPath = try input.file("zipPath")
            sdk.startGoodixUpgradeFromFile(zipPath: zipPath)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §10 GPS 轨迹与辅助数据 · GPS tracks and assistance
    private static func gps(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getGPSDataRecordList":
            sdk.getGPSDataRecordList()
            reply(.sent)
        case "getGPSRecordData":
            let time = try input.int("time")
            sdk.getGPSRecordData(time: time, { startTime, locals, error in
                reply(.callback("handler", ["startTime": startTime, "locals": locals], error))
            })
        case "syncGPSAuxiliary":
            let local = try input.location()
            sdk.syncGPSAuxiliary(local: local)
            reply(.sent)
        case "startSyncEPO":
            let path = try input.file("path")
            let typeValue = try input.int("type")
            sdk.startSyncEPO(path: path, type: typeValue)
            reply(.sent)
        case "startSyncEPOWithSDK":
            let typeValue = try input.int("type")
            sdk.startSyncEPOWithSDK(type: typeValue)
            reply(.sent)
        case "setAltitude":
            let altitude = try input.int("altitude")
            sdk.setAltitude(altitude: altitude)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §10 简易导航 · Navigation
    private static func navigation(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getSupportNavigation":
            sdk.getSupportNavigation({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "startNavigation":
            let openValue = input.flag("open")
            sdk.startNavigation(open: openValue)
            reply(.sent)
        case "setupCurrentNavigationInfo":
            let info = try CRPNavigationInfoModel(dirCode: input.string("info.dirCode"), dirRemainDist: input.int("info.dirRemainDist"), roadDesc: input.string("info.roadDesc"), remainDist: input.int("info.remainDist"), remainTime: input.int("info.remainTime"), progress: input.int("info.progress"), iconPath: input.file("info.iconPath"))
            try input.require(info.isValid(), "dirCode / roadDesc / iconPath")
            sdk.setupCurrentNavigationInfo(info)
            reply(.sent)
        case "finishNavigation":
            let finish = input.flag("finish")
            sdk.finishNavigation(finish)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §10 离线地图 · Offline maps
    private static func offline_maps(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getOfflineMapProfile":
            sdk.getOfflineMapProfile({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getOfflineMapLicenseID":
            sdk.getOfflineMapLicenseID({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "getOfflineMapDeviceID":
            sdk.getOfflineMapDeviceID({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "clearOfflineMapCredentials":
            sdk.clearOfflineMapCredentials()
            reply(.sent)
        case "startOfflineMapTransfer":
            let allPaths = try input.tiles()
            let location = try input.location()
            let radius = try input.int("radius")
            try input.checkMap(allPaths)
            let accepted = sdk.startOfflineMapTransfer(allPaths: allPaths, location: location, radius: radius, progressHandler: { progress, error in
                reply(.callback("progressHandler", ["progress": progress], error))
            }, completionHandler: { state, error in
                reply(.callback("completionHandler", ["state": state], error))
            })
            if !accepted { reply(.failure("getOfflineMapProfile · files / capacity")) }
        case "sendOfflineMapDataInfo":
            let location = try input.location()
            let radius = try input.int("radius")
            let fileCount = try input.int("fileCount")
            let fileTotalSize = try input.int("fileTotalSize")
            let zoomFileCount = try input.integers("zoomFileCount")
            try input.require(zoomFileCount.reduce(0, +) == fileCount, "zoomFileCount / fileCount")
            sdk.sendOfflineMapDataInfo(location: location, radius: radius, fileCount: fileCount, fileTotalSize: fileTotalSize, zoomFileCount: zoomFileCount)
            reply(.sent)
        case "sendOfflineMapData":
            let fileSize = try input.int("fileSize")
            sdk.sendOfflineMapData(fileSize: fileSize)
            reply(.sent)
        case "deleteOfflineMapOnDevice":
            sdk.deleteOfflineMapOnDevice()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §10 AI 能力查询 · AI capabilities
    private static func ai_support(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getAISupport":
            sdk.getAISupport({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "getAIAgentSupport":
            sdk.getAIAgentSupport({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        default: throw InputError(method)
        }
    }

    // MARK: §10 AI 对话与流式回答 · AI chat and streaming
    private static func chat(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getGPTSupportType":
            sdk.getGPTSupportType({ type, streamReply, error in
                reply(.callback("handler", ["type": type, "streamReply": streamReply], error))
            })
        case "setGPTState":
            let typeValue = try input.pick(CRPGPTType.self, input.int("type"))
            let state = try input.pick(CRPGPTReplyState.self, input.int("state"))
            sdk.setGPTState(type: typeValue, state: state)
            reply(.sent)
        case "setGPTQuestion":
            let typeValue = try input.pick(CRPGPTType.self, input.int("type"))
            let content = input.string("content")
            sdk.setGPTQuestion(type: typeValue, content: content)
            reply(.sent)
        case "setGPTAnswer":
            let content = input.string("content")
            sdk.setGPTAnswer(content: content)
            reply(.sent)
        case "setGPTStreamAnswer":
            let index = try input.int("index")
            let content = input.string("content")
            let isEnd = input.flag("isEnd")
            sdk.setGPTStreamAnswer(index: index, content: content, isEnd: isEnd)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §10 AI Agent 与健康报告 · AI agents and health reports
    private static func agent(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "sendAIAgentState":
            let state = try input.pick(CRPAIAgentState.self, input.int("state"))
            sdk.sendAIAgentState(state)
            reply(.sent)
        case "sendAIAgentQuestion":
            let agentType = try input.pick(CRPAIAgentFunctionType.self, input.int("agentType"))
            let content = input.string("content")
            sdk.sendAIAgentQuestion(agentType: agentType, content: content)
            reply(.sent)
        case "sendAIAgentAnswering":
            let agentType = try input.pick(CRPAIAgentFunctionType.self, input.int("agentType"))
            let index = try input.int("index")
            let content = input.string("content")
            sdk.sendAIAgentAnswering(agentType: agentType, index: index, content: content)
            reply(.sent)
        case "sendAIAgentAnswer":
            let agentType = try input.pick(CRPAIAgentFunctionType.self, input.int("agentType"))
            let content = input.string("content")
            sdk.sendAIAgentAnswer(agentType: agentType, content: content)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §10 健康建议与健康报告 · Health advice and reports
    private static func health_content(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "sendHealthAdvice":
            let typeValue = try input.pick(CRPHealthAdviceType.self, input.int("type"))
            let content = input.string("content")
            sdk.sendHealthAdvice(type: typeValue, content: content)
            reply(.sent)
        case "sendHealthAdviceState":
            let state = try input.pick(CRPHealthAdviceState.self, input.int("state"))
            sdk.sendHealthAdviceState(state)
            reply(.sent)
        case "sendHealthReport":
            let typeValue = try input.pick(CRPHealthAdviceType.self, input.int("type"))
            let content = input.string("content")
            sdk.sendHealthReport(type: typeValue, content: content)
            reply(.sent)
        case "sendHealthReportState":
            let state = try input.pick(CRPHealthAdviceState.self, input.int("state"))
            sdk.sendHealthReportState(state)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §10 腾讯新闻 · Tencent News
    private static func news(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "sendTCNewsLoginQRCode":
            let dataValue = try [UInt8](input.data("data"))
            sdk.sendTCNewsLoginQRCode(data: dataValue)
            reply(.sent)
        case "sendTCNewsLoginQRCode-data":
            let dataValue = try input.data("data")
            sdk.sendTCNewsLoginQRCode(data: dataValue)
            reply(.sent)
        case "sendTCNewsLoginStatus":
            let dataValue = try [UInt8](input.data("data"))
            sdk.sendTCNewsLoginStatus(data: dataValue)
            reply(.sent)
        case "sendTCNewsLoginStatus-data":
            let dataValue = try input.data("data")
            sdk.sendTCNewsLoginStatus(data: dataValue)
            reply(.sent)
        case "sendTCNewsDataFinish":
            let typeValue = try input.int("type")
            sdk.sendTCNewsDataFinish(type: typeValue)
            reply(.sent)
        case "sendTCNewsState":
            let state = try input.pick(CRPTCNewsErrorState.self, input.int("state"))
            sdk.sendTCNewsState(state)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §10 天气与股票 · Weather and stocks
    private static func weatherExamples(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "sendCityName":
            let cityName = input.string("cityName")
            sdk.sendCityName(cityName)
            reply(.sent)
        case "setWeather":
            let weatherValue = try weather(type: input.int("weather.type"), temp: input.int("weather.temp"), pm25: input.int("weather.pm25"), festival: input.string("weather.festival"), city: input.string("weather.city"))
            sdk.setWeather(weatherValue)
            reply(.sent)
        case "setForecastWeather":
            let weathers = try input.rows("weathers").map { row in try forecastWeather(type: row.int("type"), maxTemp: row.int("maxTemp"), minTemp: row.int("minTemp")) }
            sdk.setForecastWeather(weathers)
            reply(.sent)
        case "setNewVerWeather":
            let weatherValue = try CRPNewWeather(type: input.int("weather.type"), temp: input.int("weather.temp"), pm25: input.int("weather.pm25"), city: input.string("weather.city"), sunriseHour: input.int("weather.sunriseHour"), sunriseMin: input.int("weather.sunriseMin"), sunsetHour: input.int("weather.sunsetHour"), sunsetMin: input.int("weather.sunsetMin"))
            sdk.setNewVerWeather(weather: weatherValue)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §10 自选股与行情刷新 · Stocks and quote refresh
    private static func stocks(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getStockSupportInfo":
            sdk.getStockSupportInfo({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setStockData":
            let dataValue = try CRPStockSelectionModel(id: input.int("data.id"), regularMarketOpen: input.double("data.regularMarketOpen"), regularMarketDayHigh: input.double("data.regularMarketDayHigh"), regularMarketDayLow: input.double("data.regularMarketDayLow"), regularMarketVolume: input.int("data.regularMarketVolume"), peRatio: input.double("data.peRatio"), marketCap: input.int("data.marketCap"), fiftyTwoWeekHigh: input.double("data.fiftyTwoWeekHigh"), fiftyTwoWeekLow: input.double("data.fiftyTwoWeekLow"), averageDailyVolume3Month: input.int("data.averageDailyVolume3Month"), regularMarketPrice: input.double("data.regularMarketPrice"), currency: input.string("data.currency"), shortName: input.string("data.shortName"), symbol: input.string("data.symbol"), exchange: input.string("data.exchange"), regularMarketPreviousClose: input.double("data.regularMarketPreviousClose"), isOpen: input.flag("data.isOpen"))
            sdk.setStockData(data: dataValue)
            reply(.sent)
        case "setStockSequence":
            let ids = try input.integers("ids")
            sdk.setStockSequence(ids: ids)
            reply(.sent)
        case "deleteStock":
            let id = try input.int("id")
            sdk.deleteStock(id: id)
            reply(.sent)
        case "setNullStockData":
            sdk.setNullStockData()
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §10 祈祷时间与赞念提醒 · Prayer times and Tasbih reminders
    private static func prayer(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getTasbihReminder":
            sdk.getTasbihReminder({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "setTasbihReminder":
            let model = try CRPTasbihReminderModel(isTasbihReminder: input.flag("model.isTasbihReminder"), intervalTime: input.int("model.intervalTime"), weekday: input.integers("model.weekday"), startHour: input.int("model.startHour"), startMin: input.int("model.startMin"), endHour: input.int("model.endHour"), endMin: input.int("model.endMin"))
            sdk.setTasbihReminder(model: model)
            reply(.sent)
        case "setPrayerLocationInfo":
            let local = try input.location()
            sdk.setPrayerLocationInfo(local: local)
            reply(.sent)
        case "getDuasRemindeSwitch":
            sdk.getDuasRemindeSwitch({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "setDuasRemindeSwitch":
            let model = try CRPPrayerTimingReminderModel(isReminder: input.flag("model.isReminder"), prayerTimeState: input.integers("model.prayerTimeState"))
            sdk.setDuasRemindeSwitch(model: model)
            reply(.sent)
        case "getDuascalcMethods":
            sdk.getDuascalcMethods({ model, error in
                reply(.callback("handler", ["model": model], error))
            })
        case "setDuascalcMethods":
            let model = try CRPPrayerTimingCalculationModel(calcMethod: input.pick(CRPPrayerTimingsCalculationMethod.self, input.int("model.calcMethod")), asrMethod: input.pick(CRPJuristicMethod.self, input.int("model.asrMethod")), supportCalcMethods: input.integers("model.supportCalcMethods").map { try input.pick(CRPPrayerTimingsCalculationMethod.self, $0) })
            sdk.setDuascalcMethods(model: model)
            reply(.sent)
        case "getPrayerCalibrationTimes":
            sdk.getPrayerCalibrationTimes({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setPrayerCalibrationTime":
            let times = try input.integers("times")
            sdk.setPrayerCalibrationTime(times: times)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §10 尊名与祈祷词 · Names and Duas
    private static func prayer_items(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "getAllahName":
            sdk.getAllahName({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setAllahName":
            let ids = try input.integers("ids")
            sdk.setAllahName(ids: ids)
            reply(.sent)
        case "setCancelAllahName":
            let ids = try input.integers("ids")
            sdk.setCancelAllahName(ids: ids)
            reply(.sent)
        case "getDuas":
            sdk.getDuas({ value, error in
                reply(.callback("handler", ["value": value], error))
            })
        case "setDuas":
            let ids = try input.integers("ids")
            sdk.setDuas(ids: ids)
            reply(.sent)
        case "setCancelDuas":
            let ids = try input.integers("ids")
            sdk.setCancelDuas(ids: ids)
            reply(.sent)
        default: throw InputError(method)
        }
    }

    // MARK: §10 离线语音授权 · Offline voice authorization
    private static func voice_auth(_ method: String, _ sdk: CRPSmartBandSDK, _ input: ExampleInput, _ reply: @escaping Reply) throws {
        switch method {
        case "sendVoiceAuth":
            let dataValue = try input.data("data")
            sdk.sendVoiceAuth(data: dataValue)
            reply(.sent)
        default: throw InputError(method)
        }
    }
}
#endif
