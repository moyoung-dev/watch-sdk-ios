import UIKit
#if !targetEnvironment(simulator)
import CRPSmartBand
#endif

extension DeviceSession {
    func clearResults(keepFirmwareTransfer: Bool = false) {
        // Some watches drop the normal BLE link while switching into OTA mode.
        let active = keepFirmwareTransfer ? transfer : nil
        let firmware = active.flatMap { GuideModule.byID[$0]?.event == "receiveUpgrede" ? $0 : nil }
        let token = firmware.flatMap { tokens[$0] }
        let progress = readings["receiveUpgrede"]
        formID = UUID()
        cache.removeAll()
        callbacks.removeAll()
        tokens.removeAll()
        readings.removeAll()
        transfer = firmware
        if let firmware {
            tokens[firmware] = token
            readings["receiveUpgrede"] = progress
            readings[firmware] = progress
        }
    }

    // System peripheral lookups can be used after scanning, before GATT connection.
    func canLookUp(_ id: String) -> Bool {
        ["getConnectedBand", "retrievePeripherals", "HTXConnect", "reconnectHTX"].contains(id)
            && radio == .ready && phase == .idle
    }

    func canRun(_ id: String) -> Bool {
        if let transfer { return GuideModule.byID[transfer]?.stop == id && pending != id }
        return available || (canLookUp(id) && pending == nil)
    }

    func run(_ key: String, input: ExampleInput = ExampleInput(), expectedGoal: Int? = nil) {
        guard let action = GuideModule.byID[key], action.kind != .event, action.kind != .device,
              canRun(key) else { return }
        var args = input
        args.seed(action.fields)
        args.cache = cache
        #if !targetEnvironment(simulator)
        guard let sdk else { return }
        args.cache["scan"] = Dictionary(uniqueKeysWithValues: discoveries.map { ($0.key.uuidString, $0.value as Any) })
        #endif
        let token = UUID()
        tokens[key] = token
        readings[key] = nil
        callbacks[key] = nil
        cache[key] = nil
        pending = key
        do {
            try args.validate(action)
            log(.api, action.label)
            if let event = action.event { readings[event] = nil }
            if action.kind == .transfer { transfer = key }
            let reply: (ExampleResponse) -> Void = { [weak self] response in
                DispatchQueue.main.async {
                    guard let self, self.tokens[key] == token else { return }
                    self.handle(action, response, expectedGoal: expectedGoal)
                    if key == "setGoal", case .sent = response {
                        let goal = try? input.int("goal")
                        self.later(0.8) { s in
                            guard s.available, s.tokens[key] == token else { return }
                            s.run("getGoal", expectedGoal: goal)
                        }
                    }
                }
            }
            #if targetEnvironment(simulator)
            simulate(action, args, token, reply)
            #else
            try WatchExamples.run(action, sdk: sdk, input: args, reply: reply)
            #endif
            later(action.kind == .transfer ? 600 : 30) { s in
                guard s.tokens[key] == token, s.pending == key || s.transfer == key else { return }
                s.handle(action, .failure(tr("等待超时，请核实设备状态", "Timed out. Check the watch.")))
            }
        } catch {
            handle(action, .failure(error.localizedDescription))
        }
    }

    private func handle(_ action: GuideAction, _ result: ExampleResponse, expectedGoal: Int? = nil) {
        let id = action.id
        if pending == id { pending = nil }
        switch result {
        case .failure(let reason):
            tokens[id] = nil
            if transfer == id { transfer = nil }
            readings[id] = Reading(text: reason, failed: true)
            log(.error, action.label + (reason.hasPrefix(".") ? " " + reason : " · error"))
        case .sent:
            if action.kind == .stop, let current = transfer, GuideModule.byID[current]?.stop == id {
                tokens[current] = nil
                transfer = nil
            }
            readings[id] = Reading(text: tr("指令已发送，请核对手表或回调。", "Sent. Check the watch or callback."), failed: false)
            log(.result, action.label + " · sent")
        case .value(let values):
            cache[id] = values
            readings[id] = Reading(text: display(values), failed: false)
            log(.result, action.label)
        case .received(let name, let values):
            log(.callback, action.label + " · .none")
            if (action.callbacks?.count ?? 0) > 1 { log(.callback, action.label + " · " + name) }
            cache[id, default: [:]].merge(values) { _, new in new }
            var text = display(values)
            var failed = false
            if let n = values["value"] as? Int {
                if id == "getBattery" { text = "\(n)%" }
                if id == "getGoal" {
                    text = steps(n)
                    if let expectedGoal, expectedGoal != n {
                        failed = true
                        text += tr("（与写入值不符）", " (different from requested goal)")
                    }
                }
            }
            if id == "getSoftver", let version = values["value"] as? String { text = version }
            if let names = action.callbacks, names.count > 1 {
                callbacks[id, default: [:]][name] = text
                text = names.compactMap { key in callbacks[id]?[key].map { key + "\n" + $0 } }.joined(separator: "\n\n")
            }
            if name == "completionHandler" && transfer == id { transfer = nil }
            readings[id] = Reading(text: text, failed: failed)
        }
    }

    // Delegate events can arrive independently of a button tap, including during OTA.
    func deliver(_ id: String, _ values: Values) {
        if !Thread.isMainThread {
            DispatchQueue.main.async { [weak self] in self?.deliver(id, values) }
            return
        }
        var failed = false
        var finished = false
        #if !targetEnvironment(simulator)
        if let state = values["state"] as? CRPUpgradeState {
            finished = state == .completed || state == .failed
            failed = state == .failed
        }
        #else
        finished = values["state"] as? String == "completed"
        #endif
        if let errors = values["unsuccessfulFilePaths"] as? [String] { failed = !errors.isEmpty }
        var fields = values
        #if !targetEnvironment(simulator)
        if let state = values["state"] as? CRPUpgradeState {
            fields["state"] = state == .completed ? ".completed" : state == .failed ? ".failed" : ".uploading"
        }
        #endif
        let item = Reading(text: display(fields), failed: failed)
        readings[id] = item
        if let active = transfer, GuideModule.byID[active]?.event == id {
            readings[active] = item
            if finished { transfer = nil }
        }
        log(failed ? .error : .callback, id)
    }
}

// Bounded, local-only rendering. Binary payloads and images are summarized.
private func display(_ values: Values) -> String {
    if values.isEmpty { return tr("收到事件", "Event received") }
    return values.keys.sorted().map { "\($0) = " + describe(values[$0]!, depth: 0) }.joined(separator: "\n")
}

private func describe(_ value: Any, depth: Int) -> String {
    if let data = value as? Data { return "\(data.count) bytes" }
    if let image = value as? UIImage { return "\(image.size)" }
    if let date = value as? Date { return date.formatted() }
    if let s = value as? String { return String(s.prefix(1024)) }
    if let number = value as? NSNumber { return number.stringValue }
    let mirror = Mirror(reflecting: value)
    if mirror.displayStyle == .optional {
        return mirror.children.first.map { describe($0.value, depth: depth) } ?? "nil"
    }
    if mirror.displayStyle == .collection && mirror.children.isEmpty { return tr("无记录", "No records") }
    if mirror.displayStyle == .enum || mirror.children.isEmpty {
        return String(String(describing: value).prefix(512))
    }
    if depth >= 4 { return "\(type(of: value)) (\(mirror.children.count))" }
    let limit = depth < 2 ? 32 : 8
    let lines = mirror.children.prefix(limit).map { child in
        (child.label.map { $0 + " = " } ?? "") + describe(child.value, depth: depth + 1)
    }
    let suffix = mirror.children.count > limit ? " … (\(mirror.children.count))" : ""
    return String(lines.joined(separator: depth == 0 ? "\n" : ", ").prefix(4096)) + suffix
}

extension DeviceSession {
    func form(for action: GuideAction) -> ExampleInput {
        var args = ExampleInput()
        args.seed(action.fields)
        func fill(_ key: String, _ value: Any?) {
            guard args.values[key] != nil, let value else { return }
            args.values[key] = String(describing: value)
        }
        for key in ["ver", "version"] { fill(key, cache["getSoftver"]?["value"]) }
        let localHTX = action.id == "startOTAFromFile"
        fill("mac", cache[localHTX ? "getOTAMac" : "getMac"]?["value"])
        fill("upgradeMac", cache["getOTAMac"]?["value"])
        fill("OTAMac", cache["getOTAMac"]?["value"])
        let support = cache[action.id == "getWatchFaceInfo" ? "getWatchFaceSupportModel" : "getNewWatchFaceSupportModel"]
        #if targetEnvironment(simulator)
        fill("platform", cache["getDevicePlatformInfo"]?["platform"])
        fill("supportModel", (support?["supportModel"] as? [Int])?.map(String.init).joined(separator: ","))
        fill("memorySize", support?["udtMaxSize"])
        fill("peripheral", watches.first?.id.uuidString ?? UUID().uuidString)
        fill("identifier", watches.first?.id.uuidString ?? UUID().uuidString)
        #else
        if !localHTX && connected { fill("mac", sdk?.currentCRPDiscovery?.mac) }
        if let watch = sdk?.currentCRPDiscovery, connected {
            let id = watch.remotePeripheral.identifier
            discoveries[id] = watch
            fill("identifier", id.uuidString)
            fill("peripheral", id.uuidString)
        }
        let platform = (cache["getDevicePlatformInfo"]?["model"] as? CRPPlatformModel)?.platform.rawValue
        fill("platform", platform)
        if let model = support?["supportModel"] as? watchFaceSupportModel {
            fill("supportModel", model.supportModel.map(String.init).joined(separator: ","))
        }
        if let model = support?["supportModel"] as? CRPNewWatchFaceSupportModel {
            fill("supportModel", model.supportModel.map(String.init).joined(separator: ","))
            fill("memorySize", model.udtMaxSize)
        }
        let version = platform == 6 ? "getJLScreenMarketVersionInfo" : "getZKScreenMarketVersionInfo"
        if let model = cache[version]?["model"] as? CRPScreenMarketVersionModel {
            fill("model.apiVersion", model.apiVersion)
            fill("model.funcVersion", model.funcVersion)
            if let data = try? JSONEncoder().encode(model.api_ver_all) {
                fill("model.api_ver_all", String(data: data, encoding: .utf8))
            }
        }
        #endif
        fill("memorySize", cache["getUDTMaxSize"]?["value"])
        return args
    }
}
