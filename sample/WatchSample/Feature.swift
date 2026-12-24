import Foundation

func tr(_ zh: String, _ en: String) -> String {
    Bundle.main.preferredLocalizations.first?.hasPrefix("zh") == true ? zh : en
}

struct Chapter: Identifiable {
    let id: Int
    let title: String
    static let all = [
        Chapter(id: 2, title: tr("核心约定", "Core")),
        Chapter(id: 4, title: tr("扫描与连接", "Connection")),
        Chapter(id: 5, title: tr("设备设置", "Settings")),
        Chapter(id: 6, title: tr("健康与运动", "Health & fitness")),
        Chapter(id: 7, title: tr("提醒与消息", "Reminders")),
        Chapter(id: 8, title: tr("表盘与交互", "Faces & tools")),
        Chapter(id: 9, title: tr("固件升级", "Firmware")),
        Chapter(id: 10, title: tr("扩展能力", "Extensions"))
    ]
}

struct GuideModule: Decodable, Identifiable {
    let id, zh, en, introZH, introEN, icon: String
    let chapter: Int
    let actions: [GuideAction]

    var title: String { tr(zh, en) }
    var intro: String { tr(introZH, introEN) }
    var events: [GuideAction] { actions.filter { $0.kind == .event } }

    func matching(_ query: String) -> [GuideAction] {
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        if term.isEmpty || "\(zh) \(en)".localizedCaseInsensitiveContains(term) { return actions }
        let matches = actions.filter {
            "\($0.id) \($0.signature) \($0.zh) \($0.en)".localizedCaseInsensitiveContains(term)
        }
        return matches.sorted { $0.rank(term) < $1.rank(term) }
    }

    static let all: [GuideModule] = {
        guard let url = Bundle.main.url(forResource: "GuideCatalog", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let modules = try? JSONDecoder().decode([GuideModule].self, from: data) else {
            assertionFailure("GuideCatalog.json")
            return []
        }
        return modules
    }()
    static let byID = Dictionary(uniqueKeysWithValues: all.flatMap(\.actions).map { ($0.id, $0) })
}

enum ActionKind: String, Decodable {
    case device, read, write, transfer, stop, event
    var title: String {
        switch self {
        case .read: return tr("查询", "Read")
        case .write: return tr("执行", "Run")
        case .stop: return tr("停止", "Stop")
        case .transfer: return tr("传输", "Transfer")
        case .event: return tr("回调", "Event")
        case .device: return tr("设备", "Device")
        }
    }
    var icon: String {
        switch self {
        case .read: return "arrow.down.circle"
        case .write: return "play.circle"
        case .stop: return "stop.circle"
        case .transfer: return "arrow.up.doc"
        case .event: return "waveform"
        case .device: return "applewatch"
        }
    }
}

struct GuideAction: Decodable, Identifiable {
    let id, method, zh, en, signature: String
    let fields: [InputField]
    let kind: ActionKind
    let requires, callbacks: [String]?
    let readback, stop, event, demo: String?

    var title: String { tr(zh, en) }
    var label: String {
        if id.hasSuffix("-data") { return method + " · Data" }
        if signature.contains("[UInt8]") { return method + " · [UInt8]" }
        return method
    }
    var highImpact: Bool {
        kind == .transfer || ["reset","restart","shutDown","removeBond",
            "setCalibrationBlood","clearOfflineMapCredentials","setClearWorldClock"].contains(id)
            || id.hasPrefix("delete") || id.hasPrefix("clean") || id.hasPrefix("clear")
    }
    func rank(_ term: String) -> Int {
        if id.caseInsensitiveCompare(term) == .orderedSame { return 0 }
        return id.localizedCaseInsensitiveContains(term) ? 1 : 2
    }
}

struct InputField: Decodable, Identifiable {
    let key, kind, preset: String
    let choices: [String]?
    let children: [InputField]?
    var id: String { key }
    var name: String { key.components(separatedBy: ".").last ?? key }
    var initial: String {
        let now = Date()
        switch preset {
        case "@year": return String(Calendar.current.component(.year, from: now))
        case "@month": return String(Calendar.current.component(.month, from: now))
        case "@day": return String(Calendar.current.component(.day, from: now))
        case "@end": return String(Int(now.timeIntervalSince1970) + 3600)
        case "@now": return String(Int(now.timeIntervalSince1970))
        default: return preset
        }
    }
}

func steps(_ n: Int) -> String { "\(n) " + tr("步", "steps") }
