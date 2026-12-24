import SwiftUI
import UniformTypeIdentifiers

struct InputForm: View {
    let fields: [InputField]
    @Binding var input: ExampleInput
    var prefix = ""

    var body: some View {
        ForEach(fields) { field in
            let key = prefix + field.key
            if let children = field.children {
                let count = Int(input.values[key] ?? "1") ?? 1
                Stepper("\(field.key) × \(count)", value: Binding(get: { count }, set: { next in
                    input.values[key] = String(next)
                    if next > count { input.seed(children, prefix: "\(key).\(count).") }
                }), in: 1...255)
                ForEach(0..<count, id: \.self) { index in
                    GroupBox("#\(index + 1)") {
                        VStack(alignment: .leading, spacing: 12) {
                            InputForm(fields: children, input: $input, prefix: "\(key).\(index).")
                        }.padding(.vertical, 6)
                    }
                }
            } else {
                FieldEditor(field: field, key: key, input: $input)
            }
        }
    }
}

private struct FieldEditor: View {
    let field: InputField
    let key: String
    @Binding var input: ExampleInput
    @State private var picking = false
    @State private var importError = false

    private var value: String {
        get { input.values[key] ?? field.initial }
        nonmutating set { input.values[key] = newValue }
    }
    private var text: Binding<String> { Binding(get: { value }, set: { value = $0 }) }
    private var hint: String {
        switch field.kind {
        case "numbers": return tr("逗号分隔的整数", "Comma-separated integers")
        case "mapping": return #"{"1":2}"#
        case "uuid", "peripheral": return "UUID"
        case "color": return "#RRGGBB"
        case "bytes": return "01:02:03:04:05:06"
        case "pointer": return "getWatchFacePointerBy · ID"
        case "optional": return tr("选填", "Optional")
        case "fileOrURL": return "https://"
        default: return field.name
        }
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            if field.kind != "flag" { Text(field.key).font(.subheadline.monospaced()).foregroundStyle(.secondary) }
            switch field.kind {
            case "flag":
                Toggle(field.key, isOn: Binding(get: { value == "1" }, set: { value = $0 ? "1" : "0" }))
                    .accessibilityIdentifier("field." + key)
            case "choice":
                Picker(field.name, selection: text) {
                    ForEach(field.choices ?? [], id: \.self) { option in
                        Text(option).tag(String(option.prefix { $0 != " " }))
                    }
                }.labelsHidden().pickerStyle(.menu)
            case "multi":
                let selected = value.split(separator: ",").map(String.init)
                Menu {
                    ForEach(field.choices ?? [], id: \.self) { option in
                        let code = String(option.prefix { $0 != " " })
                        Toggle(option, isOn: Binding(get: { selected.contains(code) }, set: { add in
                            value = (add ? selected + [code] : selected.filter { $0 != code }).joined(separator: ",")
                        }))
                    }
                } label: {
                    Label(value.isEmpty ? tr("选择类型", "Choose types") : value, systemImage: "checklist")
                }
            case "date":
                DatePicker(field.name, selection: Binding(get: {
                    Date(timeIntervalSince1970: Double(value) ?? 0)
                }, set: { value = String(Int($0.timeIntervalSince1970)) })).labelsHidden()
            case "binary", "image", "image?", "file", "files":
                fileButton
            case "fileOrURL" where input.flag("isFromLocal"):
                fileButton
            default:
                TextField(hint, text: text).textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never).autocorrectionDisabled()
                    .keyboardType(field.kind == "int" || field.kind == "decimal" ? .numbersAndPunctuation : .default)
                    .accessibilityIdentifier(key == "goal" ? "goalInput" : "field." + key)
            }
        }
    }

    private var fileButton: some View {
        HStack {
            Button { picking = true } label: {
                Label(input.files[key]?.map(\.lastPathComponent).joined(separator: ", ") ??
                      tr("选择文件", "Select file"), systemImage: "folder")
            }.accessibilityIdentifier("file." + key)
            if input.files[key] != nil {
                Button { input.files[key] = nil } label: { Image(systemName: "xmark.circle") }
            }
        }.fileImporter(isPresented: $picking, allowedContentTypes: [field.kind.hasPrefix("image") ? .image : .data],
                       allowsMultipleSelection: field.kind == "files") { result in
            do {
                let urls = try result.get()
                input.files[key] = try urls.map(ImportedFiles.copy)
                importError = false
            } catch { importError = true }
        }
        .alert(tr("无法读取文件，请重新选择。", "Could not import this file. Choose again."), isPresented: $importError) {
            Button("OK") {}
        }
    }
}

// Keep local copies readable by asynchronous SDK transfers after the picker closes.
enum ImportedFiles {
    private static let root = FileManager.default.temporaryDirectory.appendingPathComponent("SampleImports")
    static func copy(_ source: URL) throws -> URL {
        let scoped = source.startAccessingSecurityScopedResource()
        defer { if scoped { source.stopAccessingSecurityScopedResource() } }
        let folder = root.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        let target = folder.appendingPathComponent(source.lastPathComponent)
        try FileManager.default.copyItem(at: source, to: target)
        return target
    }
    static func clean() { try? FileManager.default.removeItem(at: root) }
}
