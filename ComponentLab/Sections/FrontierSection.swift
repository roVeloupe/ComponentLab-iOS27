//
//  FrontierSection.swift
//  ComponentLab
//
//  前沿：iOS 26 起的 Liquid Glass 玻璃材质与玻璃按钮。
//  整个文件由 `#if compiler(>=6.2)` 包裹（Swift 6.2 = Xcode 26 起），
//  旧版 Xcode 直接跳过这部分，工程仍可编译。
//

#if compiler(>=6.2)
import SwiftUI

extension Catalog {
    static let frontier = LabSection(
        id: "frontier",
        title: "前沿 · iOS 26/27",
        symbol: "sparkles",
        summary: "iOS 26/27 的新设计语言：玻璃材质、GlassEffectContainer、玻璃按钮、标签栏底部配件、搜索栏收起、玻璃转场。",
        items: [
            LabItem("frontier.glass", "Liquid Glass", "glassEffect / GlassEffectContainer / glassEffectID", keywords: ["玻璃", "liquid glass", "glasseffect"]) { GlassLabView() },
            LabItem("frontier.glassbutton", "玻璃按钮", "buttonStyle(.glass) / .glassProminent", keywords: ["玻璃按钮", "glassbutton"]) { GlassButtonLabView() },
            LabItem("frontier.tabbottom", "标签栏底部配件", "tabViewBottomAccessory（iOS 26）", keywords: ["tabview", "bottomaccessory", "迷你播放器"]) { TabBottomAccessoryLabView() },
            LabItem("frontier.searchmin", "搜索栏自动收起", "searchToolbarBehavior(.minimize)（iOS 26）", keywords: ["search", "minimize", "搜索"]) { SearchMinimizeLabView() },
            LabItem("frontier.morph", "玻璃转场", "glassEffectTransition(.materialize)（iOS 26）", keywords: ["glass", "transition", "materialize"]) { GlassMorphLabView() }
        ]
    )
}

// MARK: - Glass

private struct GlassLabView: View {
    var body: some View {
        DemoPage("Liquid Glass", caption: "iOS 26 引入的玻璃材质；低于 iOS 26 的系统会显示占位说明。") {
            if #available(iOS 26.0, *) {
                GlassContent()
            } else {
                ContentUnavailableView {
                    Label("需要 iOS 26 或更高版本", systemImage: "sparkles")
                } description: {
                    Text("当前系统不支持 Liquid Glass API。")
                }
            }
        }
    }
}

@available(iOS 26.0, *)
private struct GlassContent: View {
    @Namespace private var namespace
    @State private var spread = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            DemoCard("基础玻璃", note: "glassEffect(.regular, in: .rect(cornerRadius: 20))") {
                ZStack {
                    LinearGradient(colors: [.pink, .purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                    Text("玻璃卡片")
                        .font(.headline)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 16)
                        .glassEffect(.regular, in: .rect(cornerRadius: 20))
                }
                .frame(height: 150)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("着色与交互", note: ".regular.tint(_:) / .interactive()") {
                ZStack {
                    LinearGradient(colors: [.mint, .teal], startPoint: .leading, endPoint: .trailing)
                    HStack(spacing: 12) {
                        Text("Tint")
                            .padding(12)
                            .glassEffect(.regular.tint(.orange), in: .capsule)
                        Text("Interactive")
                            .padding(12)
                            .glassEffect(.regular.interactive(), in: .capsule)
                    }
                }
                .frame(height: 120)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("GlassEffectContainer", note: "容器内多个玻璃元素可以合并与分离") {
                ZStack {
                    LinearGradient(colors: [.indigo, .blue], startPoint: .top, endPoint: .bottom)
                    GlassEffectContainer(spacing: 18) {
                        HStack(spacing: spread ? 40 : 8) {
                            Image(systemName: "heart.fill")
                                .font(.title2)
                                .padding(14)
                                .glassEffect()
                                .glassEffectID("heart", in: namespace)
                            Image(systemName: "star.fill")
                                .font(.title2)
                                .padding(14)
                                .glassEffect()
                                .glassEffectID("star", in: namespace)
                            Image(systemName: "bolt.fill")
                                .font(.title2)
                                .padding(14)
                                .glassEffect()
                                .glassEffectID("bolt", in: namespace)
                        }
                        .foregroundStyle(.white)
                    }
                }
                .frame(height: 150)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

                Button(spread ? "收拢" : "散开") {
                    withAnimation(.spring(duration: 0.5, bounce: 0.3)) {
                        spread.toggle()
                    }
                }
                .buttonStyle(.bordered)
                .frame(maxWidth: .infinity)
            }

            DemoCard("说明") {
                Text("玻璃效果由系统按背景内容实时计算，截图/录屏下会退化为半透明材质。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - Glass buttons

private struct GlassButtonLabView: View {
    var body: some View {
        DemoPage("玻璃按钮", caption: "iOS 26 的 .glass / .glassProminent 按钮样式。") {
            if #available(iOS 26.0, *) {
                GlassButtonContent()
            } else {
                ContentUnavailableView {
                    Label("需要 iOS 26 或更高版本", systemImage: "capsule")
                } description: {
                    Text("当前系统不支持玻璃按钮样式。")
                }
            }
        }
    }
}

@available(iOS 26.0, *)
private struct GlassButtonContent: View {
    @State private var count = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            DemoCard("样式") {
                ZStack {
                    LinearGradient(colors: [.orange, .pink, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
                    VStack(spacing: 14) {
                        Button {
                            count += 1
                        } label: {
                            Label("玻璃按钮", systemImage: "sparkles")
                                .padding(.horizontal, 8)
                        }
                        .buttonStyle(.glass)

                        Button {
                            count += 1
                        } label: {
                            Label("强调玻璃按钮", systemImage: "bolt.fill")
                                .padding(.horizontal, 8)
                        }
                        .buttonStyle(.glassProminent)
                    }
                }
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("状态") {
                LabInfoRow(title: "点击次数", value: "\(count)")
            }
        }
    }
}

// MARK: - TabView bottom accessory

private struct TabBottomAccessoryLabView: View {
    var body: some View {
        DemoPage("tabViewBottomAccessory", caption: "iOS 26 起标签栏上方可以挂一个常驻配件（迷你播放器、下载进度等）。") {
            if #available(iOS 26.0, *) {
                TabBottomAccessoryContent()
            } else {
                ContentUnavailableView("需要 iOS 26", systemImage: "rectangle.bottomthird.inset.filled")
            }
        }
    }
}

@available(iOS 26.0, *)
private struct TabBottomAccessoryContent: View {
    @State private var playing = true

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            DemoCard("迷你播放器", note: "挂在 TabView 上，切换标签时保持存在") {
                TabView {
                    Tab("首页", systemImage: "house") {
                        ScrollView {
                            VStack(spacing: 8) {
                                ForEach(0..<12, id: \.self) { index in
                                    Text("内容 \(index)")
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(12)
                                        .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 10))
                                }
                            }
                            .padding()
                        }
                    }
                    Tab("资料库", systemImage: "square.stack") {
                        Text("资料库").frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
                .tabViewBottomAccessory {
                    HStack(spacing: 10) {
                        RoundedRectangle(cornerRadius: 6, style: .continuous)
                            .fill(LinearGradient(colors: [.pink, .orange], startPoint: .top, endPoint: .bottom))
                            .frame(width: 28, height: 28)
                            .overlay(Image(systemName: "music.note").font(.caption2).foregroundStyle(.white))
                        Text("ComponentLab FM")
                            .font(.caption.weight(.semibold))
                        Spacer()
                        Button {
                            playing.toggle()
                            labLog("tabViewBottomAccessory", playing ? "play" : "pause")
                        } label: {
                            Image(systemName: playing ? "pause.fill" : "play.fill")
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 12)
                }
                .frame(height: 360)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
        }
    }
}

// MARK: - Search minimize

private struct SearchMinimizeLabView: View {
    @State private var query = ""

    var body: some View {
        DemoPage("searchToolbarBehavior(.minimize)", caption: "iOS 26 起搜索栏可以随滚动收起成图标，向上滚动再展开。") {
            if #available(iOS 26.0, *) {
                NavigationStack {
                    List(0..<30, id: \.self) { index in
                        Text("第 \(index) 行")
                    }
                    .navigationTitle("搜索收起")
                    .searchable(text: $query, prompt: "搜索")
                    .searchToolbarBehavior(.minimize)
                }
                .frame(height: 380)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            } else {
                ContentUnavailableView("需要 iOS 26", systemImage: "magnifyingglass")
            }
        }
    }
}

// MARK: - Glass morph

private struct GlassMorphLabView: View {
    var body: some View {
        DemoPage("glassEffectTransition", caption: "玻璃元素出现/消失时的材质化转场。") {
            if #available(iOS 26.0, *) {
                GlassMorphContent()
            } else {
                ContentUnavailableView("需要 iOS 26", systemImage: "circle.dashed")
            }
        }
    }
}

@available(iOS 26.0, *)
private struct GlassMorphContent: View {
    @State private var show = true
    @Namespace private var namespace

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            DemoCard("materialize") {
                ZStack {
                    LinearGradient(colors: [.teal, .blue, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing)

                    GlassEffectContainer(spacing: 20) {
                        if show {
                            HStack(spacing: 14) {
                                Image(systemName: "drop.fill")
                                    .font(.title2)
                                    .padding(16)
                                    .glassEffect(.regular.tint(.cyan), in: .circle)
                                    .glassEffectID("drop", in: namespace)
                                Text("玻璃转场")
                                    .font(.headline)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 12)
                                    .glassEffect()
                                    .glassEffectID("label", in: namespace)
                            }
                            .foregroundStyle(.white)
                            .glassEffectTransition(.materialize)
                        }
                    }
                }
                .frame(height: 180)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

                Button(show ? "收起" : "出现") {
                    withAnimation(.spring(duration: 0.5, bounce: 0.25)) { show.toggle() }
                }
                .buttonStyle(.bordered)
                .frame(maxWidth: .infinity)
            }
        }
    }
}

#endif
