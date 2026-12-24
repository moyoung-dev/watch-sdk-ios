// DeviceSession also handles connection, pairing and live steps.
#if !targetEnvironment(simulator)
import UIKit
import CoreLocation
import CRPSmartBand

extension DeviceSession {
    func receiveSDKLog(_ message: String) {
        deliver("receiveSDKLog", ["bytes": message.utf8.count])
    }

    func receiveActionButtonResult(success: Bool) {
        deliver("receiveActionButtonResult", ["success": success])
    }

    func receiveHeartRate(_ heartRate: Int) {
        deliver("receiveHeartRate", ["heartRate": heartRate])
    }

    func receiveRealTimeHeartRate(_ heartRate: Int, _ rri: Int) {
        deliver("receiveRealTimeHeartRate", ["heartRate": heartRate, "rri": rri])
    }

    func receiveHeartRateAll(_ model: HeartModel) {
        deliver("receiveHeartRateAll", ["model": model])
    }

    func receiveSpO2(_ o2: Int) {
        deliver("receiveSpO2", ["o2": o2])
    }

    func receiveBloodPressure(_ heartRate: Int, _ sbp: Int, _ dbp: Int) {
        deliver("receiveBloodPressure", ["heartRate": heartRate, "sbp": sbp, "dbp": dbp])
    }

    func receiveRealTimeTemperature(_ temp: Double) {
        deliver("receiveRealTimeTemperature", ["temp": temp])
    }

    func receiveTemperature(_ state: Int) {
        deliver("receiveTemperature", ["state": state])
    }

    func receiveHRV(_ hrv: Int) {
        deliver("receiveHRV", ["hrv": hrv])
    }

    func receiveStress(_ stress: Int) {
        deliver("receiveStress", ["stress": stress])
    }

    func receviceHRVRealTime(_ model: CRPHRVDataModel) {
        deliver("receviceHRVRealTime", ["model": model])
    }

    func receiveECGDate(_ state: ecgState, _ data: [UInt32], completeTime: Int) {
        deliver("receiveECGDate", ["state": state, "data": data, "completeTime": completeTime])
    }

    func receiveSportList(_ list: [CRPSportRecord]) {
        deliver("receiveSportList", ["list": list])
    }

    func receiveSportState(_ state: SportType, _ err: Int) {
        deliver("receiveSportState", ["state": state, "err": err])
    }

    func receiveRealTimeSportData(data: CRPNewSportingModel) {
        deliver("receiveRealTimeSportData", ["data": data])
    }

    func receiveAthleticAbility(_ model: CRPAthleticAbilityModel) {
        deliver("receiveAthleticAbility", ["model": model])
    }

    func receiveTrainingAnalysis(_ model: CRPTrainingAnalysisModel) {
        deliver("receiveTrainingAnalysis", ["model": model])
    }

    func receivePhysicalRecovery(_ model: CRPPhysicalRecoveryModel) {
        deliver("receivePhysicalRecovery", ["model": model])
    }

    func receiveConsumption(_ model: CRPConsumptionModel) {
        deliver("receiveConsumption", ["model": model])
    }

    func receiveAISportReportPermissionRequest() {
        deliver("receiveAISportReportPermissionRequest", [:])
    }

    func receiveAISportReportRegeneration(_ request: CRPAISportReportRequest) {
        deliver("receiveAISportReportRegeneration", ["request": request])
    }

    func recevieFindPhone(_ state: Int) {
        deliver("recevieFindPhone", ["state": state])
    }

    func receiveMedicineInfo(_ max: Int, _ model: CRPMedicineReminderModel?) {
        deliver("receiveMedicineInfo", ["max": max, "model": model as Any])
    }

    func receiveAddDrinkWaterRecord(record: CRPNewDrinkWaterRecord) {
        deliver("receiveAddDrinkWaterRecord", ["record": record])
    }

    func receiveModifyDrinkWaterRecord(source: CRPDrinkWaterSource, record: CRPNewDrinkWaterRecord) {
        deliver("receiveModifyDrinkWaterRecord", ["source": source, "record": record])
    }

    func receiveDeleteDrinkWaterRecord(source: CRPDrinkWaterSource, recordID: Int) {
        deliver("receiveDeleteDrinkWaterRecord", ["source": source, "recordID": recordID])
    }

    func receiveRequestAppDrinkWaterRecord() {
        deliver("receiveRequestAppDrinkWaterRecord", [:])
    }

    func receiveUpgradeScreen(_ state: CRPUpgradeState, _ progress: Int) {
        deliver("receiveUpgradeScreen", ["state": state, "progress": progress])
    }

    func receiveMultipleWatchFaceDeleteResult(success: Bool) {
        deliver("receiveMultipleWatchFaceDeleteResult", ["success": success])
    }

    func receiveMultipleFilesState(successfulFilePaths: [String], unsuccessfulFilePaths: [String]) {
        deliver("receiveMultipleFilesState", ["successfulFilePaths": successfulFilePaths, "unsuccessfulFilePaths": unsuccessfulFilePaths])
    }

    func receiveRequestGPTPreviewImage(imageSize: CGSize) {
        deliver("receiveRequestGPTPreviewImage", ["imageSize": imageSize])
    }

    func receiveRequestGPTImage() {
        deliver("receiveRequestGPTImage", [:])
    }

    func receiveSOS() {
        deliver("receiveSOS", [:])
    }

    func recevieTakePhoto() {
        deliver("recevieTakePhoto", [:])
    }

    func receiveExitCameraView() {
        deliver("receiveExitCameraView", [:])
    }

    func receiveCalling() {
        deliver("receiveCalling", [:])
    }

    func receivePhoneNumber(number: String) {
        deliver("receivePhoneNumber", ["number": number])
    }

    func receiveUpgrede(_ state: CRPUpgradeState, _ progress: Int) {
        deliver("receiveUpgrede", ["state": state, "progress": progress])
    }

    func receiveGPSDataRecordList(time: [Int]) {
        deliver("receiveGPSDataRecordList", ["time": time])
    }

    func receiveGPSRealTime(location: CLLocationCoordinate2D) {
        deliver("receiveGPSRealTime", ["location": location])
    }

    func receiveGPSAuxiliaryRequest() {
        deliver("receiveGPSAuxiliaryRequest", [:])
    }

    func receiveEPORequest(type: Int) {
        deliver("receiveEPORequest", ["type": type])
    }

    func receiveEPOSync(_ state: CRPUpgradeState, _ progress: Int) {
        deliver("receiveEPOSync", ["state": state, "progress": progress])
    }

    func requestSyncAltitude() {
        deliver("requestSyncAltitude", [:])
    }

    func receiveNavigationSupport(_ support: Bool) {
        deliver("receiveNavigationSupport", ["support": support])
    }

    func receiveNavigationImageInfo(_ model: CRPNavigationImageInfoModel) {
        deliver("receiveNavigationImageInfo", ["model": model])
    }

    func receiveNavigationDidEnd() {
        deliver("receiveNavigationDidEnd", [:])
    }

    func receiveOfflineMapProfile(_ model: CRPOfflineMapProfile) {
        deliver("receiveOfflineMapProfile", ["model": model])
    }

    func receiveOfflineMapLicenseID(_ value: String) {
        deliver("receiveOfflineMapLicenseID", ["value": value])
    }

    func receiveOfflineMapDeviceID(_ value: String) {
        deliver("receiveOfflineMapDeviceID", ["value": value])
    }

    func receiveOfflineMapTransmissionRequest(_ request: CRPOfflineMapTransmissionRequest) {
        deliver("receiveOfflineMapTransmissionRequest", ["request": request])
    }

    func receiveOfflineMapSync(_ state: CRPUpgradeState, _ progress: Int) {
        deliver("receiveOfflineMapSync", ["state": state, "progress": progress])
    }

    func receiveOfflineMapDeleteResult(_ success: Bool) {
        deliver("receiveOfflineMapDeleteResult", ["success": success])
    }

    func receiveAISupport(_ model: CRPAISupportModel) {
        deliver("receiveAISupport", ["model": model])
    }

    func receiveAIAgentSupport(_ model: CRPAIAgentSupportModel) {
        deliver("receiveAIAgentSupport", ["model": model])
    }

    func receiveGPTState(type: CRPGPTType, state: CRPGPTRequestState, result: NSData) {
        deliver("receiveGPTState", ["type": type, "state": state, "result": result])
    }

    func receiveRequestGPTAnswer() {
        deliver("receiveRequestGPTAnswer", [:])
    }

    func receiveAIAgentWake(_ type: CRPAIAgentFunctionType) {
        deliver("receiveAIAgentWake", ["type": type])
    }

    func receiveAIAgentAudioData(_ data: Data) {
        deliver("receiveAIAgentAudioData", ["data": data])
    }

    func receiveAIAgentAudioFinished(_ opusType: Int) {
        deliver("receiveAIAgentAudioFinished", ["opusType": opusType])
    }

    func receiveAIAgentAnswerRequest() {
        deliver("receiveAIAgentAnswerRequest", [:])
    }

    func receiveAIAgentCancel() {
        deliver("receiveAIAgentCancel", [:])
    }

    func receiveHealthAdviceRequest() {
        deliver("receiveHealthAdviceRequest", [:])
    }

    func receiveHealthAdviceCancel() {
        deliver("receiveHealthAdviceCancel", [:])
    }

    func receiveHealthReportRequest() {
        deliver("receiveHealthReportRequest", [:])
    }

    func receiveHealthReportCancel() {
        deliver("receiveHealthReportCancel", [:])
    }

    func receiveTCNewsQRCodeRequest(_ model: CRPTCNewsQRCodeRequestInfoModel) {
        deliver("receiveTCNewsQRCodeRequest", ["model": model])
    }

    func receiveTCNewsDataRequest(_ model: CRPTCNewsDataRequestInfoModel) {
        deliver("receiveTCNewsDataRequest", ["model": model])
    }

    func recevieWeather() {
        deliver("recevieWeather", [:])
    }

    func receiveStockRequestUpdateInfo() {
        deliver("receiveStockRequestUpdateInfo", [:])
    }

    func receivePrayerAuxiliaryRequest() {
        deliver("receivePrayerAuxiliaryRequest", [:])
    }

    func receiveDeleteAllahName(id: Int) {
        deliver("receiveDeleteAllahName", ["id": id])
    }

    func receiveDeleteDuas(id: Int) {
        deliver("receiveDeleteDuas", ["id": id])
    }

    func receiveVoiceAuth(state: CRPVoiceAuthState) {
        deliver("receiveVoiceAuth", ["state": state])
    }

    func receiveVoiceAuthData(_ data: Data) {
        deliver("receiveVoiceAuthData", ["data": data])
    }
}
#endif
