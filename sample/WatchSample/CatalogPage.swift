import SwiftUI

struct CatalogPage: View {
    @EnvironmentObject private var session: DeviceSession
    @Binding var tab: Int
    @State private var search = ""
    @State private var filter = 0

    private var filtered: [GuideModule] {
        GuideModule.all.filter {
            (filter == 0 || $0.chapter == Chapter.all[filter - 1].id) && !$0.matching(search).isEmpty
        }
    }

    var body: some View {
        Screen(title: tr("功能", "Features")) {
            SearchField(prompt: tr("搜索功能或方法名", "Search features or methods"), text: $search)
                .padding(.horizontal, 18)
            Filters(labels: [tr("全部", "All")] + Chapter.all.map(\.title), selected: $filter)
            let filtered = self.filtered
            if filtered.isEmpty {
                Placeholder(symbol: "magnifyingglass", message: tr("没有匹配的功能，请尝试其他关键词。", "No matches. Try another keyword."))
                Spacer()
            } else {
                List {
                    ForEach(Chapter.all) { chapter in
                        let rows = filtered.filter { $0.chapter == chapter.id }
                        if !rows.isEmpty {
                            Section {
                                ForEach(rows) { feature in
                                    let matches = feature.matching(search)
                                    let first = matches.first ?? feature.actions[0]
                                    NavigationLink {
                                        GuideDetail(module: feature, initial: first, tab: $tab)
                                    } label: {
                                        HStack(spacing: 12) {
                                            Image(systemName: feature.icon).font(.body.weight(.medium))
                                                .frame(width: 38, height: 38)
                                                .foregroundStyle(accent(chapter.id))
                                                .background(accent(chapter.id).opacity(0.1), in: RoundedRectangle(cornerRadius: 11))
                                            VStack(alignment: .leading, spacing: 3) {
                                                Text(feature.title).font(.body.weight(.medium))
                                                Text(search.isEmpty ? summary(feature) : first.label).font(.caption.monospaced()).foregroundStyle(.secondary)
                                                    .lineLimit(2).minimumScaleFactor(0.8)
                                            }
                                            if session.pending == first.id { Spacer(); ProgressView() }
                                        }.padding(.vertical, 4)
                                    }.accessibilityIdentifier("feature." + first.id)
                                }
                            } header: {
                                HStack {
                                    Text("§\(chapter.id)  \(chapter.title)")
                                    Spacer()
                                    Text(String(rows.count)).monospacedDigit()
                                }.textCase(nil).font(.subheadline.bold()).padding(.bottom, 2)
                            }
                        }
                    }
                }
                .scrollDismissesKeyboard(.immediately)
            }
        }
    }

    private func summary(_ module: GuideModule) -> String {
        let count = module.actions.count
        let names = module.actions.prefix(2).map(\.method).joined(separator: " · ")
        return names + (count > 2 ? "  +\(count - 2)" : "")
    }

    private func accent(_ chapter: Int) -> Color {
        switch chapter {
        case 6: return .pink
        case 7: return .orange
        case 8: return .purple
        case 9: return .indigo
        case 10: return .teal
        default: return .brand
        }
    }
}

struct GuideDetail: View {
    @EnvironmentObject var session: DeviceSession
    let module: GuideModule
    let initial: GuideAction
    @Binding var tab: Int
    @State private var selected: GuideAction?
    @State private var input = ExampleInput()
    @State private var confirm = false
    @State private var showGuide = false

    private var action: GuideAction { selected ?? initial }
    private var events: [GuideAction] {
        var list = module.events.filter { $0.id != action.id }
        if let key = action.event, let item = GuideModule.byID[key], !list.contains(where: { $0.id == key }) {
            list.insert(item, at: 0)
        }
        return list
    }
    private var related: [String] {
        var links = action.requires ?? []
        if action.id == "checkLatest" { links += ["getSoftver", "getMac"] }
        if action.id == "getWatchFaceInfo" { links.append("getWatchFaceSupportModel") }
        else if action.fields.contains(where: { $0.key == "supportModel" }) {
            links += ["getSoftver","getNewWatchFaceSupportModel","getDevicePlatformInfo","getJLScreenMarketVersionInfo","getZKScreenMarketVersionInfo"]
        }
        if action.fields.contains(where: { $0.kind == "pointer" }) { links.append("getWatchFacePointerBy") }
        if action.id == "startChangeWatchFace" { links.append("getWatchFaceInfoByID") }
        if ["startHTXOTA","startOTAFromFile","reconnectHTX"].contains(action.id) { links.append("getOTAMac") }
        return links
    }

    private func choose(_ next: GuideAction) {
        let previous = action
        var form = session.form(for: next)
        if previous.readback == next.id {
            for field in next.fields {
                if let source = previous.fields.first(where: { $0.name == field.name }) {
                    form.values[field.key] = input.values[source.key]
                }
            }
        }
        selected = next
        input = form
    }

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    header.id("top")
                    if let active = session.transfer, active != action.id {
                        Text(tr("传输进行中 ", "Transfer in progress · ") + active).font(.footnote)
                        result(active, primary: false)
                        if let stop = GuideModule.byID[active]?.stop, action.id != stop {
                            Button(stop) { session.run(stop) }.disabled(!session.canRun(stop))
                        }
                    }
                    if !related.isEmpty { prerequisites }
                    if !action.fields.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            if ["retrievePeripherals", "HTXConnect"].contains(action.id), !session.watches.isEmpty {
                                Menu(tr("选择扫描结果", "Select scanned watch")) {
                                    ForEach(session.watches) { watch in
                                        Button(watch.name + " · " + watch.mac) {
                                            input.values[action.id == "HTXConnect" ? "peripheral" : "identifier"] = watch.id.uuidString
                                        }
                                    }
                                }
                            }
                            InputForm(fields: action.fields, input: $input)
                        }.card()
                    }
                    controls
                    result(action.id)
                    if let stop = action.stop { result(stop, primary: false) }
                    if action.id == "getGoal", let write = GuideModule.byID["setGoal"] {
                        VStack(alignment: .leading, spacing: 10) {
                            Text(tr("修改步数目标", "Update step goal")).font(.headline)
                            InputForm(fields: write.fields, input: $input)
                            Button(tr("写入并回读", "Write and verify")) { confirm = true }
                                .buttonStyle(.bordered).accessibilityIdentifier("writeGoal")
                                .disabled(!session.available || !(1...99999).contains(Int(input.string("goal")) ?? 0))
                            result("setGoal", primary: false)
                        }.card()
                    }
                    if let read = action.readback, let next = GuideModule.byID[read] {
                        Button { choose(next) } label: { Label(tr("回读 ", "Read back ") + read, systemImage: "arrow.clockwise") }
                            .accessibilityIdentifier("readback")
                        result(read, primary: false)
                    }
                    if !events.isEmpty {
                        Text(tr("相关回调", "Related events")).font(.headline)
                        ForEach(events) { event in
                            VStack(alignment: .leading, spacing: 6) {
                                Button(event.method) { choose(event) }.font(.subheadline.monospaced())
                                Text(event.title).font(.subheadline)
                                result(event.id, primary: false)
                            }.card()
                        }
                    }
                    DisclosureGroup(tr("指南说明", "Guide notes"), isExpanded: $showGuide) {
                        Text(module.intro).font(.subheadline).padding(.top, 8)
                    }.card()
                }.padding(18)
            }
            .scrollDismissesKeyboard(.immediately)
            .onChange(of: action.id) { _ in proxy.scrollTo("top", anchor: .top) }
        }
        .background(Color.canvas)
        .navigationTitle(module.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.visible, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button { tab = 2 } label: { Image(systemName: "list.bullet.rectangle") }
                    .accessibilityLabel(tr("查看日志", "Show logs")).accessibilityIdentifier("showLogs")
            }
        }
        .onChange(of: session.formID) { _ in
            confirm = false
            input = session.form(for: action)
        }
        .onAppear {
            if selected == nil { choose(initial) }
            else {
                let defaults = session.form(for: action)
                for field in action.fields where input.values[field.key] == field.preset {
                    input.values[field.key] = defaults.values[field.key]
                }
            }
        }
        .confirmationDialog(action.id == "getGoal" ? "setGoal · \(input.string("goal"))" : action.title,
                            isPresented: $confirm, titleVisibility: .visible) {
            Button(tr("确认执行", "Confirm"), role: action.highImpact ? .destructive : nil) {
                session.run(action.id == "getGoal" ? "setGoal" : action.id, input: input)
            }
        } message: {
            if action.highImpact {
                Text(tr("操作可能覆盖数据或中断连接。请核对设备、文件与参数，传输时保持供电。", "This may overwrite data or interrupt the connection. Check device, files and parameters. Keep power connected."))
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("§\(module.chapter) · \(action.kind.title)").font(.caption.bold()).foregroundStyle(Color.brand)
                Spacer()
                #if targetEnvironment(simulator)
                Text(tr("模拟演示", "Demo")).font(.caption.bold()).foregroundStyle(.orange)
                #endif
            }
            Menu {
                ForEach([ActionKind.read, .write, .transfer, .stop, .device, .event], id: \.self) { kind in
                    let options = module.actions.filter { $0.kind == kind }
                    if !options.isEmpty {
                        Section(kind.title) {
                            ForEach(options) { option in
                                Button { choose(option) } label: {
                                    Label(option.label + "\n" + option.title, systemImage: option.id == action.id ? "checkmark" : kind.icon)
                                }
                            }
                        }
                    }
                }
            } label: {
                HStack {
                    Text(action.label).font(.headline.monospaced()).multilineTextAlignment(.leading)
                    Spacer()
                    if module.actions.count > 1 { Image(systemName: "chevron.up.chevron.down") }
                }.contentShape(Rectangle())
            }.accessibilityIdentifier("methodMenu")
            Text(action.title).font(.body)
            Text(action.signature).font(.caption.monospaced()).foregroundStyle(.secondary).textSelection(.enabled)
            if module.actions.count > 1 {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(module.actions.filter { $0.id != action.id }) { item in
                            Button { choose(item) } label: {
                                Label(item.label, systemImage: item.kind.icon).font(.footnote)
                            }.buttonStyle(.bordered).accessibilityIdentifier("choose." + item.id)
                        }
                    }
                }
            }
        }.card()
    }

    private var prerequisites: some View {
        DisclosureGroup(tr("前置查询与参数", "Prerequisites & parameters")) {
            VStack(alignment: .leading, spacing: 10) {
                ForEach(related, id: \.self) { id in
                    if let group = GuideModule.all.first(where: { $0.actions.contains(where: { $0.id == id }) }),
                       let item = GuideModule.byID[id] {
                        NavigationLink {
                            GuideDetail(module: group, initial: item, tab: $tab)
                        } label: {
                            Label(item.method, systemImage: session.cache[id] == nil ? "arrow.right.circle" : "checkmark.circle")
                        }
                    }
                }
                Button(tr("按查询结果重填表单", "Reset with query results")) { choose(action) }.buttonStyle(.bordered)
            }.font(.footnote).padding(.top, 10).frame(maxWidth: .infinity, alignment: .leading)
        }.card()
    }

    @ViewBuilder private var controls: some View {
        if action.kind == .device {
            Text(module.intro).font(.subheadline)
            deviceLink
        } else if action.kind == .event {
            if action.id == "receiveSDKLog" {
                Toggle("showLog", isOn: $session.debugLog)
                Text(tr("开启后 SDK 可能输出敏感信息。页面只显示长度。", "SDK debugging may print sensitive details. This view shows the length only.")).font(.footnote)
            }
            #if targetEnvironment(simulator)
            ActionButton(title: tr("模拟回调", "Simulate callback"), icon: "waveform") {
                session.demoEvent(action.id)
            }.accessibilityIdentifier("simulateEvent")
            #else
            Text(tr("已在会话中实现此代理方法。请按指南触发事件。", "Handled by the session delegate. Follow the guide to trigger this event."))
            if !session.connected { deviceLink }
            #endif
        } else if !session.connected && !session.canLookUp(action.id) && session.transfer == nil {
            deviceLink
        } else {
            ActionButton(title: action.kind.title + " · " + action.method, icon: action.kind.icon,
                         destructive: action.highImpact) {
                if action.kind == .read || action.kind == .stop { session.run(action.id, input: input) }
                else { confirm = true }
            }.disabled(!session.canRun(action.id))
                .accessibilityIdentifier("run")
            if let stop = action.stop {
                Button { session.run(stop) } label: { Label(stop, systemImage: "stop.circle") }
                    .buttonStyle(.bordered).disabled(!session.canRun(stop)).accessibilityIdentifier("stopAction")
            }
        }
    }

    private var deviceLink: some View {
        ActionButton(title: tr("前往设备页", "Open device page"), icon: "applewatch") { tab = 0 }
    }

    @ViewBuilder private func result(_ id: String, primary: Bool = true) -> some View {
        if session.pending == id {
            ProgressView(tr("等待回调…", "Waiting for callback…"))
        } else if let item = session.readings[id] {
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(id).lineLimit(1)
                    Spacer()
                    Text(item.date, style: .time)
                }.font(.caption).foregroundStyle(.secondary)
                Text(item.text).font(.body.monospaced()).foregroundStyle(item.failed ? Color.red : Color.primary)
                    .textSelection(.enabled).accessibilityIdentifier(primary ? "result" : "result." + id)
            }.card()
        } else if primary && action.kind == .event {
            Text(tr("等待事件…", "Listening for events…")).foregroundStyle(.secondary)
        }
    }
}

private extension View {
    func card() -> some View {
        frame(maxWidth: .infinity, alignment: .leading)
            .padding(16).background(Color.panel, in: RoundedRectangle(cornerRadius: 16))
    }
}
