//
//  LayoutSection.swift
//  ComponentLab
//
//  布局容器：Stack / Grid / LazyGrid / ViewThatFits / GeometryReader /
//  containerRelativeFrame / safeAreaInset / 滚动行为 / overlay 与层级
//

import SwiftUI

extension Catalog {
    static let layout = LabSection(
        id: "layout",
        title: "布局与容器",
        symbol: "square.grid.2x2",
        summary: "排布类容器与尺寸测量：VStack/HStack/ZStack、Grid、LazyVGrid、ViewThatFits、GeometryReader、安全区、滚动吸附。",
        items: [
            LabItem("layout.stack", "VStack / HStack / ZStack", "对齐 / 间距 / Spacer / layoutPriority", keywords: ["stack", "堆栈"]) { StackLabView() },
            LabItem("layout.grid", "Grid & GridRow", "二维网格 / 跨列 / 单元对齐", keywords: ["grid", "网格"]) { GridLabView() },
            LabItem("layout.lazygrid", "LazyVGrid / LazyHGrid", "adaptive / fixed / flexible 三种列", keywords: ["lazygrid", "lazyhgrid"]) { LazyGridLabView() },
            LabItem("layout.viewthatfits", "ViewThatFits", "按可用宽度自动选布局", keywords: ["viewthatfits", "自适应"]) { ViewThatFitsLabView() },
            LabItem("layout.geometry", "GeometryReader & containerRelativeFrame", "尺寸测量 / 相对容器布局", keywords: ["geometryreader", "测量"]) { GeometryLabView() },
            LabItem("layout.safearea", "safeAreaInset / safeAreaPadding", "底部栏 / 顶部栏 / 内边距", keywords: ["safearea", "安全区"]) { SafeAreaLabView() },
            LabItem("layout.scroll", "ScrollView 行为", "scrollTargetBehavior / scrollPosition / contentMargins", keywords: ["scrollview", "滚动", "吸附"]) { ScrollBehaviorLabView() },
            LabItem("layout.overlay", "overlay / background / zIndex", "层级 / 对齐参考线 / offset / position", keywords: ["overlay", "zindex", "对齐"]) { OverlayLabView() }
        ]
    )
}

// MARK: - Stacks

private struct StackLabView: View {
    var body: some View {
        DemoPage("Stack", caption: "三种堆栈的对齐、间距与优先级。") {
            DemoCard("VStack 对齐", note: "leading / center / trailing") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("leading 对齐").font(.headline)
                    Text("第二行文本")
                    Text("第三行文本")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 6)
            }

            DemoCard("HStack 与 Spacer") {
                HStack(spacing: 8) {
                    Text("左")
                    Spacer(minLength: 8)
                    Text("中")
                        .layoutPriority(1)
                    Spacer(minLength: 8)
                    Text("右")
                }
                .font(.subheadline)
                .padding(.vertical, 4)
            }

            DemoCard("ZStack 叠放", note: "alignment + 偏移") {
                ZStack(alignment: .bottomTrailing) {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(LinearGradient(colors: [.indigo, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 140)
                    Text("ZStack")
                        .font(.title3.weight(.bold))
                        .foregroundStyle(.white)
                        .padding(12)
                }
            }

            DemoCard("Divider 与间距") {
                VStack(alignment: .leading, spacing: 10) {
                    Text("上")
                    Divider()
                    Text("下")
                }
            }
        }
    }
}

// MARK: - Grid

private struct GridLabView: View {
    var body: some View {
        DemoPage("Grid", caption: "二维 Grid + GridRow，支持跨列与单元锚点。") {
            DemoCard("基础网格") {
                Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 8) {
                    GridRow {
                        Text("名称").bold()
                        Text("数量").bold()
                        Text("单价").bold()
                    }
                    Divider()
                    GridRow {
                        Text("苹果")
                        Text("3")
                        Text("¥6")
                    }
                    GridRow {
                        Text("香蕉")
                        Text("5")
                        Text("¥3")
                    }
                }
                .font(.subheadline)
            }

            DemoCard("gridCellColumns 跨列") {
                Grid(horizontalSpacing: 8, verticalSpacing: 8) {
                    GridRow {
                        Color.red.frame(height: 36)
                        Color.orange.frame(height: 36)
                        Color.yellow.frame(height: 36)
                    }
                    GridRow {
                        Color.green.frame(height: 36)
                            .gridCellColumns(2)
                        Color.teal.frame(height: 36)
                    }
                }
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
            }

            DemoCard("gridCellAnchor 单元对齐") {
                Grid(horizontalSpacing: 8, verticalSpacing: 0) {
                    GridRow(alignment: .top) {
                        Text("高个")
                            .frame(height: 60)
                            .gridCellAnchor(.topLeading)
                        Text("底部锚点")
                            .frame(height: 60)
                            .gridCellAnchor(.bottomTrailing)
                    }
                }
                .padding(8)
                .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 10))
            }
        }
    }
}

// MARK: - LazyGrid

private struct LazyGridLabView: View {
    private let colors: [Color] = [.red, .orange, .yellow, .green, .mint, .teal, .cyan, .blue, .indigo, .purple, .pink, .brown]

    var body: some View {
        DemoPage("LazyVGrid", caption: "三种 GridItem 定义方式与 LazyHGrid。") {
            DemoCard("adaptive 自适应", note: "最小宽度 64，自动排列") {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 64), spacing: 8)], spacing: 8) {
                    ForEach(colors.indices, id: \.self) { index in
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .fill(colors[index].gradient)
                            .frame(height: 52)
                    }
                }
            }

            DemoCard("fixed + flexible 混排") {
                LazyVGrid(columns: [
                    GridItem(.fixed(70)),
                    GridItem(.flexible()),
                    GridItem(.flexible(minimum: 40, maximum: 90))
                ], spacing: 8) {
                    ForEach(0..<6, id: \.self) { index in
                        Text("\(index)")
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                            .background(Color(.tertiarySystemGroupedBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    }
                }
            }

            DemoCard("LazyHGrid + 固定行") {
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHGrid(rows: [GridItem(.fixed(60)), GridItem(.fixed(60))], spacing: 8) {
                        ForEach(0..<12, id: \.self) { index in
                            Text("项 \(index)")
                                .frame(width: 80, height: 60)
                                .background(colors[index % colors.count].gradient)
                                .foregroundStyle(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                        }
                    }
                    .padding(.horizontal, 2)
                }
            }
        }
    }
}

// MARK: - ViewThatFits

private struct ViewThatFitsLabView: View {
    @State private var width: Double = 360

    var body: some View {
        DemoPage("ViewThatFits", caption: "拖动滑块改变可用宽度，观察自动切换布局。") {
            DemoCard("三档后备方案") {
                VStack(alignment: .leading, spacing: 12) {
                    ViewThatFits(in: .horizontal) {
                        HStack(spacing: 8) {
                            Label("完整标题", systemImage: "text.alignleft")
                            Spacer()
                            Text("副标题会占很多空间")
                                .foregroundStyle(.secondary)
                        }
                        HStack(spacing: 8) {
                            Image(systemName: "text.alignleft")
                            Text("中等标题")
                        }
                        Image(systemName: "text.alignleft")
                    }
                    .frame(width: width, alignment: .leading)
                    .padding(10)
                    .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 10))

                    Slider(value: $width, in: 60...360)
                    Text("可用宽度 \(Int(width)) pt")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }

            DemoCard("ViewThatFits 内置 Constraints") {
                ViewThatFits {
                    Label("两个元素都在", systemImage: "star")
                    Text("只剩文字")
                }
                .font(.headline)
                .frame(width: 150, alignment: .leading)
            }
        }
    }
}

// MARK: - Geometry

private struct GeometryLabView: View {
    var body: some View {
        DemoPage("GeometryReader", caption: "读取尺寸并做比例布局；containerRelativeFrame 按容器分栏。") {
            DemoCard("尺寸测量") {
                GeometryReader { proxy in
                    ZStack {
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Color.blue.opacity(0.12))
                        VStack(spacing: 4) {
                            Text("width \(Int(proxy.size.width))")
                            Text("height \(Int(proxy.size.height))")
                        }
                        .font(.footnote.monospacedDigit())
                        .foregroundStyle(.blue)
                    }
                }
                .frame(height: 120)
            }

            DemoCard("相对绘制", note: "对角线 + 中心圆") {
                GeometryReader { proxy in
                    let size = proxy.size
                    ZStack {
                        Path { path in
                            path.move(to: .zero)
                            path.addLine(to: CGPoint(x: size.width, y: size.height))
                        }
                        .stroke(Color.purple, lineWidth: 2)

                        Circle()
                            .fill(Color.purple.opacity(0.25))
                            .frame(width: size.width * 0.3)
                    }
                }
                .frame(height: 140)
                .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 10))
            }

            DemoCard("containerRelativeFrame", note: "按容器宽度的 1/3 分栏") {
                HStack(spacing: 8) {
                    ForEach(0..<3, id: \.self) { index in
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .fill([Color.red, Color.green, Color.blue][index].gradient)
                            .containerRelativeFrame(.horizontal, count: 3, span: 1, spacing: 8)
                            .frame(height: 60)
                    }
                }
            }
        }
    }
}

// MARK: - SafeArea

private struct SafeAreaLabView: View {
    var body: some View {
        DemoPage("safeAreaInset", caption: "给子视图额外插入安全区：底部工具栏、顶部提示条。") {
            DemoCard("底部插入 safeAreaInset(edge: .bottom)") {
                VStack(spacing: 6) {
                    ForEach(1...6, id: \.self) { index in
                        Text("列表内容 \(index)")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(8)
                            .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 8))
                    }
                }
                .safeAreaInset(edge: .bottom) {
                    HStack {
                        Label("已选 3 项", systemImage: "checkmark.circle")
                        Spacer()
                        Button("完成") { labLog("safeAreaInset", "底部栏完成") }
                            .buttonStyle(.borderedProminent)
                    }
                    .padding(10)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .padding(.horizontal, 2)
                }
            }

            DemoCard("顶部插入 safeAreaInset(edge: .top)") {
                Text("这段文字上方会出现一条提示栏")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(8)
                    .safeAreaInset(edge: .top, spacing: 6) {
                        Label("限时活动", systemImage: "gift")
                            .font(.footnote)
                            .frame(maxWidth: .infinity)
                            .padding(6)
                            .background(Color.yellow.opacity(0.3), in: Capsule())
                    }
            }

            DemoCard("safeAreaPadding") {
                Text("给内容加安全区内边距")
                    .frame(maxWidth: .infinity)
                    .safeAreaPadding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 10))
            }
        }
    }
}

// MARK: - Scroll behavior

private struct ScrollCard: Identifiable {
    let id: Int
    var color: Color {
        [Color.red, .orange, .yellow, .green, .teal, .blue, .indigo, .purple][id % 8]
    }
}

private struct ScrollBehaviorLabView: View {
    private let cards = (0..<20).map { ScrollCard(id: $0) }
    @State private var selectedID: Int?
    @State private var offsetY: CGFloat = 0

    var body: some View {
        DemoPage("ScrollView", caption: "视图对齐吸附、位置绑定、隐藏指示器、内容边距。") {
            DemoCard("viewAligned 吸附", note: "横向卡片，松手吸附到整卡") {
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: 12) {
                        ForEach(cards) { card in
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(card.color.gradient)
                                .frame(width: 200, height: 110)
                                .overlay(Text("卡片 \(card.id)").font(.headline).foregroundStyle(.white))
                                .id(card.id)
                        }
                    }
                    .scrollTargetLayout()
                }
                .contentMargins(.horizontal, 4, for: .scrollContent)
                .scrollTargetBehavior(.viewAligned)
                .scrollPosition(id: $selectedID)
                .frame(height: 120)

                Text("当前吸附卡片：\(selectedID.map(String.init) ?? "—")")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            DemoCard("scrollIndicators + scrollClipDisabled") {
                ScrollView(.horizontal, showsIndicators: true) {
                    HStack(spacing: 10) {
                        ForEach(0..<8, id: \.self) { index in
                            Text("\(index)")
                                .frame(width: 56, height: 56)
                                .background(Color.accentColor.opacity(0.15), in: Circle())
                        }
                    }
                    .padding(.vertical, 4)
                }
                .scrollIndicators(.visible)
                .scrollClipDisabled()
                .frame(height: 70)
            }

            DemoCard("滚动位置读取", note: "iOS 17 onScrollGeometryChange") {
                ScrollView {
                    VStack(spacing: 8) {
                        ForEach(0..<12, id: \.self) { index in
                            Text("第 \(index) 行")
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(8)
                                .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 8))
                        }
                    }
                }
                .frame(height: 160)
                .onScrollGeometryChange(for: CGFloat.self) { geometry in
                    geometry.contentOffset.y
                } action: { _, newValue in
                    offsetY = newValue
                }
                Text("contentOffset.y = \(Int(offsetY))")
                    .font(.footnote.monospacedDigit())
                    .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - Overlay

private struct OverlayLabView: View {
    var body: some View {
        DemoPage("overlay", caption: "overlay / background / offset / position / zIndex 的层级与对齐。") {
            DemoCard("overlay 覆盖层") {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(Color.teal.gradient)
                    .frame(height: 120)
                    .overlay(alignment: .topLeading) {
                        Text("overlay(.topLeading)")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.white)
                            .padding(8)
                    }
                    .overlay(alignment: .bottomTrailing) {
                        Image(systemName: "hand.tap.fill")
                            .font(.title2)
                            .foregroundStyle(.white.opacity(0.9))
                            .padding(10)
                    }
            }

            DemoCard("background 背景层") {
                Text("background 在内容下方")
                    .padding(20)
                    .background(
                        LinearGradient(colors: [.pink.opacity(0.35), .orange.opacity(0.35)], startPoint: .leading, endPoint: .trailing)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    )
            }

            DemoCard("offset / position / zIndex") {
                ZStack {
                    Circle()
                        .fill(Color.blue.opacity(0.5))
                        .frame(width: 70)
                        .offset(x: -50, y: -20)
                    Circle()
                        .fill(Color.green.opacity(0.5))
                        .frame(width: 70)
                        .position(x: 180, y: 60)
                    Circle()
                        .fill(Color.red.opacity(0.6))
                        .frame(width: 70)
                        .zIndex(1)
                }
                .frame(height: 140)
                .frame(maxWidth: .infinity)
                .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 10))
            }

            DemoCard("alignmentGuide 自定义对齐线") {
                HStack(alignment: .firstTextBaseline, spacing: 12) {
                    Text("大字号")
                        .font(.largeTitle)
                    Text("小字号")
                        .font(.caption)
                    Text("基线对齐")
                        .font(.body)
                }
            }
        }
    }
}
