import SwiftUI

struct DevicePage: View {
    @EnvironmentObject private var session: DeviceSession
    @Environment(\.openURL) private var openURL
    @State private var confirmRemoval = false

    private var status: String {
        switch session.phase {
        case .idle:
            switch session.radio {
            case .denied: return tr("蓝牙未授权", "Access denied")
            case .off: return tr("蓝牙已关闭", "Bluetooth off")
            case .unavailable: return tr("蓝牙不可用", "Unavailable")
            default: return tr("未连接", "Disconnected")
            }
        case .starting: return tr("等待蓝牙授权", "Waiting for Bluetooth")
        case .scanning: return tr("正在扫描", "Scanning")
        case .connecting: return tr("正在连接", "Connecting")
        case .ready: return tr("已连接", "Connected")
        case .syncing: return tr("同步中", "Syncing")
        case .disconnecting: return tr("正在断开", "Disconnecting")
        case .removing: return tr("正在解绑", "Unpairing")
        }
    }

    var body: some View {
        Screen(title: tr("设备", "Device")) {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    hero
                    if let active = session.transfer {
                        Label(active, systemImage: "arrow.up.doc").font(.headline)
                        if let status = session.readings[active] { Text(status.text).font(.footnote.monospaced()) }
                        if let stop = GuideModule.byID[active]?.stop {
                            Button(stop) { session.run(stop) }.disabled(!session.canRun(stop)).buttonStyle(.bordered)
                        }
                    } else { controls }
                    if let notice = session.notice {
                        Label(notice, systemImage: "info.circle").font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    if session.connected {
                        quickActions
                        Button(tr("解除绑定", "Unpair watch"), role: .destructive) {
                            confirmRemoval = true
                        }.frame(maxWidth: .infinity, minHeight: 44)
                            .accessibilityIdentifier("unpair")
                            .disabled(!session.available)
                    } else if session.transfer == nil && (session.phase == .idle || session.phase == .scanning) {
                        nearby
                    }
                }.padding(.horizontal, 18).padding(.bottom, 28)
            }
        }
        .confirmationDialog(tr("解除绑定并清除本机记录？", "Unpair and clear the saved binding?"),
                            isPresented: $confirmRemoval, titleVisibility: .visible) {
            Button(tr("确认解绑", "Unpair"), role: .destructive) {
                session.disconnect(remove: true)
            }
        } message: {
            Text(tr("下次需重新扫描。只想临时断开请使用「断开连接」。", "Scan again to connect later. Use Disconnect to keep the binding."))
        }
    }

    private var hero: some View {
        HStack(spacing: 6) {
            VStack(alignment: .leading, spacing: 14) {
                HStack(spacing: 7) {
                    Circle().fill(session.connected ? Color.mint : Color.white.opacity(0.65)).frame(width: 8, height: 8)
                    Text(status).font(.subheadline.weight(.medium))
                }
                Text(session.watchName ?? "Da Fit Watch")
                    .font(.title.bold()).minimumScaleFactor(0.7).lineLimit(2)
                if session.connected {
                    Label(session.readings["getBattery"]?.text ?? "—", systemImage: "battery.100")
                        .font(.headline.monospacedDigit()).accessibilityIdentifier("battery")
                } else {
                    Text("MoYoung  /  SDK 3.20.0")
                        .font(.caption.monospaced()).foregroundStyle(.white.opacity(0.8))
                }
            }
            Spacer(minLength: 0)
            WatchArtwork().frame(width: 106, height: 156).accessibilityHidden(true)
        }
        .foregroundStyle(.white).padding(.horizontal, 20).padding(.vertical, 10)
        .background {
            ZStack(alignment: .trailing) {
                LinearGradient(colors: [Color(red: 0.045, green: 0.13, blue: 0.33),
                                        Color(red: 0.12, green: 0.36, blue: 0.82)],
                               startPoint: .bottomLeading, endPoint: .topTrailing)
                ForEach(0..<4) { i in
                    Circle().stroke(.white.opacity(0.12), lineWidth: 1)
                        .frame(width: CGFloat(140 + i * 48)).offset(x: CGFloat(i * 24))
                }
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }

    @ViewBuilder private var controls: some View {
        switch session.phase {
        case .idle:
            switch session.radio {
            case .off:
                Text(tr("请在系统设置中打开蓝牙。", "Turn on Bluetooth in Settings."))
            case .denied:
                ActionButton(title: tr("打开设置并允许蓝牙", "Open Bluetooth permissions"), icon: "gearshape") {
                    if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
                }
            case .unavailable:
                Text(tr("当前设备不支持蓝牙。", "Bluetooth is unavailable on this device."))
            default:
                ActionButton(title: tr("扫描手表", "Scan for watches"), icon: "dot.radiowaves.left.and.right") {
                    session.startScan()
                }.accessibilityIdentifier("scan")
                if session.canReconnect {
                    Button(tr("重新连接上次的手表", "Reconnect last watch")) { session.reconnect() }
                        .frame(maxWidth: .infinity, minHeight: 36).accessibilityIdentifier("reconnect")
                }
            }
        case .scanning:
            ActionButton(title: tr("停止扫描", "Stop scanning"), icon: "stop.circle") {
                session.stopScan()
            }.accessibilityIdentifier("stop")
        case .ready, .syncing, .connecting:
            ActionButton(title: session.connected ? tr("断开连接", "Disconnect") : tr("取消连接", "Cancel connection"),
                         icon: "xmark.circle", destructive: true) { session.disconnect() }
                .accessibilityIdentifier("disconnect")
        default:
            ProgressView().frame(maxWidth: .infinity)
        }
    }

    private var nearby: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(tr("附近的手表", "Nearby watches")).font(.headline)
                Spacer()
                if session.phase == .scanning { ProgressView() }
                else { Text("\(session.watches.count)").foregroundStyle(.secondary) }
            }
            VStack(spacing: 0) {
                if session.watches.isEmpty {
                    Placeholder(symbol: "applewatch.radiowaves.left.and.right", message: session.phase == .scanning
                        ? tr("正在查找附近的手表…", "Looking for watches nearby…")
                        : tr("点击「扫描手表」，然后从这里选择设备。", "Tap Scan for watches, then choose a device here."))
                }
                ForEach(session.watches) { watch in
                    Button { session.connect(watch) } label: {
                        HStack(spacing: 12) {
                            Image(systemName: "applewatch").font(.title2).foregroundStyle(Color.brand)
                                .frame(width: 42, height: 42).background(Color.brand.opacity(0.09), in: Circle())
                            VStack(alignment: .leading, spacing: 4) {
                                HStack(spacing: 6) {
                                    Text(watch.name).font(.headline).lineLimit(1)
                                    Spacer(minLength: 0)
                                    Text(watch.signal.map { "\($0) dBm" } ?? "—")
                                        .font(.caption.monospacedDigit()).foregroundStyle(.secondary)
                                        .fixedSize(horizontal: true, vertical: false)
                                }
                                Text(watch.mac).font(.subheadline.monospaced()).foregroundStyle(.secondary)
                                    .lineLimit(1).minimumScaleFactor(0.65)
                            }
                            Image(systemName: "chevron.right").font(.caption.bold()).foregroundStyle(.tertiary)
                        }.padding(14).contentShape(Rectangle())
                    }.buttonStyle(.plain).accessibilityIdentifier("watchRow")
                    if session.watches.last?.id != watch.id { Divider().padding(.leading, 68) }
                }
            }.background(Color.panel, in: RoundedRectangle(cornerRadius: 18))
            #if targetEnvironment(simulator)
            Text(tr("模拟器使用示例数据，不会连接真实手表。", "Simulated data. No physical watch is connected."))
                .font(.footnote).foregroundStyle(.secondary)
            #else
            Text(tr("按信号从强到弱排列。连接前请核对名称和完整 MAC 地址。", "Strongest signal first. Check the name and full MAC address before connecting."))
                .font(.footnote).foregroundStyle(.secondary)
            #endif
        }
    }

    private var quickActions: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(tr("快速查询", "Quick reads")).font(.headline)
            ForEach(["getBattery", "getGoal", "getSoftver"], id: \.self) { feature in
                Button { session.run(feature) } label: {
                    HStack {
                        Image(systemName: feature == "getGoal" ? "flag" : feature == "getBattery" ? "battery.100" : "cpu").foregroundStyle(Color.brand).frame(width: 28)
                        VStack(alignment: .leading) {
                            Text(GuideModule.byID[feature]?.title ?? feature).font(.body.weight(.medium))
                            Text(feature).font(.caption.monospaced()).foregroundStyle(.secondary)
                        }
                        Spacer()
                        if session.pending == feature { ProgressView() }
                        else {
                            Text(session.readings[feature]?.text ?? tr("查询", "Read")).foregroundStyle(Color.brand)
                        }
                    }.padding(14).background(Color.panel, in: RoundedRectangle(cornerRadius: 14))
                }.buttonStyle(.plain).disabled(!session.available)
            }
        }
    }
}

// Vector drawing keeps the sample self-contained at all display scales.
private struct WatchArtwork: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 16)
                .fill(LinearGradient(colors: [.blue, .indigo, .blue], startPoint: .leading, endPoint: .trailing))
                .frame(width: 52, height: 174)
            RoundedRectangle(cornerRadius: 4).fill(.gray).frame(width: 11, height: 22).offset(x: 44, y: -15)
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(.black.gradient).frame(width: 86, height: 102)
                .overlay(RoundedRectangle(cornerRadius: 26).stroke(.linearGradient(
                    colors: [.white, .gray, .black, .gray], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 3))
            VStack(spacing: 3) {
                Text("10:09").font(.system(size: 16, weight: .bold, design: .rounded))
                ZStack {
                    ForEach(0..<3) { i in
                        let color: Color = [.cyan, .mint, .orange][i]
                        Circle().stroke(color.opacity(0.22), lineWidth: 5)
                            .overlay(Circle().trim(from: 0, to: 0.82 - CGFloat(i) * 0.15)
                                .stroke(color, style: .init(lineWidth: 5, lineCap: .round)).rotationEffect(.degrees(-90)))
                            .frame(width: CGFloat(48 - 14 * i))
                    }
                }
            }
        }.rotationEffect(.degrees(12)).shadow(color: .black.opacity(0.2), radius: 6, y: 5)
    }
}
