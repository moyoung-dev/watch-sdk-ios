// Offline checks. Populate required fields with dummy values and never send a command.
// The separate UI tests exercise the connected workflow using the simulator fixtures.
import UIKit
let session = DeviceSession()
let dir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
defer { try? FileManager.default.removeItem(at: dir) }
let image = dir.appendingPathComponent("demo.png")
try UIGraphicsImageRenderer(size: CGSize(width: 32, height: 32)).image { context in
    UIColor.black.setFill()
    context.fill(CGRect(x: 0, y: 0, width: 32, height: 32))
}.pngData()!.write(to: image)
func seed(_ fields: [InputField], input: inout ExampleInput, prefix: String = "") {
    for f in fields {
        let k = prefix + f.key
        if let children = f.children { seed(children, input: &input, prefix: k + ".0.") }
        switch f.kind {
        case "file","binary","files","image","fileOrURL": input.files[k] = [image]
        case "uuid","peripheral": input.values[k] = UUID().uuidString
        case "bytes": input.values[k] = "01:02:03:04:05:06"
        case "int","decimal","numbers": if input.values[k] == "" { input.values[k] = f.name == "times" ? "0,0,0,0,0,0,0" : "1" }
        case "text": if input.values[k] == "" { input.values[k] = "Demo" }
        case "pointer": input.values[k] = "1"
        default: break
        }
    }
}
var succeeded = 0, events = 0
var failures = [String]()
let modules = try JSONDecoder().decode([GuideModule].self, from: Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[1])))
for module in modules {
    for action in module.actions {
        if action.kind == .event {
            session.demoEvent(action.id)
            if session.readings[action.id] == nil { failures.append(action.id) } else { events += 1 }
            continue
        }
        var input = session.form(for: action)
        for key in action.requires ?? [] { input.cache[key] = [:] }
        seed(action.fields, input: &input)
        do { try input.validate(action); succeeded += 1 }
        catch { failures.append(action.id + " · " + error.localizedDescription) }
    }
}
session.cache["getMac"] = ["value":"WATCH"]
session.cache["getOTAMac"] = ["value":"OTA"]
let htx = modules.flatMap(\.actions).first { $0.id == "startOTAFromFile" }!
precondition(session.form(for: htx).string("mac") == "OTA")
session.transfer = "startUpgrede"
session.tokens["startUpgrede"] = UUID()
session.clearResults(keepFirmwareTransfer: true)
precondition(session.transfer != nil && session.cache.isEmpty)
session.deliver("receiveUpgrede",["progress":100,"state":"completed"])
precondition(session.transfer == nil)
if !failures.isEmpty || succeeded != 364 || events != 80 {
    print("Failures", failures)
    exit(1)
}
print("Validated",succeeded,"forms, rendered",events,"events, verified OTA address and disconnect handling")
