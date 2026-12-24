import UIKit
import CoreLocation
#if !targetEnvironment(simulator)
import CRPSmartBand
#endif

struct InputError: LocalizedError {
    let field: String
    init(_ field: String) { self.field = field }
    var errorDescription: String? { tr("请检查 ", "Check ") + field }
}

// Values are local to one form. The cache contains only results from this watch.
struct ExampleInput {
    var values: [String: String] = [:]
    var files: [String: [URL]] = [:]
    var cache: [String: [String: Any]] = [:]
    private var prefix = ""
    init() {}

    mutating func seed(_ fields: [InputField], prefix: String = "") {
        for field in fields {
            let key = prefix + field.key
            if values[key] == nil { values[key] = field.initial }
            if let children = field.children {
                seed(children, prefix: key + ".0.")
            }
        }
    }

    func require(_ condition: Bool, _ key: String) throws {
        if !condition { throw InputError(prefix + key) }
    }

    func string(_ key: String) -> String { values[prefix + key] ?? "" }
    func int(_ key: String) throws -> Int {
        guard let n = Int(string(key).trimmingCharacters(in: .whitespacesAndNewlines)) else {
            throw InputError(prefix + key)
        }
        return n
    }
    func double(_ key: String) throws -> Double {
        guard let n = Double(string(key)), n.isFinite else { throw InputError(prefix + key) }
        return n
    }
    func date(_ key: String) throws -> Date { Date(timeIntervalSince1970: try double(key)) }
    func flag(_ key: String) -> Bool { string(key) == "1" }
    func integers(_ key: String) throws -> [Int] {
        try string(key).split(whereSeparator: { ",， \n".contains($0) }).map {
            guard let value = Int($0) else { throw InputError(prefix + key) }
            return value
        }
    }
    func bytes(_ key: String) throws -> [UInt8] {
        let hex = string(key).filter { !": ,-".contains($0) }
        try require(hex.count == 12 && hex.utf8.count == 12, "6 bytes · 01:02:03:04:05:06")
        return try stride(from: 0, to: 12, by: 2).map { offset in
            guard let byte = UInt8(hex.dropFirst(offset).prefix(2), radix: 16) else { throw InputError(key) }
            return byte
        }
    }
    func uuid(_ key: String) throws -> UUID {
        guard let id = UUID(uuidString: string(key)) else { throw InputError(key) }
        return id
    }
    func mapping(_ key: String) throws -> [String: Int] {
        guard let map = try? JSONDecoder().decode([String: Int].self, from: Data(string(key).utf8)) else {
            throw InputError(key + " · JSON")
        }
        return map
    }
    func color(_ key: String) throws -> UIColor {
        let text = string(key).replacingOccurrences(of: "#", with: "")
        guard text.count == 6, let value = UInt32(text, radix: 16) else { throw InputError(key + " · #RRGGBB") }
        return UIColor(red: CGFloat(value >> 16) / 255, green: CGFloat((value >> 8) & 255) / 255,
                       blue: CGFloat(value & 255) / 255, alpha: 1)
    }
    func pick<T: RawRepresentable>(_ type: T.Type, _ index: Int) throws -> T where T.RawValue: FixedWidthInteger {
        guard let raw = T.RawValue(exactly: index), let value = T(rawValue: raw) else { throw InputError(String(describing: type)) }
        return value
    }
    func rows(_ key: String) throws -> [ExampleInput] {
        let n = try int(key)
        try require((1...255).contains(n), key)
        return (0..<n).map { index in
            var row = self
            row.prefix = prefix + key + ".\(index)."
            return row
        }
    }
    func location() throws -> CLLocationCoordinate2D {
        let point = try CLLocationCoordinate2D(latitude: double("latitude"), longitude: double("longitude"))
        try require(CLLocationCoordinate2DIsValid(point), "latitude / longitude")
        return point
    }
    func file(_ key: String) throws -> String {
        guard let url = files[prefix + key]?.first, FileManager.default.isReadableFile(atPath: url.path)
        else { throw InputError(prefix + key) }
        return url.path
    }
    func source(_ key: String) throws -> String {
        if flag("isFromLocal") { return try file(key) }
        guard let url = URL(string: string(key)), url.scheme == "https", url.host != nil else {
            throw InputError("HTTPS URL")
        }
        return url.absoluteString
    }
    func image(_ key: String) throws -> UIImage {
        guard let image = UIImage(contentsOfFile: try file(key)), image.cgImage != nil else {
            throw InputError(prefix + key)
        }
        return image
    }
    func optionalImage(_ key: String) throws -> UIImage? {
        files[prefix + key] == nil ? nil : try image(key)
    }
    func data(_ key: String) throws -> Data {
        let data = try Data(contentsOf: URL(fileURLWithPath: file(key)), options: .mappedIfSafe)
        try require(!data.isEmpty, key)
        return data
    }
    func tiles() throws -> [Int: [String]] {
        var map = [Int: [String]]()
        for row in try rows("tiles") {
            let zoom = try row.int("zoom")
            let paths = row.files[row.prefix + "files"]?.map(\.path) ?? []
            try require(!paths.isEmpty, "zoom \(zoom)")
            map[zoom, default: []].append(contentsOf: paths)
        }
        return map
    }

    func validate(_ action: GuideAction) throws {
        for key in action.requires ?? [] where cache[key] == nil {
            if key == "getWatchFaceInfo", cache["getWatchFaceInfoByID"] != nil { continue }
            throw InputError(tr("前置查询 ", "prerequisite ") + key)
        }
        try validateFields(action.fields, method: action.method)
        switch action.id {
        case "setGoal": try require((1...99999).contains(try int("goal")), "1…99999")
        case "setPrayerCalibrationTime":
            let numbers = try integers("times")
            try require(numbers.count == 7 && numbers.allSatisfy { Int8(exactly: $0) != nil }, "7 × Int8")
        case "setForecastWeather": try require(try int("weathers") <= 7, "≤ 7")
        case "setNotificationState":
            try require(try integers("states").allSatisfy { $0 == 0 || $0 == 1 }, "0 / 1")
        case "startJL707WatchFacePhotoAlbum", "startJL707AIWatchFace":
            if try int("style") == 1 { try require(!string("pointer").isEmpty, "getWatchFacePointerBy") }
        case "setCalendar": try require(try date("calendar.startTime") < date("calendar.endTime"), "startTime < endTime")
        default: break
        }
    }

    private func validateFields(_ fields: [InputField], method: String) throws {
        for f in fields {
            let k = f.key
            switch f.kind {
            case "rows": for row in try rows(k) { try row.validateFields(f.children ?? [], method: method) }
            case "text": try require(!string(k).trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, k)
            case "int", "choice":
                let value = try int(k)
                let bounds = range(f, method)
                try require(bounds.contains(value), "\(k) · \(bounds.lowerBound)…\(bounds.upperBound)")
            case "multi", "numbers":
                let ns = try integers(k)
                try require(ns.count <= 255 && ns.allSatisfy { (-128...4294967295).contains($0) }, k)
                if f.name == "weekday" { try require(ns.allSatisfy { (1...7).contains($0) }, k) }
                else if f.name == "times" || f.kind == "multi" { break }
                else if f.name == "zoomFileCount" || f.name == "supportModel" || method == "deleteMultityScreenMarket" {
                    try require(!ns.isEmpty && ns.allSatisfy { $0 >= 0 }, k)
                } else {
                    try require(!ns.isEmpty && ns.allSatisfy { (0...255).contains($0) }, k)
                }
            case "decimal":
                let n = try double(k)
                let max = f.name == "latitude" ? 90.0 : f.name == "longitude" ? 180.0 : 1.0e12
                try require(abs(n) <= max, k)
                if k == "timeoutInterval" { try require(n > 0, k) }
            case "mapping": _ = try mapping(k)
            case "color": _ = try color(k)
            case "file", "files", "binary": _ = try file(k)
            case "fileOrURL": _ = try source(k)
            case "image": _ = try image(k)
            case "image?": _ = try optionalImage(k)
            case "bytes": _ = try bytes(k)
            case "uuid", "peripheral": _ = try uuid(k)
            default: break
            }
        }
    }

    private func range(_ f: InputField, _ method: String) -> ClosedRange<Int> {
        let n = f.name
        if f.kind == "choice" { return -1...65535 }
        if n.lowercased().hasSuffix("hour") { return 0...23 }
        if n.lowercased().hasSuffix("minute") || n.hasSuffix("Min") { return 0...59 }
        switch n {
        case "year": return 2015...2030
        case "month", "lastTimeMonth": return 1...12
        case "lastTimeDay": return 1...31
        case "day": return f.key.contains(".") ? 1...31 : 0...255
        case "dayIndex": return 0...6
        case "temp", "minTemp", "maxTemp": return -128...127
        case "altitude": return -32768...32767
        case "timeInterval": return -86400...86400
        case "progress": return 0...100
        case "currentPage", "perPage": return 1...1000
        case "originalWidth", "originalHeight": return 1...2048
        case "abbreviatedWidth", "abbreviatedHeight": return 0...2048
        case "index": return method == "getHRVData" ? 0...255 : 1...65535
        case "step", "kcal", "distance", "exerciseTime", "steps", "remindTimeInterval",
             "waterIntake", "pm25", "radius", "dirRemainDist", "remainDist", "remainTime": return 0...65535
        case "id": return ["getWatchFaceInfoByID", "getWatchFacePointerBy", "getSportRecordData"].contains(method) ? 0...4294967295 : 0...255
        case "value": return method == "setTodayDrinkWaterTotalValue" ? 0...65535 : 0...255
        case "goal": return 0...99999
        case "offset","watchFaceID","memorySize","screenId","tag_id","supportModel","Info","timestamp","time",
             "regularMarketVolume","averageDailyVolume3Month","marketCap","fileSize","fileCount","fileTotalSize",
             "randomCode","apiVersion","funcVersion": return 0...4294967295
        default: return 0...255
        }
    }
}

#if !targetEnvironment(simulator)
extension ExampleInput {
    func cached<T>(_ type: T.Type, from key: String) throws -> T {
        for item in cache[key]?.values ?? [:].values {
            if let value = item as? T { return value }
            if let profile = item as? CRPJLWatchFaceProfileModel, let size = profile.watchFaceSize as? T { return size }
        }
        throw InputError(key + " → " + String(describing: type))
    }
    func legacyFace(id: Int) throws -> watchFaceInfo {
        for key in ["getWatchFaceInfo", "getWatchFaceInfoByID"] {
            if let face = (cache[key]?["watchFace"] as? [watchFaceInfo])?.first(where: { $0.id == id }) { return face }
        }
        throw InputError("getWatchFaceInfo · ID \(id)")
    }
    func pointer() throws -> CRPWatchFacePointerModel? {
        guard !string("pointer").isEmpty else { return nil }
        let id = try int("pointer")
        if let item = cache["getWatchFacePointerBy"]?["watchFacePointerInfo"] as? CRPWatchFacePointerModel, item.id == id { return item }
        if let list = cache["getWatchFacePointerList"]?["list"] as? [CRPWatchFacePointerModel],
           let item = list.first(where: { $0.id == id }) { return item }
        throw InputError("getWatchFacePointerBy · \(id)")
    }
    func peripheral() throws -> CRPDiscovery {
        let id = try uuid("peripheral")
        guard let item = cache["scan"]?[id.uuidString] as? CRPDiscovery else { throw InputError("scan") }
        return item
    }
    func checkMap(_ paths: [Int: [String]]) throws {
        let profile = try cached(CRPOfflineMapProfile.self, from: "getOfflineMapProfile")
        try require(paths.keys.allSatisfy { profile.zooms.contains($0) }, "zoom \(profile.zooms)")
    }
}
#endif
