import SwiftUI

struct LogPage: View {
    @EnvironmentObject private var session: DeviceSession
    @State private var search = ""
    @State private var filter = 0
    @State private var clear = false
    @State private var copied = false

    private var filtered: [LogEntry] {
        session.entries.filter {
            (filter == 0 || $0.kind == LogEntry.Kind.allCases[filter - 1])
                && (search.isEmpty || $0.line.localizedCaseInsensitiveContains(search))
        }
    }

    var body: some View {
        Screen(title: tr("日志", "Logs")) {
            SearchField(prompt: tr("搜索调用、回调或错误", "Search API, callback or error"), text: $search)
                .padding(.horizontal, 18)
            Filters(labels: [tr("全部", "All")] + LogEntry.Kind.allCases.map(\.rawValue), selected: $filter)
            HStack {
                Text(tr("\(filtered.count) 条", "\(filtered.count) entries")).foregroundStyle(.secondary)
                Spacer()
                Button {
                    copy(filtered.map(\.line).joined(separator: "\n"))
                } label: {
                    Label(copied ? tr("已复制", "Copied") : tr("复制", "Copy"), systemImage: copied ? "checkmark" : "doc.on.doc")
                }.disabled(filtered.isEmpty).accessibilityIdentifier("copy")
                Button(role: .destructive) { clear = true } label: {
                    Label(tr("清空", "Clear"), systemImage: "trash")
                }.disabled(session.entries.isEmpty).padding(.leading, 8).accessibilityIdentifier("clear")
            }.font(.subheadline.weight(.medium)).padding(.horizontal, 20).padding(.bottom, 10)
            if filtered.isEmpty {
                Placeholder(symbol: "text.alignleft", message: session.entries.isEmpty
                    ? tr("连接设备或执行查询后，日志会显示在这里。", "Connect a watch or run a query to see events.")
                    : tr("没有匹配的日志。", "No matching entries."))
                Spacer()
            } else {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(filtered) { entry in
                            VStack(alignment: .leading, spacing: 6) {
                                HStack {
                                    Text(entry.kind.rawValue).fontWeight(.bold).foregroundStyle(tint(entry.kind))
                                    Spacer()
                                    Text(entry.time).foregroundStyle(.secondary)
                                }.font(.caption.monospaced())
                                Text(entry.text).font(.subheadline.monospaced())
                                    .accessibilityIdentifier("logEntry")
                            }
                            .padding(.horizontal, 16).padding(.vertical, 12)
                            .contextMenu { Button(tr("复制此条", "Copy entry")) { copy(entry.line) } }
                            Divider().padding(.leading, 16)
                        }
                    }.background(Color.panel, in: RoundedRectangle(cornerRadius: 16)).padding(.horizontal, 18)
                }.scrollDismissesKeyboard(.immediately)
            }
        }
        .confirmationDialog(tr("清空所有日志？", "Clear all logs?"), isPresented: $clear, titleVisibility: .visible) {
            Button(tr("全部清空", "Clear all"), role: .destructive) { session.clearLog() }
        }
    }

    private func copy(_ text: String) {
        UIPasteboard.general.setItems([["public.utf8-plain-text": text]],
                                     options: [.localOnly: true, .expirationDate: Date().addingTimeInterval(300)])
        copied = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { copied = false }
    }

    private func tint(_ kind: LogEntry.Kind) -> Color {
        switch kind {
        case .api: return .brand
        case .callback: return .purple
        case .state: return .secondary
        case .result: return .teal
        case .error: return .red
        }
    }
}
