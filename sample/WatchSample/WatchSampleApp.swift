import SwiftUI

@main
struct WatchSampleApp: App {
    init() { ImportedFiles.clean() }
    @StateObject private var session = DeviceSession()

    var body: some Scene {
        WindowGroup {
            MainTabs().environmentObject(session)
        }
    }
}

struct MainTabs: View {
    @EnvironmentObject private var session: DeviceSession
    @State private var tab = 0

    var body: some View {
        TabView(selection: $tab) {
            NavigationStack { DevicePage() }
                .tabItem { Label(tr("设备", "Device"), systemImage: "applewatch") }.tag(0)
            NavigationStack { CatalogPage(tab: $tab) }
                .tabItem { Label(tr("功能", "Features"), systemImage: "square.grid.2x2.fill") }.tag(1)
            NavigationStack { LogPage() }
                .tabItem { Label(tr("日志", "Logs"), systemImage: "list.bullet.rectangle") }.tag(2)
        }
        .tint(.brand)
        .alert(tr("允许配对？", "Allow pairing?"), isPresented: $session.pairing) {
            Button(tr("拒绝", "Decline"), role: .cancel) { session.replyToPairing(false) }
            Button(tr("允许配对", "Pair")) { session.replyToPairing(true) }
                .accessibilityIdentifier("pair")
        } message: {
            Text(session.watchName ?? tr("请核对手表上的请求。", "Check the request on your watch."))
        }
    }
}

extension Color {
    static let brand = Color(uiColor: UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.39, green: 0.70, blue: 1, alpha: 1)
            : UIColor(red: 0.07, green: 0.33, blue: 0.83, alpha: 1)
    })
    static let panel = Color(uiColor: .secondarySystemGroupedBackground)
    static let canvas = Color(uiColor: .systemGroupedBackground)
}

struct Screen<Content: View>: View {
    let title: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(title).font(.largeTitle.bold())
                Spacer()
                #if targetEnvironment(simulator)
                Label(tr("模拟演示", "Demo"), systemImage: "play.circle.fill")
                    .font(.footnote.weight(.semibold)).foregroundStyle(Color.brand)
                    .padding(.horizontal, 10).padding(.vertical, 6)
                    .background(Color.brand.opacity(0.1), in: Capsule())
                #else
                Text("SDK 3.20.0").font(.subheadline.monospacedDigit()).foregroundStyle(.secondary)
                #endif
            }.padding(.horizontal, 20).padding(.vertical, 14)
            content
        }
        .background(Color.canvas.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
    }
}

struct SearchField: View {
    let prompt: String
    @Binding var text: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass").foregroundStyle(.secondary)
            TextField(prompt, text: $text)
                .textInputAutocapitalization(.never).autocorrectionDisabled()
                .submitLabel(.search)
                .accessibilityIdentifier("searchField")
            if !text.isEmpty {
                Button { text = "" } label: {
                    Image(systemName: "xmark.circle.fill").foregroundStyle(.secondary)
                }.accessibilityLabel(tr("清空搜索", "Clear search")).accessibilityIdentifier("clearSearch")
            }
        }
        .padding(.horizontal, 14).frame(minHeight: 46)
        .background(Color.panel, in: RoundedRectangle(cornerRadius: 14))
    }
}

struct Filters: View {
    let labels: [String]
    @Binding var selected: Int

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(labels.indices, id: \.self) { i in
                    Button { selected = i } label: {
                        Text(labels[i]).font(.subheadline.weight(.medium))
                            .padding(.horizontal, 15).padding(.vertical, 8)
                            .foregroundStyle(selected == i ? Color(uiColor: .systemBackground) : Color.primary)
                            .background(selected == i ? Color.brand : Color.panel, in: Capsule())
                    }.accessibilityAddTraits(selected == i ? .isSelected : [])
                }
            }.padding(.horizontal, 18).padding(.vertical, 12)
        }
    }
}

struct Placeholder: View {
    let symbol: String
    let message: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: symbol).font(.title).foregroundStyle(.secondary)
            Text(message).font(.subheadline).foregroundStyle(.secondary).multilineTextAlignment(.center)
        }.padding(24).frame(maxWidth: .infinity)
    }
}

struct ActionButton: View {
    let title: String
    let icon: String
    var destructive = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(title, systemImage: icon)
                .font(.headline).frame(maxWidth: .infinity, minHeight: 36)
        }
        .buttonStyle(.borderedProminent)
        .tint(destructive ? .red : Color(red: 0.08, green: 0.34, blue: 0.85))
        .buttonBorderShape(.roundedRectangle(radius: 14))
    }
}
