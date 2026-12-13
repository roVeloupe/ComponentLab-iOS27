//
//  iOS26Section.swift
//  ComponentLab
//
//  iOS 26 专属：ConcentricRectangle、backgroundExtensionEffect、scrollEdgeEffectStyle、
//  tabBarMinimizeBehavior、ToolbarSpacer、SwiftUI WebView、RichTextEditor、Chart3D。
//
//  编译期由 `#if compiler(>=6.2)` 控制（Xcode 26 起），运行期再按 iOS 26 判断。
//

#if compiler(>=6.2)
import SwiftUI
import WebKit
import Charts

extension Catalog {
    static let ios26 = LabSection(
        id: "ios26",
        title: "iOS 26 专属",
        symbol: "circle.hexagongrid",
        summary: "随 Liquid Glass 一起到来的新组件：同心圆角、背景延伸、滚动边缘效果、工具栏最小化、SwiftUI WebView、富文本编辑器、3D 图表。",
        items: [
            LabItem("ios26.concentric", "ConcentricRectangle", "同心圆角形状，随容器自动对齐", keywords: ["同心圆角", "concentricrectangle"]) { ConcentricLabView() },
            LabItem("ios26.background", "backgroundExtensionEffect", "内容延伸到安全区外并模糊", keywords: ["背景延伸", "backgroundextensioneffect"]) { BackgroundExtensionLabView() },
            LabItem("ios26.scrolledge", "scrollEdgeEffectStyle", "滚动边缘的硬/软过渡", keywords: ["滚动边缘", "scrolledge"]) { ScrollEdgeLabView() },
            LabItem("ios26.tabbar", "tabBarMinimizeBehavior", "滚动时收起标签栏", keywords: ["标签栏", "minimize"]) { TabBarMinimizeLabView() },
            LabItem("ios26.toolbarspacer", "ToolbarSpacer", "工具栏弹性/固定间隔", keywords: ["工具栏", "toolbarspacer"]) { ToolbarSpacerLabView() },
            LabItem("ios26.webview", "WebView（SwiftUI）", "WebKit 的原生 SwiftUI 网页视图", keywords: ["webview", "webkit"]) { NativeWebLabView() },
            LabItem("ios26.richtext", "富文本 TextEditor", "iOS 26 的 TextEditor 支持 AttributedString", keywords: ["富文本", "attributedstring"]) { RichTextLabView() },
            LabItem("ios26.chart3d", "Chart3D", "三维图表", keywords: ["3d图表", "chart3d"]) { Chart3DLabView() }
        ]
    )
}

// MARK: - ConcentricRectangle

private struct ConcentricLabView: View {
    var body: some View {
        DemoPage("ConcentricRectangle", caption: "iOS 26 新形状：内层圆角与外层容器保持同心，适合嵌套卡片。") {
            if #available(iOS 26.0, *) {
                VStack(alignment: .leading, spacing: 16) {
                    DemoCard("嵌套同心") {
                        RoundedRectangle(cornerRadius: 28, style: .continuous)
                            .fill(Color.indigo.gradient)
                            .frame(height: 180)
                            .overlay {
                                ConcentricRectangle(corners: .concentric, isUniform: true)
                                    .fill(Color.white.opacity(0.28))
                                    .padding(12)
                                    .overlay {
                                        Text("ConcentricRectangle")
                                            .font(.headline)
                                            .foregroundStyle(Color.white)
                                    }
                            }
                            .containerShape(.rect(cornerRadius: 28))
                    }

                    DemoCard("说明") {
                        Text("同心圆角解决了「内层圆角看起来比外层更方」的问题：系统按容器圆角与间距推导内层半径。")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
            } else {
                ContentUnavailableView("需要 iOS 26", systemImage: "square.on.square.dashed")
            }
        }
    }
}

// MARK: - backgroundExtensionEffect

private struct BackgroundExtensionLabView: View {
    var body: some View {
        DemoPage("backgroundExtensionEffect", caption: "让背景图延伸进安全区，并在边缘做模糊过渡。") {
            if #available(iOS 26.0, *) {
                DemoCard("延伸背景") {
                    VStack(spacing: 0) {
                        Rectangle()
                            .fill(LinearGradient(colors: [.pink, .purple, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .frame(height: 160)
                            .backgroundExtensionEffect()

                        Text("图片会延伸到状态栏与两侧，边缘自动柔化。")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .padding(12)
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
            } else {
                ContentUnavailableView("需要 iOS 26", systemImage: "rectangle.inset.filled")
            }
        }
    }
}

// MARK: - scrollEdgeEffectStyle

private struct ScrollEdgeLabView: View {
    var body: some View {
        DemoPage("scrollEdgeEffectStyle", caption: "控制内容滚到导航栏/工具栏下方时的边缘处理样式。") {
            if #available(iOS 26.0, *) {
                DemoCard("soft / hard") {
                    ScrollView {
                        VStack(spacing: 8) {
                            ForEach(0..<30, id: \.self) { index in
                                Text("第 \(index) 行内容")
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(10)
                                    .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 8))
                            }
                        }
                        .padding(.horizontal, 12)
                    }
                    .frame(height: 260)
                    .scrollEdgeEffectStyle(.soft, for: .top)
                    .scrollEdgeEffectStyle(.soft, for: .bottom)
                }
            } else {
                ContentUnavailableView("需要 iOS 26", systemImage: "rectangle.topthird.inset.filled")
            }
        }
    }
}

// MARK: - tabBarMinimizeBehavior

private struct TabBarMinimizeLabView: View {
    var body: some View {
        DemoPage("tabBarMinimizeBehavior", caption: "向下滚动时自动收起标签栏，向上滚动再展开。") {
            if #available(iOS 26.0, *) {
                TabView {
                    Tab("列表", systemImage: "list.bullet") {
                        ScrollView {
                            VStack(spacing: 8) {
                                ForEach(0..<40, id: \.self) { index in
                                    Text("项目 \(index)")
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(12)
                                        .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 8))
                                }
                            }
                            .padding()
                        }
                    }
                    Tab("设置", systemImage: "gear") {
                        Text("设置页")
                    }
                }
                .tabBarMinimizeBehavior(.onScrollDown)
                .frame(height: 380)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            } else {
                ContentUnavailableView("需要 iOS 26", systemImage: "rectangle.bottomthird.inset.filled")
            }
        }
    }
}

// MARK: - ToolbarSpacer

private struct ToolbarSpacerLabView: View {
    var body: some View {
        DemoPage("ToolbarSpacer", caption: "在工具栏里插入固定或弹性间隔，替代 Spacer 的旧写法。") {
            if #available(iOS 26.0, *) {
                DemoCard("底部工具栏") {
                    Text("观察底部工具栏：分享与更多被弹性间隔推到两边。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .toolbar {
                    ToolbarItem(placement: .bottomBar) {
                        Button {} label: { Image(systemName: "square.and.arrow.up") }
                    }
                    ToolbarSpacer(.flexible)
                    ToolbarItem(placement: .bottomBar) {
                        Button {} label: { Image(systemName: "ellipsis.circle") }
                    }
                }
            } else {
                ContentUnavailableView("需要 iOS 26", systemImage: "rectangle.split.3x1")
            }
        }
    }
}

// MARK: - WebView

private struct NativeWebLabView: View {
    var body: some View {
        DemoPage("WebView", caption: "iOS 26 起 WebKit 提供 SwiftUI 原生 WebView，不再需要 UIViewRepresentable。") {
            if #available(iOS 26.0, *) {
                DemoCard("加载网页") {
                    WebView(url: URL(string: "https://www.apple.com/cn/")!)
                        .frame(height: 300)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
            } else {
                ContentUnavailableView("需要 iOS 26", systemImage: "safari")
            }
        }
    }
}

// MARK: - RichTextEditor

private struct RichTextLabView: View {
    @State private var text = AttributedString("把这段文字改成粗体、变色试试。")

    var body: some View {
        DemoPage("富文本 TextEditor", caption: "iOS 26 起 TextEditor 绑定 AttributedString 即为富文本编辑器，支持粗体/斜体/下划线/颜色/链接。") {
            if #available(iOS 26.0, *) {
                DemoCard("AttributedString 编辑") {
                    TextEditor(text: $text)
                        .frame(minHeight: 160)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                DemoCard("内容预览") {
                    Text(text)
                        .font(.footnote)
                }
            } else {
                ContentUnavailableView("需要 iOS 26", systemImage: "textformat")
            }
        }
    }
}

// MARK: - Chart3D

private struct Chart3DLabView: View {
    var body: some View {
        DemoPage("Chart3D", caption: "iOS 26 的三维图表，可拖动旋转查看。") {
            if #available(iOS 26.0, *) {
                DemoCard("三维曲面") {
                    SurfaceChart()
                        .frame(height: 300)
                }
                DemoCard("三维散点") {
                    PointChart()
                        .frame(height: 300)
                }
            } else {
                ContentUnavailableView("需要 iOS 26", systemImage: "cube.transparent")
            }
        }
    }
}

@available(iOS 26.0, *)
private struct SurfaceChart: View {
    var body: some View {
        Chart3D {
            SurfacePlot(x: "x", y: "y", z: "z") { x, z in
                sin(2 * x) * cos(2 * z)
            }
        }
        .chartXScale(domain: -2...2)
        .chartYScale(domain: -1...1)
        .chartZScale(domain: -2...2)
    }
}

@available(iOS 26.0, *)
private struct PointChart: View {
    private struct Sample: Identifiable {
        let id: Int
        let x: Double
        let y: Double
        let z: Double
    }

    private let samples: [Sample] = [
        Sample(id: 0, x: 1, y: 1, z: 2),
        Sample(id: 1, x: 2, y: 1, z: 5),
        Sample(id: 2, x: 3, y: 1, z: 3),
        Sample(id: 3, x: 1, y: 2, z: 6),
        Sample(id: 4, x: 2, y: 2, z: 1),
        Sample(id: 5, x: 3, y: 2, z: 4)
    ]

    var body: some View {
        Chart3D(samples) { sample in
            PointMark(
                x: .value("X", sample.x),
                y: .value("Y", sample.y),
                z: .value("Z", sample.z)
            )
        }
    }
}
#endif
