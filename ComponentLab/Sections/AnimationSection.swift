//
//  AnimationSection.swift
//  ComponentLab
//
//  动画：基础隐式动画 / 弹簧 / phaseAnimator / keyframeAnimator /
//  matchedGeometryEffect / contentTransition
//

import SwiftUI

extension Catalog {
    static let animation = LabSection(
        id: "animation",
        title: "动画",
        symbol: "waveform.path",
        summary: "从 withAnimation 到分段动画与关键帧动画的完整谱系。",
        items: [
            LabItem("animation.basic", "基础动画", "withAnimation / animation(_:value:) / transition", keywords: ["动画", "withanimation", "transition"]) { BasicAnimationLabView() },
            LabItem("animation.spring", "弹簧与曲线", "spring / easeInOut / repeatForever / delay", keywords: ["弹簧", "spring", "曲线"]) { SpringAnimationLabView() },
            LabItem("animation.phase", "PhaseAnimator", "分段循环 / 触发器", keywords: ["phaseanimator", "分段"]) { PhaseLabView() },
            LabItem("animation.keyframe", "KeyframeAnimator", "关键帧轨道 / 弹跳", keywords: ["keyframe", "关键帧"]) { KeyframeLabView() },
            LabItem("animation.matched", "matchedGeometryEffect", "共享元素转场 / 布局切换", keywords: ["matchedgeometry", "共享元素"]) { MatchedGeometryLabView() },
            LabItem("animation.content", "contentTransition", "数字滚动 / 符号替换 / 文本过渡", keywords: ["数字滚动", "contenttransition"]) { ContentTransitionLabView() }
        ]
    )
}

// MARK: - Basic

private struct BasicAnimationLabView: View {
    @State private var expanded = false
    @State private var showBanner = true

    var body: some View {
        DemoPage("基础动画", caption: "隐式动画与过渡。") {
            DemoCard("withAnimation") {
                VStack(alignment: .leading, spacing: 12) {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(Color.blue.gradient)
                        .frame(height: expanded ? 160 : 60)
                        .overlay(
                            Text(expanded ? "放大" : "缩小")
                                .font(.headline)
                                .foregroundStyle(.white)
                        )
                    Button("切换尺寸") {
                        withAnimation(.easeInOut(duration: 0.4)) {
                            expanded.toggle()
                        }
                    }
                    .buttonStyle(.bordered)
                }
            }

            DemoCard("animation(_:value:)") {
                HStack(spacing: 14) {
                    Circle()
                        .fill(Color.orange)
                        .frame(width: 44, height: 44)
                        .offset(x: expanded ? 120 : 0, y: 0)
                        .animation(.spring(duration: 0.6, bounce: 0.4), value: expanded)
                    Spacer()
                }
                .frame(height: 60)
            }

            DemoCard("transition") {
                VStack(alignment: .leading, spacing: 12) {
                    if showBanner {
                        Label("这条横幅会以 .slide + .opacity 进出", systemImage: "megaphone")
                            .font(.footnote)
                            .padding(10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.green.opacity(0.18), in: RoundedRectangle(cornerRadius: 10))
                            .transition(.move(edge: .top).combined(with: .opacity))
                    }
                    Button(showBanner ? "隐藏横幅" : "显示横幅") {
                        withAnimation(.easeInOut) {
                            showBanner.toggle()
                        }
                    }
                    .buttonStyle(.bordered)
                }
            }
        }
    }
}

// MARK: - Spring

private struct SpringAnimationLabView: View {
    @State private var moved = false
    @State private var pulse = false

    var body: some View {
        DemoPage("弹簧与曲线", caption: "不同 Animation 曲线的观感差异。") {
            DemoCard("spring") {
                Circle()
                    .fill(Color.purple.gradient)
                    .frame(width: 46, height: 46)
                    .offset(x: moved ? 110 : 0)
                    .animation(.spring(response: 0.5, dampingFraction: 0.5, blendDuration: 0), value: moved)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            DemoCard("bouncy / smooth / snappy") {
                HStack(spacing: 12) {
                    Capsule().fill(Color.blue.gradient)
                        .frame(width: moved ? 70 : 34, height: 34)
                        .animation(.bouncy(duration: 0.5), value: moved)
                    Capsule().fill(Color.teal.gradient)
                        .frame(width: moved ? 70 : 34, height: 34)
                        .animation(.smooth(duration: 0.5), value: moved)
                    Capsule().fill(Color.pink.gradient)
                        .frame(width: moved ? 70 : 34, height: 34)
                        .animation(.snappy(duration: 0.5), value: moved)
                }
            }

            DemoCard("repeatForever + delay") {
                HStack(spacing: 20) {
                    Image(systemName: "arrow.triangle.2.circlepath")
                        .font(.title)
                        .rotationEffect(.degrees(pulse ? 360 : 0))
                        .animation(
                            .linear(duration: 1.4).repeatForever(autoreverses: false),
                            value: pulse
                        )
                    Image(systemName: "bell.fill")
                        .font(.title)
                        .foregroundStyle(.orange)
                        .scaleEffect(pulse ? 1.2 : 1)
                        .animation(.easeInOut(duration: 0.5).repeatForever().delay(0.2), value: pulse)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }

            Button("切换全部") {
                moved.toggle()
                pulse.toggle()
            }
            .buttonStyle(.borderedProminent)
            .frame(maxWidth: .infinity)
        }
        .onAppear { pulse = true }
    }
}

// MARK: - Phase

private struct PhaseLabView: View {
    @State private var trigger = 0

    var body: some View {
        DemoPage("PhaseAnimator", caption: "按阶段循环，可绑定触发器一次性播放。") {
            DemoCard("无限循环阶段") {
                PhaseAnimator([false, true]) { phase in
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(phase ? Color.orange.gradient : Color.blue.gradient)
                        .frame(width: phase ? 170 : 90, height: phase ? 110 : 60)
                        .overlay(
                            Image(systemName: phase ? "sun.max.fill" : "moon.fill")
                                .font(.title2)
                                .foregroundStyle(.white)
                        )
                } animation: { phase in
                    phase ? .spring(duration: 0.6, bounce: 0.3) : .easeInOut(duration: 0.6)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 140)
            }

            DemoCard("trigger 触发一次") {
                PhaseAnimator(Phase.allCases, trigger: trigger) { phase in
                    Text(phase.label)
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(phase.color.gradient, in: Capsule())
                        .scaleEffect(phase.scale)
                } animation: { phase in
                    phase.animation
                }
                .frame(maxWidth: .infinity)
                .frame(height: 90)

                Button("播放一轮") { trigger += 1 }
                    .buttonStyle(.bordered)
                    .frame(maxWidth: .infinity)
            }
        }
    }

    private enum Phase: CaseIterable {
        case idle
        case big
        case small

        var label: String {
            switch self {
            case .idle: return "待机"
            case .big: return "放大"
            case .small: return "缩小"
            }
        }

        var color: Color {
            switch self {
            case .idle: return .blue
            case .big: return .pink
            case .small: return .teal
            }
        }

        var scale: Double {
            switch self {
            case .idle: return 1
            case .big: return 1.25
            case .small: return 0.9
            }
        }

        var animation: Animation {
            switch self {
            case .idle: return .easeInOut(duration: 0.2)
            case .big: return .spring(duration: 0.3, bounce: 0.5)
            case .small: return .easeInOut(duration: 0.25)
            }
        }
    }
}

// MARK: - Keyframe

private struct KeyframeLabView: View {
    private struct BounceValues {
        var scale: Double = 1
        var y: Double = 0
        var rotation: Double = 0
    }

    @State private var trigger = 0

    var body: some View {
        DemoPage("KeyframeAnimator", caption: "用多条关键帧轨道组合出弹跳、位移与旋转。") {
            DemoCard("弹跳小球") {
                Circle()
                    .fill(Color.red.gradient)
                    .frame(width: 70, height: 70)
                    .frame(maxWidth: .infinity)
                    .frame(height: 160)
                    .keyframeAnimator(initialValue: BounceValues(), trigger: trigger) { content, values in
                        content
                            .scaleEffect(values.scale)
                            .offset(y: values.y)
                            .rotationEffect(.degrees(values.rotation))
                    } keyframes: { _ in
                    KeyframeTrack(\.scale) {
                        CubicKeyframe(1.25, duration: 0.16)
                        SpringKeyframe(1.0, duration: 0.4, spring: .bouncy)
                    }
                    KeyframeTrack(\.y) {
                        MoveKeyframe(-90)
                        SpringKeyframe(0, duration: 0.55, spring: .bouncy)
                    }
                    KeyframeTrack(\.rotation) {
                        CubicKeyframe(180, duration: 0.5)
                        CubicKeyframe(360, duration: 0.2)
                    }
                }

                Button("再来一次") { trigger += 1 }
                    .buttonStyle(.borderedProminent)
                    .frame(maxWidth: .infinity)
            }
        }
    }
}

// MARK: - Matched geometry

private struct MatchedGeometryLabView: View {
    @Namespace private var namespace
    @State private var isExpanded = false

    var body: some View {
        DemoPage("matchedGeometryEffect", caption: "同一个元素在两个布局之间平滑迁移。") {
            DemoCard("网格 ↔ 详情") {
                ZStack {
                    if isExpanded {
                        VStack(alignment: .leading, spacing: 10) {
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .fill(Color.indigo.gradient)
                                .frame(height: 200)
                                .matchedGeometryEffect(id: "card", in: namespace)
                                .overlay(
                                    Text("详情视图")
                                        .font(.title3.weight(.bold))
                                        .foregroundStyle(.white)
                                )
                            Text("点下方按钮收起，卡片会缩回网格位置。")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    } else {
                        HStack(spacing: 12) {
                            ForEach(0..<3, id: \.self) { index in
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(index == 0 ? Color.indigo.gradient : Color.secondary.opacity(0.25).gradient)
                                    .frame(height: 80)
                                    .matchedGeometryEffect(id: index == 0 ? "card" : "other\(index)", in: namespace)
                            }
                        }
                    }
                }
                .padding(.vertical, 6)

                Button(isExpanded ? "收起" : "展开第一张") {
                    withAnimation(.spring(duration: 0.5, bounce: 0.25)) {
                        isExpanded.toggle()
                    }
                }
                .buttonStyle(.bordered)
                .frame(maxWidth: .infinity)
            }
        }
    }
}

// MARK: - Content transition

private struct ContentTransitionLabView: View {
    @State private var count = 1024
    @State private var symbolIndex = 0

    private let symbols = ["cloud.sun.fill", "sun.max.fill", "cloud.rain.fill"]

    var body: some View {
        DemoPage("contentTransition", caption: "内容替换时的数字滚动与符号切换动画。") {
            DemoCard("数字滚动 numericText") {
                VStack(spacing: 14) {
                    Text("\(count)")
                        .font(.system(size: 46, weight: .bold, design: .rounded))
                        .monospacedDigit()
                        .contentTransition(.numericText(value: Double(count)))
                    HStack {
                        Button("-100") {
                            withAnimation(.snappy) { count -= 100 }
                        }
                        .buttonStyle(.bordered)
                        Button("+100") {
                            withAnimation(.snappy) { count += 100 }
                        }
                        .buttonStyle(.bordered)
                        Button("随机") {
                            withAnimation(.bouncy) { count = Int.random(in: 0...9999) }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
                .frame(maxWidth: .infinity)
            }

            DemoCard("符号替换 symbolEffect(.replace)") {
                HStack(spacing: 18) {
                    Image(systemName: symbols[symbolIndex])
                        .font(.system(size: 48))
                        .foregroundStyle(.blue)
                        .contentTransition(.symbolEffect(.replace))
                    Button("切换天气") {
                        withAnimation {
                            symbolIndex = (symbolIndex + 1) % symbols.count
                        }
                    }
                    .buttonStyle(.bordered)
                }
            }

            DemoCard("文本过渡") {
                Text("当前计数：\(count)")
                    .font(.headline)
                    .contentTransition(.numericText())
                    .animation(.default, value: count)
            }
        }
    }
}
