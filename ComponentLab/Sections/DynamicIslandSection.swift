//
//  DynamicIslandSection.swift
//  ComponentLab
//
//  在 App 内直接看灵动岛三种形态与锁屏实时活动的样子：
//  真实灵动岛由系统绘制，这里按官方尺寸与布局做等比模拟，方便对照 LineLimit / 区域划分。
//

import SwiftUI

extension Catalog {
    static let dynamicIsland = LabSection(
        id: "island",
        title: "灵动岛 & 锁屏实时活动",
        symbol: "capsule.portrait",
        summary: "按官方尺寸模拟三态、系统场景与锁屏卡片；并说明第三方只能通过 Live Activity 使用灵动岛，来电/充电等由系统独占。",
        items: [
            LabItem("island.states", "灵动岛三态模拟", "compact 126×37 / minimal / expanded 371×160", keywords: ["灵动岛", "dynamic island", "compact", "expanded"]) { IslandStatesLabView() },
            LabItem("island.lockscreen", "锁屏实时活动卡片", "LockScreenLiveView 布局与配色", keywords: ["锁屏", "lockscreen", "live activity"]) { LockScreenPreviewLabView() },
            LabItem("island.anatomy", "区域解剖", "leading / trailing / center / bottom", keywords: ["anatomy", "区域"]) { IslandAnatomyLabView() },
            LabItem("island.scenes", "系统场景库", "来电 / 计时 / 音乐 / 导航 / 充电 / 录屏 / 热点 / 隔空投送 / 比分 / 录音", keywords: ["系统场景", "来电", "计时器", "充电"]) { IslandScenesLabView() },
            LabItem("island.intents", "灵动岛交互按钮", "Button(intent:) + LiveActivityIntent", keywords: ["liveactivityintent", "按钮", "交互"]) { IslandIntentLabView() },
            LabItem("island.limits", "灵动岛能力边界", "push-to-start / frequent updates / 系统独占", keywords: ["push", "频繁更新", "边界"]) { IslandLimitsLabView() }
        ]
    )
}

// MARK: - 三态模拟

private struct IslandStatesLabView: View {
    private enum IslandForm: String, CaseIterable {
        case compact = "紧凑"
        case minimal = "极简"
        case expanded = "展开"
    }

    @State private var state: IslandForm = .compact
    @State private var progress: Double = 0.42

    var body: some View {
        DemoPage("灵动岛三态", caption: "尺寸取自官方布局：紧凑 126×37，展开 371×160。真机上由系统绘制，App 只提供内容。") {
            DemoCard("预览") {
                ZStack {
                    LinearGradient(colors: [.indigo, .purple, .black], startPoint: .top, endPoint: .bottom)

                    VStack(spacing: 20) {
                        Text("16:21")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(.white.opacity(0.8))

                        island
                            .animation(.spring(response: 0.45, dampingFraction: 0.8), value: state)

                        Spacer()
                    }
                    .padding(.top, 36)
                }
                .frame(height: 300)
                .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
            }

            DemoCard("切换") {
                Picker("形态", selection: $state) {
                    ForEach(IslandForm.allCases, id: \.self) { item in
                        Text(item.rawValue).tag(item)
                    }
                }
                .pickerStyle(.segmented)
                .onChange(of: state) { _, newValue in
                    labLog("DynamicIsland", newValue.rawValue)
                }

                HStack {
                    Text("进度")
                    Slider(value: $progress, in: 0...1)
                    ValuePill(text: progress.formatted(.percent.precision(.fractionLength(0))))
                }
            }

            DemoCard("尺寸对照") {
                LabInfoRow(title: "紧凑 compact", value: "126 × 37")
                LabInfoRow(title: "极简 minimal", value: "约 37 × 37")
                LabInfoRow(title: "展开 expanded", value: "371 × 160")
            }
        }
    }

    @ViewBuilder
    private var island: some View {
        switch state {
        case .compact:
            HStack(spacing: 10) {
                Image(systemName: "waveform.circle.fill")
                    .font(.system(size: 18))
                    .foregroundStyle(.green)
                Spacer(minLength: 0)
                Text(progress.formatted(.percent.precision(.fractionLength(0))))
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundStyle(.green)
            }
            .padding(.horizontal, 12)
            .frame(width: 126, height: 37)
            .background(Color.black, in: Capsule())

        case .minimal:
            Image(systemName: "waveform.circle.fill")
                .font(.system(size: 22))
                .foregroundStyle(.green)
                .frame(width: 37, height: 37)
                .background(Color.black, in: Capsule())

        case .expanded:
            VStack(spacing: 10) {
                HStack {
                    Image(systemName: "waveform.circle.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(.green)
                    Text("组件渲染中")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white)
                    Spacer()
                    Text(progress.formatted(.percent.precision(.fractionLength(0))))
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(.green)
                }

                ProgressView(value: progress)
                    .tint(.green)

                HStack {
                    Text("ComponentLab")
                        .font(.system(size: 11))
                        .foregroundStyle(.white.opacity(0.6))
                    Spacer()
                    Text("约 2 分钟")
                        .font(.system(size: 11))
                        .foregroundStyle(.white.opacity(0.6))
                }
            }
            .padding(16)
            .frame(width: 300, height: 150)
            .background(Color.black, in: RoundedRectangle(cornerRadius: 44, style: .continuous))
        }
    }
}

// MARK: - 锁屏卡片

private struct LockScreenPreviewLabView: View {
    @State private var progress: Double = 0.68

    var body: some View {
        DemoPage("锁屏实时活动", caption: "锁屏卡片宽度铺满左右边距，背景可用 activityBackgroundTint 着色。") {
            DemoCard("哑机预览") {
                ZStack {
                    LinearGradient(colors: [.black, .blue.opacity(0.55), .black], startPoint: .topLeading, endPoint: .bottomTrailing)

                    VStack(spacing: 16) {
                        Text("16:21")
                            .font(.system(size: 56, weight: .thin, design: .rounded))
                            .foregroundStyle(.white)
                        Text("12月13日 星期日")
                            .font(.footnote)
                            .foregroundStyle(.white.opacity(0.7))

                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Image(systemName: "waveform.circle.fill")
                                    .foregroundStyle(.green)
                                Text("ComponentLab")
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(.white)
                                Spacer()
                                Text(progress.formatted(.percent.precision(.fractionLength(0))))
                                    .font(.subheadline.weight(.bold))
                                    .foregroundStyle(.green)
                            }
                            ProgressView(value: progress)
                                .tint(.green)
                            Text("正在渲染组件…")
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.65))
                        }
                        .padding(14)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))

                        Spacer()
                    }
                    .padding(20)
                    .padding(.top, 20)
                }
                .frame(height: 380)
                .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
            }

            DemoCard("进度") {
                Slider(value: $progress, in: 0...1)
            }
        }
    }
}

// MARK: - 区域解剖

private struct IslandAnatomyLabView: View {
    var body: some View {
        DemoPage("区域解剖", caption: "展开态四个区域，ActivityKit 用 DynamicIsland 的闭包分别填充。") {
            DemoCard("expanded 四区") {
                VStack(spacing: 0) {
                    HStack(spacing: 0) {
                        zone("leading", color: .green)
                        zone("trailing", color: .blue)
                    }
                    .frame(height: 44)
                    zone("center", color: .orange)
                        .frame(height: 40)
                    zone("bottom", color: .purple)
                        .frame(height: 40)
                }
                .padding(10)
                .background(Color.black, in: RoundedRectangle(cornerRadius: 40, style: .continuous))
            }

            DemoCard("对应代码") {
                Text("DynamicIsland {\n  DynamicIslandExpandedRegion(.leading) { … }\n  DynamicIslandExpandedRegion(.trailing) { … }\n  DynamicIslandExpandedRegion(.center) { … }\n  DynamicIslandExpandedRegion(.bottom) { … }\n}")
                    .font(.caption.monospaced())
                    .foregroundStyle(.secondary)
            }
        }
    }

    private func zone(_ name: String, color: Color) -> some View {
        Text(name)
            .font(.caption2.weight(.semibold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(color.opacity(0.45), in: RoundedRectangle(cornerRadius: 10))
            .padding(3)
    }
}
// MARK: - 系统场景库

private struct IslandScenesLabView: View {
    private enum Scenario: String, CaseIterable, Identifiable {
        case call = "来电"
        case timer = "计时"
        case music = "音乐"
        case navi = "导航"
        case charge = "充电"
        case record = "录屏"
        case hotspot = "热点"
        case airdrop = "隔空投送"
        case score = "比分"
        case voice = "录音"

        var id: String { rawValue }

        var symbol: String {
            switch self {
            case .call: return "phone.fill"
            case .timer: return "timer"
            case .music: return "music.note"
            case .navi: return "location.north.fill"
            case .charge: return "bolt.fill"
            case .record: return "record.circle"
            case .hotspot: return "personalhotspot"
            case .airdrop: return "antenna.radiowaves.left.and.right"
            case .score: return "sportscourt.fill"
            case .voice: return "waveform"
            }
        }

        var tint: Color {
            switch self {
            case .call: return .green
            case .timer, .charge: return .orange
            case .music: return .pink
            case .navi: return .blue
            case .record: return .red
            case .hotspot, .airdrop: return .cyan
            case .score: return .yellow
            case .voice: return .purple
            }
        }

        var compactText: String {
            switch self {
            case .call: return "00:12"
            case .timer: return "04:31"
            case .music: return "播放中"
            case .navi: return "200m"
            case .charge: return "80%"
            case .record: return "00:42"
            case .hotspot: return "3 台"
            case .airdrop: return "2 个"
            case .score: return "102-98"
            case .voice: return "00:07"
            }
        }

        var expandedTitle: String {
            switch self {
            case .call: return "微信语音"
            case .timer: return "计时器"
            case .music: return "ComponentLab FM"
            case .navi: return "前往 外滩"
            case .charge: return "正在充电"
            case .record: return "屏幕录制"
            case .hotspot: return "个人热点"
            case .airdrop: return "隔空投送"
            case .score: return "LAL 102 - 98 BOS"
            case .voice: return "语音备忘录"
            }
        }

        var expandedDetail: String {
            switch self {
            case .call: return "iPhone 上的来电会以紧凑形态出现，展开可接听/挂断。"
            case .timer: return "剩余 4 分 31 秒"
            case .music: return "Liquid Glass · 3:24"
            case .navi: return "前方 200 米右转，进入中山东一路"
            case .charge: return "电量 80%，预计 25 分钟充满"
            case .record: return "正在录制屏幕与麦克风"
            case .hotspot: return "已连接 3 台设备"
            case .airdrop: return "正在接收 2 个项目"
            case .score: return "第四节 02:14"
            case .voice: return "正在录音 00:07"
            }
        }
    }

    @State private var scenario: Scenario = .call

    var body: some View {
        DemoPage("系统场景库", caption: "这些形态由系统进程独占（来电、充电、录屏等），第三方 App 无法注册；这里按官方外观做等比模拟。") {
            DemoCard("选择场景") {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(Scenario.allCases) { item in
                            Button {
                                scenario = item
                                labLog("DynamicIsland", item.rawValue)
                            } label: {
                                Label(item.rawValue, systemImage: item.symbol)
                                    .font(.caption)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(
                                        Capsule().fill(scenario == item ? Color.accentColor.opacity(0.2) : Color(.tertiarySystemGroupedBackground))
                                    )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 2)
                }
            }

            DemoCard("紧凑形态", note: "126 × 37") {
                ZStack {
                    wallpaper
                    HStack(spacing: 8) {
                        Image(systemName: scenario.symbol)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(scenario.tint)
                        Text(scenario.compactText)
                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                            .foregroundStyle(scenario.tint)
                    }
                    .padding(.horizontal, 12)
                    .frame(width: 126, height: 37)
                    .background(Color.black, in: Capsule())
                }
                .frame(height: 110)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("展开形态", note: "300 × 150 等比") {
                ZStack {
                    wallpaper
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: scenario.symbol)
                                .foregroundStyle(scenario.tint)
                            Text(scenario.expandedTitle)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(.white)
                            Spacer()
                            Text(scenario.compactText)
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundStyle(scenario.tint)
                        }
                        Text(scenario.expandedDetail)
                            .font(.system(size: 11))
                            .foregroundStyle(.white.opacity(0.65))
                            .fixedSize(horizontal: false, vertical: true)

                        if scenario == .call {
                            HStack(spacing: 40) {
                                Image(systemName: "phone.down.fill")
                                    .padding(10)
                                    .background(Color.red, in: Circle())
                                Image(systemName: "phone.fill")
                                    .padding(10)
                                    .background(Color.green, in: Circle())
                            }
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                        } else {
                            ProgressView(value: 0.55)
                                .tint(scenario.tint)
                        }
                    }
                    .padding(16)
                    .frame(width: 300, height: 150, alignment: .topLeading)
                    .background(Color.black, in: RoundedRectangle(cornerRadius: 40, style: .continuous))
                }
                .frame(height: 190)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("说明") {
                Text("系统独占场景无法被第三方复刻成真实灵动岛，只能像本页这样按外观模拟；App 能真正控制的是 Live Activity（见「灵动岛 · Live Activity」页）。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private var wallpaper: some View {
        LinearGradient(colors: [.indigo.opacity(0.85), .black], startPoint: .top, endPoint: .bottom)
    }
}

// MARK: - 交互按钮

private struct IslandIntentLabView: View {
    var body: some View {
        DemoPage("灵动岛交互按钮", caption: "展开态可以放 Button(intent:)，点击后由 LiveActivityIntent 在后台更新活动，不用打开 App。") {
            DemoCard("按钮布局") {
                ZStack {
                    LinearGradient(colors: [.black, .blue.opacity(0.6)], startPoint: .top, endPoint: .bottom)
                    VStack(spacing: 12) {
                        HStack {
                            Label("实时", systemImage: "waveform.path.ecg")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.cyan)
                            Spacer()
                            Text("72%")
                                .font(.headline.monospacedDigit())
                                .foregroundStyle(.cyan)
                        }
                        ProgressView(value: 0.72).tint(.cyan)
                        HStack(spacing: 12) {
                            Button {} label: {
                                Label("+10%", systemImage: "plus.circle.fill")
                                    .font(.caption.weight(.semibold))
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.cyan)

                            Button {} label: {
                                Label("结束", systemImage: "stop.circle")
                                    .font(.caption.weight(.semibold))
                            }
                            .buttonStyle(.bordered)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding(16)
                    .frame(width: 300, height: 170)
                    .background(Color.black, in: RoundedRectangle(cornerRadius: 40, style: .continuous))
                }
                .frame(height: 210)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("对应代码") {
                Text("struct BumpIntent: LiveActivityIntent {\n  static var title: LocalizedStringResource = \"推进\"\n  func perform() async throws -> some IntentResult {\n    for activity in Activity<LabAttributes>.activities { … }\n    return .result()\n  }\n}\n\nDynamicIslandExpandedRegion(.bottom) {\n  Button(intent: BumpIntent()) { Label(\"+10%\", systemImage: \"plus\") }\n}")
                    .font(.caption2.monospaced())
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

// MARK: - 能力边界

private struct IslandLimitsLabView: View {
    var body: some View {
        DemoPage("灵动岛能力边界", caption: "第三方可用与不可用的清单。") {
            DemoCard("第三方可用") {
                VStack(alignment: .leading, spacing: 6) {
                    Label("Live Activity 三态布局（compact / minimal / expanded）", systemImage: "checkmark.circle.fill")
                    Label("Button(intent:) + LiveActivityIntent 后台交互", systemImage: "checkmark.circle.fill")
                    Label("Activity.pushToStart（iOS 17.2+，需服务端推送）", systemImage: "checkmark.circle.fill")
                    Label("NSSupportsLiveActivitiesFrequentUpdates 高频刷新", systemImage: "checkmark.circle.fill")
                    Label("supplementalActivityFamilies（Apple Watch 智能叠放）", systemImage: "checkmark.circle.fill")
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
            }

            DemoCard("系统独占") {
                VStack(alignment: .leading, spacing: 6) {
                    Label("来电 / 通话中", systemImage: "xmark.circle")
                    Label("充电、低电量", systemImage: "xmark.circle")
                    Label("录屏、热点、隔空投送", systemImage: "xmark.circle")
                    Label("计时器、闹钟、导航（系统 App）", systemImage: "xmark.circle")
                    Label("正在播放（系统媒体会话）", systemImage: "xmark.circle")
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
            }

            DemoCard("限制") {
                Text("同一 App 同时最多 1 个 Live Activity（iOS 16–17）；系统最多同时展示多个 App 的活动，但 minimal 只会显示一个图标。活动最长 8 小时，之后进入锁屏残留 4 小时。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

