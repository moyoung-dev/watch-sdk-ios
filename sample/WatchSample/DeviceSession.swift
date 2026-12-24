import Foundation
import Combine
#if !targetEnvironment(simulator)
import CoreBluetooth
import CRPSmartBand
#endif

struct NearbyWatch: Identifiable {
    let id: UUID
    let name: String
    let rssi: Int
    let mac: String

    // A missing RSSI (127) belongs below measured signals.
    var signal: Int? { rssi == 127 ? nil : rssi }
}

struct LogEntry: Identifiable {
    enum Kind: String, CaseIterable {
        case api = "API", callback = "CALLBACK", state = "STATE", result = "RESULT", error = "ERROR"
    }
    let id = UUID()
    let date = Date()
    let kind: Kind
    let text: String
    var time: String { date.formatted(.dateTime.hour(.twoDigits(amPM: .omitted)).minute().second()) }
    var line: String { "\(time)  \(kind.rawValue)  \(text)" }
}

struct Reading {
    let text: String
    let failed: Bool
    let date = Date()
}

enum Phase {
    case idle, starting, scanning, connecting, ready, syncing, disconnecting, removing
}

enum Radio {
    case initial, ready, off, denied, unavailable
}

// The app has one session across tabs. CoreBluetooth uses the main queue in this SDK.
// Never forward raw device identifiers, health data or SDK debug strings to the log.
final class DeviceSession: NSObject, ObservableObject {
    @Published private(set) var radio: Radio = .initial
    @Published private(set) var phase: Phase = .idle
    @Published private(set) var watches: [NearbyWatch] = []
    @Published private(set) var watchName: String?
    @Published private(set) var canReconnect = UserDefaults.standard.bool(forKey: "sample.hasWatch")
    @Published private(set) var notice: String?
    @Published var readings: [String: Reading] = [:]
    @Published var pending: String?
    @Published private(set) var entries: [LogEntry] = []
    @Published var pairing = false

    private var scanID: UUID?
    var tokens: [String: UUID] = [:]
    var cache: [String: Values] = [:]
    var callbacks: [String: [String: String]] = [:]
    @Published var transfer: String?
    @Published var formID = UUID()
    @Published var debugLog = false {
        didSet {
            #if !targetEnvironment(simulator)
            sdk?.showLog = debugLog
            #endif
        }
    }
    private var linkID: UUID?
    private var scanAfterPowerOn = false
    private var automaticBattery = false
    #if targetEnvironment(simulator)
    var fixtures: [String: Values] = [:]
    private var simulatedWatch: NearbyWatch?
    #else
    var sdk: CRPSmartBandSDK?
    var discoveries: [UUID: CRPDiscovery] = [:]
    #endif

    var connected: Bool { phase == .ready || phase == .syncing }
    var available: Bool { phase == .ready && pending == nil && !pairing && transfer == nil }

    func log(_ kind: LogEntry.Kind, _ text: String) {
        entries.insert(LogEntry(kind: kind, text: text), at: 0)
        if entries.count > 250 { entries.removeLast() }
    }

    func clearLog() { entries.removeAll() }

    private func remember(_ value: Bool) {
        canReconnect = value
        UserDefaults.standard.set(value, forKey: "sample.hasWatch")
    }

    // Defer the Bluetooth permission prompt until the first user action.
    func startScan() {
        guard phase == .idle && transfer == nil else { return }
        notice = nil
        watches = []
        #if targetEnvironment(simulator)
        if radio != .ready { demoEvent("didBluetoothState") }
        radio = .ready
        #else
        if sdk == nil {
            scanAfterPowerOn = true
            phase = .starting
            sdk = CRPSmartBandSDK.sharedInstance
            sdk?.showLog = debugLog
            sdk?.delegate = self
            return
        }
        guard radio == .ready else { return }
        discoveries.removeAll()
        #endif
        phase = .scanning
        let id = UUID()
        scanID = id
        log(.api, "scan(10)")
        #if targetEnvironment(simulator)
        // The last advertisement updates an existing watch and changes its rank.
        let s3 = UUID()
        let nearby = [
            NearbyWatch(id: UUID(), name: "Watch Pro", rssi: -65, mac: "02:00:00:00:01:B7"),
            NearbyWatch(id: s3, name: "Da Fit S3", rssi: -82, mac: "02:00:00:00:02:A2"),
            NearbyWatch(id: UUID(), name: "Da Fit Mini", rssi: -78, mac: "02:00:00:00:03:F1"),
            NearbyWatch(id: s3, name: "Da Fit S3", rssi: -43, mac: "02:00:00:00:02:A2")
        ]
        for (index, item) in nearby.enumerated() {
            later(0.4 + Double(index) * 0.3) { s in
                guard s.scanID == id else { return }
                s.updateWatches([item])
            }
        }
        later(10) { s in if s.scanID == id { s.finishScan() } }
        #else
        sdk?.scan(10, progressHandler: { [weak self] list in
            guard let self, self.scanID == id else { return }
            self.merge(list)
        }, completionHandler: { [weak self] list, error in
            guard let self, self.scanID == id else { return }
            self.merge(list ?? [])
            // Version 3.20.0 can also return .interrupted when the scan timer expires.
            if error != .none && error != .interrupted {
                self.notice = tr("扫描失败 ", "Scan failed ") + error.label
                self.log(.error, "scan \(error.label)")
            }
            self.finishScan()
        })
        #endif
    }

    private func updateWatches(_ updates: [NearbyWatch]) {
        guard !updates.isEmpty else { return }
        var byID = Dictionary(uniqueKeysWithValues: watches.map { ($0.id, $0) })
        for watch in updates { byID[watch.id] = watch }
        watches = byID.values.sorted { lhs, rhs in
            if lhs.signal != rhs.signal { return (lhs.signal ?? Int.min) > (rhs.signal ?? Int.min) }
            if lhs.mac != rhs.mac { return lhs.mac < rhs.mac }
            return lhs.id.uuidString < rhs.id.uuidString
        }
    }

    private func finishScan() {
        scanID = nil
        phase = .idle
        log(.callback, "scanCompletionHandler · \(watches.count)")
        if watches.isEmpty && notice == nil {
            notice = tr("未发现手表。请靠近设备，确认未连接其他手机。", "No watches found. Move closer and check for another phone connection.")
        }
    }

    func stopScan() {
        guard phase == .scanning else { return }
        scanID = nil
        phase = .idle
        log(.api, "interruptScan()")
        #if !targetEnvironment(simulator)
        sdk?.interruptScan()
        #endif
    }

    func connect(_ watch: NearbyWatch) {
        guard radio == .ready, transfer == nil, phase == .idle || phase == .scanning else { return }
        stopScan()
        #if !targetEnvironment(simulator)
        guard let device = discoveries[watch.id], device.localName?.isEmpty == false,
              device.mac?.isEmpty == false else {
            notice = tr("设备信息不完整，请重新扫描。", "Incomplete device information. Rescan.")
            return
        }
        #else
        simulatedWatch = watch
        #endif
        watchName = watch.name
        startLink("connet")
        #if !targetEnvironment(simulator)
        sdk?.connet(device)
        #endif
    }

    func reconnect() {
        guard phase == .idle, canReconnect, transfer == nil else { return }
        #if !targetEnvironment(simulator)
        if sdk == nil {
            // The SDK automatically tries the saved binding on the first .poweredOn.
            startLink("auto reconnect")
            sdk = CRPSmartBandSDK.sharedInstance
            sdk?.showLog = debugLog
            sdk?.delegate = self
            return
        }
        guard radio == .ready else { return }
        startLink("reConnet")
        sdk?.reConnet()
        #else
        radio = .ready
        watchName = simulatedWatch?.name ?? "Da Fit S3"
        startLink("reConnet")
        #endif
    }

    private func startLink(_ method: String) {
        notice = nil
        phase = .connecting
        clearResults(keepFirmwareTransfer: true)
        automaticBattery = true
        log(.api, method)
        let id = UUID()
        linkID = id
        later(18) { s in
            guard s.linkID == id, !s.connected else { return }
            s.disconnect()
            s.notice = tr("连接超时，请检查手表后重试。", "Connection timed out. Check the watch and retry.")
        }
        #if targetEnvironment(simulator)
        later(0.6) { s in
            guard s.linkID == id else { return }
            s.deliver("receiveConnectConfirm", ["state": "wairPair"])
            s.pairing = true
        }
        #endif
    }

    func replyToPairing(_ allow: Bool) {
        pairing = false
        log(.api, "setPairReply(allow: \(allow))")
        #if targetEnvironment(simulator)
        if allow {
            demoEvent("receiveConnectConfirm")
            demoEvent("didState")
            becameReady()
        }
        #else
        sdk?.setPairReply(allow: allow)
        if allow && automaticBattery && available {
            automaticBattery = false
            run("getBattery")
        }
        #endif
        if !allow { disconnect() }
    }

    private func becameReady() {
        guard phase != .disconnecting && phase != .removing else { return }
        if phase == .scanning { stopScan() }
        if phase != .ready && phase != .syncing { automaticBattery = true }
        linkID = nil
        notice = nil
        phase = .ready
        remember(true)
        watches = []
        log(.state, "didState(.connected)")
        if automaticBattery && !pairing {
            automaticBattery = false
            run("getBattery")
        }
    }

    func disconnect(remove: Bool = false) {
        guard connected || phase == .connecting else { return }
        phase = remove ? .removing : .disconnecting
        pairing = false
        cancelRequest()
        let id = UUID()
        linkID = id
        log(.api, remove ? "remove" : "disConnet()")
        #if targetEnvironment(simulator)
        later(0.35) { s in
            guard s.linkID == id else { return }
            if remove { s.simulatedWatch = nil }
            s.ended(removed: remove)
        }
        #else
        if remove {
            sdk?.remove { [weak self] state, error in
                guard let self, self.linkID == id else { return }
                self.log(.callback, "remove \(error.label)")
                self.ended(removed: state == .unbind && error == .none)
            }
        } else {
            sdk?.disConnet()
        }
        later(6) { s in
            guard s.linkID == id else { return }
            s.ended(removed: false, confirmed: false)
            s.notice = tr("未收到断开确认，请检查手表。", "No disconnect confirmation. Check the watch.")
            s.log(.error, "disconnect .timeout")
        }
        #endif
    }

    private func ended(removed: Bool, confirmed: Bool = true) {
        let failed = phase == .connecting
        linkID = nil
        phase = .idle
        watchName = nil
        pairing = false
        automaticBattery = false
        cancelRequest()
        clearResults(keepFirmwareTransfer: !removed && radio == .ready)
        if removed { remember(false) }
        if failed { notice = tr("连接未完成，请检查手表后重试。", "Could not connect. Check the watch and retry.") }
        if confirmed { log(.state, removed ? "didState(.unbind)" : "didState(.disconnected)") }
    }

    private func cancelRequest() {
        if let pending { log(.error, "\(pending) .interrupted") }
        if let pending { tokens[pending] = nil }
        pending = nil
    }

    func later(_ delay: TimeInterval, _ action: @escaping (DeviceSession) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
            if let self { action(self) }
        }
    }

}

#if !targetEnvironment(simulator)
extension DeviceSession: CRPManagerDelegate {
    private func merge(_ list: [CRPDiscovery]) {
        let rows = list.compactMap { device -> NearbyWatch? in
            guard let name = device.localName, !name.isEmpty,
                  let mac = device.mac, !mac.isEmpty else { return nil }
            let id = device.remotePeripheral.identifier
            discoveries[id] = device
            return NearbyWatch(id: id, name: name, rssi: device.RSSI, mac: mac)
        }
        updateWatches(rows)
    }

    func didBluetoothState(_ state: CRPBluetoothState) {
        deliver("didBluetoothState", ["state": state])
        switch state {
        case .poweredOn:
            radio = .ready
            log(.state, "didBluetoothState(.poweredOn)")
            if scanAfterPowerOn {
                scanAfterPowerOn = false
                phase = .idle
                startScan()
            }
            return
        case .poweredOff: radio = .off
        case .unauthorized: radio = .denied
        case .unsupported: radio = .unavailable
        default: radio = .initial
        }
        log(.state, "didBluetoothState(\(radio))")
        if phase == .scanning { stopScan() }
        if phase != .idle { ended(removed: false, confirmed: false) }
        watches = []
        discoveries.removeAll()
        scanAfterPowerOn = false
    }

    func didState(_ state: CRPState) {
        defer { deliver("didState", ["state": state]) }
        switch state {
        case .connecting:
            if phase == .disconnecting || phase == .removing { return }
            if phase != .connecting {
                stopScan()
                startLink("auto reconnect")
            }
            log(.state, "didState(.connecting)")
        case .connected:
            watchName = sdk?.currentCRPDiscovery?.localName ?? watchName
            becameReady()
        case .syncing:
            // Discovering GATT services also produces .syncing before .connected.
            if phase == .ready { phase = .syncing }
            log(.state, "didState(.syncing)")
        case .syncSuccess:
            if phase == .syncing { phase = .ready }
            log(.state, "didState(.syncSuccess)")
        case .syncError:
            log(.error, "didState(.syncError)")
            disconnect()
        case .disconnected, .unbind:
            ended(removed: state == .unbind && phase == .removing)
        case .disconnecting:
            log(.state, "didState(.disconnecting)")
        @unknown default: break
        }
    }

    func receiveConnectConfirm(_ state: CRPPairState) {
        deliver("receiveConnectConfirm", ["state": state])
        switch state {
        case .wairPair:
            guard connected || phase == .connecting else { return }
            pairing = true
            log(.callback, "receiveConnectConfirm(.wairPair)")
        case .success:
            pairing = false
            log(.callback, "receiveConnectConfirm(.success)")
            if available && readings["getBattery"]?.failed != false {
                automaticBattery = false
                run("getBattery")
            }
        case .fail:
            log(.error, "receiveConnectConfirm(.fail)")
            disconnect()
            notice = tr("配对失败，请再次连接。", "Pairing failed. Try connecting again.")
        @unknown default: break
        }
    }

    func receiveSteps(_ model: StepModel) {
        guard connected else { return }
        deliver("receiveSteps", ["model": model])
        readings["getSteps"] = Reading(text: steps(model.steps), failed: false)
    }

}
#endif
