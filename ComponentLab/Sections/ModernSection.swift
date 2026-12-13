//
//  ModernSection.swift
//  ComponentLab
//
//  iOS 14–18 的现代 SwiftUI 组件：新 Tab API、zoom 转场、滚动过渡、
//  visualEffect、TextRenderer、geometryGroup、AnyLayout、自定义 Layout、
//  containerRelativeShape、TipKit、ImageRenderer、PasteButton、Table。
//

import SwiftUI
import UIKit
import TipKit

extension Catalog {
    static let modern = LabSection(
        id: "modern",
        title: "现代 SwiftUI · iOS 16–18",
        symbol: "sparkle.magnifyingglass",
        summary: "按引入版本组织的现代组件：Tab(18)、zoom(18)、scrollTransition(17)、TextRenderer(18)、自定义 Layout(16)、TipKit(17) 等。",
        items: [
            LabItem("modern.tab", "Tab · 新标签 API", "iOS 18 Tab / sidebarAdaptable", keywords: ["tab", "标签"]) { ModernTabLabView() },
            LabItem("modern.zoom", "zoom 转场", "iOS 18 matchedTransitionSource + navigationTransition", keywords: ["zoom", "转场"]) { ZoomTransitionLabView() },
            LabItem("modern.scrolltransition", "scrollTransition", "iOS 17 滚动过程中的逐项变换", keywords: ["滚动动画", "scrolltransition"]) { ScrollTransitionLabView() },
            LabItem("modern.visualeffect", "visualEffect", "iOS 17 基于几何信息的实时效果", keywords: ["visualeffect", "几何"]) { VisualEffectLabView() },
            LabItem("modern.textrenderer", "TextRenderer", "iOS 18 自定义逐行/逐段文本绘制", keywords: ["文本渲染", "textrenderer"]) { TextRendererLabView() },
            LabItem("modern.geometrygroup", "geometryGroup", "iOS 17 隔离几何变化，避免整页重算", keywords: ["geometry", "性能"]) { GeometryGroupLabView() },
            LabItem("modern.anylayout", "AnyLayout", "iOS 16 运行期切换布局容器", keywords: ["anylayout", "布局"]) { AnyLayoutLabView() },
            LabItem("modern.customlayout", "自定义 Layout", "iOS 16 Layout 协议 + FlowLayout", keywords: ["layout协议", "流式布局"]) { CustomLayoutLabView() },
            LabItem("modern.containershape", "ContainerRelativeShape", "iOS 14 随容器圆角自适应", keywords: ["容器形状"]) { ContainerShapeLabView() },
            LabItem("modern.tipkit", "TipKit", "iOS 17 Tip / popoverTip / TipView", keywords: ["提示", "tipkit"]) { TipKitLabView() },
            LabItem("modern.render", "ImageRenderer & PasteButton", "iOS 16 视图转图片 / 系统粘贴按钮", keywords: ["imagerenderer", "pastebutton"]) { RenderPasteLabView() },
            LabItem("modern.canvasview", "Canvas & GraphicsContext", "Already covered", keywords: ["canvas"]) { ModernCanvasAliasView() },
            LabItem("modern.table", "Table（iPad）", "iOS 16 多列表格，iPhone 上不呈现", keywords: ["table", "表格"]) { TableLabView() },
            LabItem("modern.symbols18", "Symbol 动效扩展", "iOS 18 wiggle / rotate / breathe", keywords: ["wiggle", "breathe"]) { Symbol18LabView() }
        ]
    )
}

// MARK: - Tab (iOS 18)

private struct ModernTabLabView: View {
    @State private var selection = 1

    var body: some View {
        DemoPage("Tab", caption: "iOS 18 的 Tab 值类型 API，可配合 sidebarAdaptable 在 iPad 上变侧边栏。") {
            DemoCard("Tab 值 + 选择绑定") {
                TabView(selection: $selection) {
                    Tab("首页", systemImage: "house", value: 1) {
                        Text("首页内容").frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                    Tab("发现", systemImage: "safari", value: 2) {
                        Text("发现内容").frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                    Tab("我的", systemImage: "person.crop.circle", value: 3) {
                        Text("我的内容").frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
                .frame(height: 300)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                LabInfoRow(title: "当前", value: "\(selection)")
            }

            DemoCard("sidebarAdaptable", note: "iPad / Mac 上自动切换侧边栏") {
                Text(".tabViewStyle(.sidebarAdaptable) 让同一份 Tab 代码在 iPad 上呈现为侧边栏，在 iPhone 上仍是标签栏。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - Zoom transition (iOS 18)

private struct ZoomTransitionLabView: View {
    @Namespace private var namespace
    @State private var showDetail = false

    var body: some View {
        DemoPage("zoom 转场", caption: "matchedTransitionSource 标记来源，navigationTransition(.zoom) 指定目标。") {
            DemoCard("卡片放大转场") {
                NavigationLink {
                    ZStack {
                        LinearGradient(colors: [.indigo, .pink], startPoint: .top, endPoint: .bottom)
                            .ignoresSafeArea()
                        Text("详情")
                            .font(.largeTitle.weight(.bold))
                            .foregroundStyle(.white)
                    }
                    .navigationTransition(.zoom(sourceID: "card", in: namespace))
                } label: {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(LinearGradient(colors: [.indigo, .pink], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 130)
                        .overlay(Text("点我放大").font(.headline).foregroundStyle(.white))
                        .matchedTransitionSource(id: "card", in: namespace)
                }
            }

            DemoCard("说明") {
                Text("iOS 18 起可用。sourceID 在两处保持一致，系统会插值位置与尺寸。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - scrollTransition (iOS 17)

private struct ScrollTransitionLabView: View {
    var body: some View {
        DemoPage("scrollTransition", caption: "滚动时按相位（phase）逐项改变缩放、透明度与旋转。") {
            DemoCard("横向卡片") {
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: 14) {
                        ForEach(0..<12, id: \.self) { index in
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(Color(hue: Double(index) / 12, saturation: 0.7, brightness: 0.95).gradient)
                                .frame(width: 150, height: 190)
                                .overlay(
                                    Text("\(index)")
                                        .font(.system(size: 44, weight: .heavy, design: .rounded))
                                        .foregroundStyle(.white.opacity(0.9))
                                )
                                .scrollTransition(.interactive, axis: .horizontal) { content, phase in
                                    content
                                        .scaleEffect(phase.isIdentity ? 1 : 0.82)
                                        .opacity(phase.isIdentity ? 1 : 0.45)
                                        .rotation3DEffect(.degrees(phase.value * 18), axis: (x: 0, y: 1, z: 0))
                                }
                        }
                    }
                    .scrollTargetLayout()
                    .padding(.horizontal, 4)
                }
                .frame(height: 210)
                .scrollTargetBehavior(.viewAligned)
            }
        }
    }
}

// MARK: - visualEffect (iOS 17)

private struct VisualEffectLabView: View {
    var body: some View {
        DemoPage("visualEffect", caption: "读取子视图在坐标系中的几何信息，实时驱动效果。") {
            DemoCard("随滚动倾斜") {
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(0..<10, id: \.self) { index in
                            VisualRow(index: index)
                        }
                    }
                    .padding(.vertical, 8)
                }
                .frame(height: 320)
            }

            DemoCard("说明") {
                Text("visualEffect 的闭包在布局阶段执行，适合做滚动视差、倾斜、模糊等几何相关效果。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

private struct VisualRow: View {
    let index: Int

    var body: some View {
        RoundedRectangle(cornerRadius: 14, style: .continuous)
            .fill(Color.blue.opacity(0.18))
            .frame(height: 64)
            .overlay {
                Text("第 \(index) 行").font(.subheadline)
            }
            .visualEffect { content, proxy in
                content
                    .rotation3DEffect(
                        .degrees(Self.tilt(proxy)),
                        axis: (x: 1, y: 0, z: 0),
                        perspective: 0.6
                    )
                    .opacity(Self.opacity(proxy))
            }
    }

    private static func distance(_ proxy: GeometryProxy) -> Double {
        let rowMid = proxy.frame(in: .scrollView).midY
        let box = proxy.bounds(of: .scrollView) ?? CGRect.zero
        return Double(rowMid - box.midY)
    }

    private static func tilt(_ proxy: GeometryProxy) -> Double {
        distance(proxy) / -40
    }

    private static func opacity(_ proxy: GeometryProxy) -> Double {
        let ratio = abs(distance(proxy)) / 600
        return 1 - min(ratio, 0.6)
    }
}

// MARK: - TextRenderer (iOS 18)

private struct HaloRenderer: TextRenderer {
    func draw(layout: Text.Layout, in context: inout GraphicsContext) {
        for line in layout {
            for run in line {
                var glow = context
                glow.addFilter(.blur(radius: 6))
                glow.opacity = 0.65
                glow.draw(run)

                var sharp = context
                sharp.opacity = 1
                sharp.draw(run)
            }
        }
    }
}

private struct TextRendererLabView: View {
    var body: some View {
        DemoPage("TextRenderer", caption: "接管 Text 的绘制：这里给每个 run 先画一层模糊光晕，再画原字。") {
            DemoCard("光晕文字") {
                Text("ComponentLab")
                    .font(.system(size: 44, weight: .black, design: .rounded))
                    .foregroundStyle(.cyan)
                    .textRenderer(HaloRenderer())
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(Color.black, in: RoundedRectangle(cornerRadius: 14))
            }

            DemoCard("逐行逐段") {
                Text("TextRenderer 提供 Text.Layout，可遍历 line 与 run，按段落做不同滤镜、位移或颜色。")
                    .font(.callout)
                    .textRenderer(HaloRenderer())
                    .foregroundStyle(.purple)
            }
        }
    }
}

// MARK: - geometryGroup (iOS 17)

private struct GeometryGroupLabView: View {
    @State private var expanded = false

    var body: some View {
        DemoPage("geometryGroup", caption: "把会变化的几何量隔离在一个组里，避免父视图整棵重算。") {
            DemoCard("隔离动画几何") {
                VStack(spacing: 12) {
                    Text(expanded ? "放大状态" : "原始状态")
                        .font(.headline)
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(Color.orange.gradient)
                        .frame(width: expanded ? 220 : 120, height: expanded ? 120 : 60)
                        .geometryGroup()
                    Text("外层布局不随内部尺寸抖动")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                    Button("切换") {
                        withAnimation(.spring(duration: 0.45)) { expanded.toggle() }
                    }
                    .buttonStyle(.bordered)
                }
                .frame(maxWidth: .infinity)
            }
        }
    }
}

// MARK: - AnyLayout (iOS 16)

private struct AnyLayoutLabView: View {
    @State private var horizontal = true

    var body: some View {
        DemoPage("AnyLayout", caption: "同一份内容，运行期在 HStackLayout 与 VStackLayout 之间切换。") {
            DemoCard("布局切换") {
                let layout = horizontal ? AnyLayout(HStackLayout(spacing: 12)) : AnyLayout(VStackLayout(spacing: 12))
                layout {
                    ForEach(0..<4, id: \.self) { index in
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(Color.teal.opacity(0.65))
                            .frame(height: 50)
                            .frame(maxWidth: .infinity)
                            .overlay(Text("\(index + 1)").foregroundStyle(.white))
                    }
                }
                .animation(.spring(duration: 0.4), value: horizontal)

                Button(horizontal ? "改成竖排" : "改成横排") {
                    horizontal.toggle()
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity)
            }
        }
    }
}

// MARK: - Custom Layout (iOS 16)

private struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        var rowWidth: CGFloat = 0
        var totalHeight: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if rowWidth + size.width > maxWidth, rowWidth > 0 {
                totalHeight += rowHeight + spacing
                rowWidth = 0
                rowHeight = 0
            }
            rowWidth += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
        totalHeight += rowHeight
        return CGSize(width: maxWidth == .infinity ? rowWidth : maxWidth, height: totalHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var point = CGPoint(x: bounds.minX, y: bounds.minY)
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if point.x + size.width > bounds.maxX, point.x > bounds.minX {
                point.x = bounds.minX
                point.y += rowHeight + spacing
                rowHeight = 0
            }
            subview.place(at: point, anchor: .topLeading, proposal: ProposedViewSize(size))
            point.x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}

private struct CustomLayoutLabView: View {
    private let tags = ["SwiftUI", "UIKit", "ActivityKit", "WidgetKit", "Charts", "MapKit", "AVKit", "WebKit", "Core Graphics", "TipKit", "App Intents", "Foundation Models"]

    var body: some View {
        DemoPage("自定义 Layout", caption: "实现 Layout 协议的流式布局，标签自动换行。") {
            DemoCard("FlowLayout") {
                FlowLayout(spacing: 8) {
                    ForEach(tags, id: \.self) { tag in
                        Text(tag)
                            .font(.footnote.weight(.medium))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(Color.accentColor.opacity(0.14), in: Capsule())
                    }
                }
                .padding(10)
                .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
            }
        }
    }
}

// MARK: - Container relative shape

private struct ContainerShapeLabView: View {
    var body: some View {
        DemoPage("ContainerRelativeShape", caption: "形状跟随外层容器的圆角，常用于小组件与卡片内嵌内容。") {
            DemoCard("随容器圆角") {
                HStack(spacing: 12) {
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .fill(Color.indigo.gradient)
                        .frame(width: 110, height: 110)
                        .overlay(
                            ContainerRelativeShape()
                                .inset(by: 10)
                                .fill(.white.opacity(0.35))
                        )

                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(Color.orange.gradient)
                        .frame(width: 110, height: 110)
                        .overlay(
                            ContainerRelativeShape()
                                .inset(by: 10)
                                .fill(.white.opacity(0.35))
                        )
                }
            }
        }
    }
}

// MARK: - TipKit

private struct LibraryTip: Tip {
    var title: Text {
        Text("试试事件日志")
    }

    var message: Text? {
        Text("每次交互都会记录在这里，用来确认组件真的响应了。")
    }

    var image: Image? {
        Image(systemName: "list.bullet.rectangle.portrait")
    }
}

private struct TipKitLabView: View {
    private let tip = LibraryTip()

    var body: some View {
        DemoPage("TipKit", caption: "系统级提示气泡；首次展示后按规则失效。") {
            DemoCard("popoverTip") {
                HStack {
                    Text("日志按钮在右上角").font(.subheadline)
                    Spacer()
                    EventLogToolbarButton()
                        .popoverTip(tip)
                }
            }

            DemoCard("TipView 内联") {
                TipView(tip) { action in
                    labLog("TipKit", "点击了 tip 动作 \(String(describing: action.id))")
                }
            }

            DemoCard("控制") {
                Button("重置所有提示") {
                    try? Tips.resetDatastore()
                    labLog("TipKit", "resetDatastore")
                }
                .buttonStyle(.bordered)
            }
        }
        .task {
            try? Tips.configure([.displayFrequency(.immediate)])
        }
    }
}

// MARK: - ImageRenderer + PasteButton

private struct RenderPasteLabView: View {
    @State private var rendered: UIImage?
    @State private var pastedText = "—"

    private var sampleCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("ComponentLab").font(.title2.weight(.bold))
            Text("由 ImageRenderer 渲染").font(.caption).foregroundStyle(.secondary)
            HStack(spacing: 6) {
                ForEach([Color.blue, .purple, .pink], id: \.self) { color in
                    Circle().fill(color.gradient).frame(width: 22, height: 22)
                }
            }
        }
        .padding(20)
        .background(Color(.secondarySystemBackground))
    }

    var body: some View {
        DemoPage("ImageRenderer & PasteButton", caption: "把任意 SwiftUI 视图渲染成位图；读取系统剪贴板用 PasteButton 更合规。") {
            DemoCard("ImageRenderer") {
                VStack(alignment: .leading, spacing: 10) {
                    sampleCard
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                    if let rendered {
                        Image(uiImage: rendered)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 100)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }

                    Button("渲染成图片") {
                        let renderer = ImageRenderer(content: sampleCard)
                        renderer.scale = 3
                        rendered = renderer.uiImage
                        labLog("ImageRenderer", "渲染 \(rendered?.size.debugDescription ?? "-")")
                    }
                    .buttonStyle(.borderedProminent)
                }
            }

            DemoCard("PasteButton") {
                VStack(alignment: .leading, spacing: 8) {
                    PasteButton(payloadType: String.self) { strings in
                        pastedText = strings.first ?? "（空）"
                        labLog("PasteButton", "粘贴：\(pastedText)")
                    }
                    LabInfoRow(title: "粘贴结果", value: pastedText)
                }
            }
        }
    }
}

// MARK: - Canvas alias（保持目录完整性）

private struct ModernCanvasAliasView: View {
    var body: some View {
        DemoPage("Canvas 补充", caption: "Canvas 的绘制入口已在「绘制与图形」章节；这里补充 symbol 解析与滤镜。") {
            DemoCard("resolveSymbol") {
                Canvas { context, size in
                    if let symbol = context.resolveSymbol(id: "star") {
                        context.draw(symbol, at: CGPoint(x: size.width / 2, y: size.height / 2))
                    }
                } symbols: {
                    Image(systemName: "star.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(.yellow)
                        .tag("star")
                }
                .frame(height: 150)
            }
        }
    }
}

// MARK: - Table (iPad)

private struct LabRow: Identifiable {
    let id = UUID()
    let name: String
    let kind: String
    let since: String
}

private struct TableLabView: View {
    private let rows: [LabRow] = [
        LabRow(name: "Button", kind: "控件", since: "iOS 13"),
        LabRow(name: "MeshGradient", kind: "绘制", since: "iOS 18"),
        LabRow(name: "glassEffect", kind: "材质", since: "iOS 26"),
        LabRow(name: "reorderable", kind: "容器", since: "iOS 27")
    ]

    var body: some View {
        DemoPage("Table", caption: "多列可排序表格，iPad 上呈现完整表格；iPhone 上不可用（系统限制）。") {
            DemoCard("TableColumn") {
                Table(rows) {
                    TableColumn("组件") { row in
                        Text(row.name)
                    }
                    TableColumn("类别", value: \.kind)
                    TableColumn("引入版本", value: \.since)
                }
                .frame(height: 240)
            }

            DemoCard("说明") {
                Text("Table 在 iOS 上仅 iPadOS 提供完整交互；iPhone 请用 List。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - Symbol effects iOS 18

private struct Symbol18LabView: View {
    @State private var animate = true

    var body: some View {
        DemoPage("Symbol 动效（iOS 18）", caption: "wiggle / rotate / breathe 三个 18 才有的持续动效。") {
            DemoCard("持续动效") {
                HStack(spacing: 28) {
                    Image(systemName: "bell.fill")
                        .font(.system(size: 36))
                        .symbolEffect(.wiggle, options: .repeating, isActive: animate)
                    Image(systemName: "arrow.trianglehead.2.clockwise.rotate.90")
                        .font(.system(size: 36))
                        .symbolEffect(.rotate, options: .repeating, isActive: animate)
                    Image(systemName: "heart.fill")
                        .font(.system(size: 36))
                        .symbolEffect(.breathe, options: .repeating, isActive: animate)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
            }

            DemoCard("开关") {
                Toggle("播放", isOn: $animate)
            }
        }
    }
}
