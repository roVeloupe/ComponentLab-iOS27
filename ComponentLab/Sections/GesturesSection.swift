//
//  GesturesSection.swift
//  ComponentLab
//
//  手势：点击 / 长按 / 拖拽 / 捏合 / 旋转 / 组合手势 / 悬停
//

import SwiftUI

extension Catalog {
    static let gestures = LabSection(
        id: "gestures",
        title: "手势",
        symbol: "hand.tap",
        summary: "从单击、长按到多手势组合与指针悬停的全部交互方式。",
        items: [
            LabItem("gestures.tap", "Tap / SpatialTap", "单击 / 双击 / 点击坐标", keywords: ["点击", "tap"]) { TapGestureLabView() },
            LabItem("gestures.longpress", "LongPress", "长按触发 / 按住进度", keywords: ["长按", "longpress"]) { LongPressLabView() },
            LabItem("gestures.drag", "Drag", "GestureState / 实时位移 / 回弹", keywords: ["拖拽", "drag"]) { DragGestureLabView() },
            LabItem("gestures.transform", "Magnify & Rotate", "捏合缩放 / 旋转 / 同时进行", keywords: ["缩放", "旋转", "magnify"]) { TransformGestureLabView() },
            LabItem("gestures.composition", "手势组合", "simultaneous / sequenced / exclusive", keywords: ["组合手势", "simultaneous"]) { CompositionGestureLabView() },
            LabItem("gestures.hover", "Hover & hoverEffect", "指针悬停 / 高亮效果（iPad/触控板）", keywords: ["悬停", "hover"]) { HoverLabView() }
        ]
    )
}

// MARK: - Tap

private struct TapGestureLabView: View {
    @State private var singleCount = 0
    @State private var doubleCount = 0
    @State private var lastPoint = CGPoint.zero

    var body: some View {
        DemoPage("Tap", caption: "单击、双击与带坐标的空间点击。") {
            DemoCard("单击 / 双击") {
                VStack(spacing: 10) {
                    Text("单击这里")
                        .frame(maxWidth: .infinity)
                        .frame(height: 70)
                        .background(Color.blue.opacity(0.15), in: RoundedRectangle(cornerRadius: 12))
                        .onTapGesture(count: 1) {
                            singleCount += 1
                        }
                    Text("双击这里（不会触发单击计数）")
                        .frame(maxWidth: .infinity)
                        .frame(height: 70)
                        .background(Color.orange.opacity(0.18), in: RoundedRectangle(cornerRadius: 12))
                        .onTapGesture(count: 2) {
                            doubleCount += 1
                        }
                }
                .font(.subheadline)
            }

            DemoCard("SpatialTapGesture 坐标") {
                GeometryReader { _ in
                    ZStack(alignment: .topLeading) {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.purple.opacity(0.14))
                        Circle()
                            .fill(Color.purple)
                            .frame(width: 16, height: 16)
                            .position(lastPoint == .zero ? CGPoint(x: 24, y: 24) : lastPoint)
                    }
                }
                .frame(height: 150)
                .gesture(
                    SpatialTapGesture()
                        .onEnded { value in
                            lastPoint = value.location
                            labLog("SpatialTap", String(format: "x=%.0f y=%.0f", value.location.x, value.location.y))
                        }
                )
            }

            DemoCard("计数") {
                LabInfoRow(title: "单击", value: "\(singleCount)")
                LabInfoRow(title: "双击", value: "\(doubleCount)")
                LabInfoRow(title: "最后坐标", value: String(format: "%.0f, %.0f", lastPoint.x, lastPoint.y))
            }
        }
    }
}

// MARK: - Long press

private struct LongPressLabView: View {
    @State private var triggered = 0
    @GestureState private var pressing = false

    var body: some View {
        DemoPage("LongPressGesture", caption: "长按时长、按住状态与触发次数。") {
            DemoCard("minimumDuration") {
                Text("按住 0.8 秒")
                    .font(.subheadline)
                    .frame(maxWidth: .infinity)
                    .frame(height: 80)
                    .background(
                        (pressing ? Color.green.opacity(0.3) : Color.secondary.opacity(0.12)),
                        in: RoundedRectangle(cornerRadius: 12)
                    )
                    .scaleEffect(pressing ? 0.97 : 1)
                    .gesture(
                        LongPressGesture(minimumDuration: 0.8)
                            .updating($pressing) { value, state, _ in
                                state = value
                            }
                            .onEnded { _ in
                                triggered += 1
                                labLog("LongPress", "触发第 \(triggered) 次")
                            }
                    )
            }

            DemoCard("长按 + 拖动阈值", note: "maximumDistance: 10") {
                Text("手指移动超过 10pt 就取消")
                    .font(.footnote)
                    .frame(maxWidth: .infinity)
                    .frame(height: 70)
                    .background(Color.indigo.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                    .gesture(
                        LongPressGesture(minimumDuration: 0.5, maximumDistance: 10)
                            .onEnded { _ in
                                labLog("LongPress", "0.5s / 10pt 触发")
                            }
                    )
            }

            DemoCard("状态") {
                LabInfoRow(title: "按住中", value: pressing ? "是" : "否")
                LabInfoRow(title: "触发次数", value: "\(triggered)")
            }
        }
    }
}

// MARK: - Drag

private struct DragGestureLabView: View {
    @GestureState private var dragOffset: CGSize = .zero
    @State private var committed = CGSize.zero

    var body: some View {
        DemoPage("DragGesture", caption: "GestureState 让位移在松手后自动归零，committed 用于保留结果。") {
            DemoCard("拖动方块") {
                ZStack(alignment: .topLeading) {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.secondary.opacity(0.1))

                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Color.blue.gradient)
                        .frame(width: 76, height: 76)
                        .offset(
                            x: committed.width + dragOffset.width,
                            y: committed.height + dragOffset.height
                        )
                        .gesture(
                            DragGesture()
                                .updating($dragOffset) { value, state, _ in
                                    state = value.translation
                                }
                                .onEnded { value in
                                    committed.width += value.translation.width
                                    committed.height += value.translation.height
                                    labLog("DragGesture", String(format: "translation %.0f, %.0f", value.translation.width, value.translation.height))
                                }
                        )
                }
                .frame(height: 220)
                .clipped()
            }

            DemoCard("操作") {
                LabInfoRow(title: "已提交位移", value: String(format: "%.0f, %.0f", committed.width, committed.height))
                Button("复位") {
                    withAnimation(.spring) {
                        committed = .zero
                    }
                }
                .buttonStyle(.bordered)
            }
        }
    }
}

// MARK: - Transform gestures

private struct TransformGestureLabView: View {
    @State private var scale: CGFloat = 1
    @State private var angle: Angle = .zero
    @GestureState private var liveScale: CGFloat = 1
    @GestureState private var liveAngle: Angle = .zero

    var body: some View {
        DemoPage("Magnify & Rotate", caption: "捏合缩放、双指旋转，以及两者同时进行。") {
            DemoCard("各自独立") {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(LinearGradient(colors: [.pink, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(width: 130, height: 130)
                    .scaleEffect(scale * liveScale)
                    .rotationEffect(angle + liveAngle)
                    .gesture(
                        MagnifyGesture()
                            .updating($liveScale) { value, state, _ in
                                state = value.magnification
                            }
                            .onEnded { value in
                                scale = max(0.5, min(3, scale * value.magnification))
                                labLog("MagnifyGesture", String(format: "magnification %.2f", value.magnification))
                            }
                    )
                    .simultaneousGesture(
                        RotateGesture()
                            .updating($liveAngle) { value, state, _ in
                                state = value.rotation
                            }
                            .onEnded { value in
                                angle += value.rotation
                                labLog("RotateGesture", "rotation \(value.rotation.degrees)")
                            }
                    )
                    .frame(maxWidth: .infinity)
                    .frame(height: 220)
            }

            DemoCard("状态") {
                LabInfoRow(title: "缩放", value: String(format: "%.2f×", scale))
                LabInfoRow(title: "角度", value: String(format: "%.0f°", angle.degrees))
                Button("复位") {
                    withAnimation(.spring) {
                        scale = 1
                        angle = .zero
                    }
                }
                .buttonStyle(.bordered)
            }
        }
    }
}

// MARK: - Composition

private struct CompositionGestureLabView: View {
    @State private var log = "—"
    @GestureState private var tapHeld = false

    var body: some View {
        DemoPage("手势组合", caption: "simultaneously / sequenced / exclusively 三种组合方式。") {
            DemoCard("SimultaneousGesture") {
                Circle()
                    .fill(tapHeld ? Color.orange : Color.teal)
                    .frame(width: 90, height: 90)
                    .scaleEffect(tapHeld ? 1.15 : 1)
                    .gesture(
                        LongPressGesture(minimumDuration: 0.2)
                            .updating($tapHeld) { value, state, _ in
                                state = value
                            }
                            .simultaneously(with: TapGesture().onEnded {
                                log = "同时识别：长按 + 点击"
                                labLog("Gesture", log)
                            })
                    )
                    .frame(maxWidth: .infinity)
            }

            DemoCard("SequenceGesture", note: "先长按，再拖动") {
                Text("长按后拖动")
                    .frame(maxWidth: .infinity)
                    .frame(height: 80)
                    .background(Color.indigo.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                    .gesture(
                        LongPressGesture(minimumDuration: 0.3)
                            .sequenced(before: DragGesture(minimumDistance: 10))
                            .onEnded { value in
                                switch value {
                                case .first(true):
                                    log = "只完成了长按"
                                case .second(true, let drag):
                                    log = "长按 + 拖动 \(Int(drag?.translation.width ?? 0)) pt"
                                default:
                                    log = "未完成"
                                }
                                labLog("Gesture", log)
                            }
                    )
            }

            DemoCard("ExclusiveGesture", note: "优先双击，其次单击") {
                Text("双击或单击")
                    .frame(maxWidth: .infinity)
                    .frame(height: 80)
                    .background(Color.pink.opacity(0.15), in: RoundedRectangle(cornerRadius: 12))
                    .gesture(
                        TapGesture(count: 2)
                            .exclusively(before: TapGesture(count: 1))
                            .onEnded { value in
                                switch value {
                                case .first():
                                    log = "双击"
                                case .second():
                                    log = "单击"
                                }
                            }
                    )
            }

            DemoCard("结果") {
                LabInfoRow(title: "识别结果", value: log)
            }
        }
    }
}

// MARK: - Hover

private struct HoverLabView: View {
    @State private var hovering = false
    @State private var hoverCount = 0

    var body: some View {
        DemoPage("Hover", caption: "在 iPad 上接鼠标/触控板时可用，iPhone 上不会有反应。") {
            DemoCard("onHover") {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(hovering ? Color.accentColor.opacity(0.3) : Color.secondary.opacity(0.12))
                    .frame(height: 100)
                    .overlay(
                        Text(hovering ? "指针进入" : "把指针移过来")
                            .font(.headline)
                    )
                    .onHover { inside in
                        hovering = inside
                        if inside {
                            hoverCount += 1
                        }
                    }
            }

            DemoCard("hoverEffect") {
                HStack(spacing: 14) {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.mint)
                        .frame(width: 90, height: 70)
                        .hoverEffect(.highlight)
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.cyan)
                        .frame(width: 90, height: 70)
                        .hoverEffect(.lift)
                }
                .frame(maxWidth: .infinity)
            }

            DemoCard("状态") {
                LabInfoRow(title: "悬停中", value: hovering ? "是" : "否")
                LabInfoRow(title: "进入次数", value: "\(hoverCount)")
            }
        }
    }
}
