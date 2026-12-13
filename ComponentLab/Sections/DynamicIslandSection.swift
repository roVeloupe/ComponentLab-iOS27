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
        summary: "按官方尺寸模拟 compact / minimal / expanded 三态与锁屏卡片；真实形态由 ActivityKit 在系统层绘制。",
        items: [
            LabItem("island.states", "灵动岛三态模拟", "compact 126×37 / minimal / expanded 371×160", keywords: ["灵动岛", "dynamic island", "compact", "expanded"]) { IslandStatesLabView() },
            LabItem("island.lockscreen", "锁屏实时活动卡片", "LockScreenLiveView 布局与配色", keywords: ["锁屏", "lockscreen", "live activity"]) { LockScreenPreviewLabView() },
            LabItem("island.anatomy", "区域解剖", "leading / trailing / center / bottom", keywords: ["anatomy", "区域"]) { IslandAnatomyLabView() }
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
