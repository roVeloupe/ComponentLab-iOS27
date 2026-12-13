//
//  iOS27InventorySection.swift
//  ComponentLab
//
//  始终参与编译的 iOS 27 资料页：即使当前 SDK 不是 27，也能在 App 里查到
//  iOS 27 新增/变更的组件清单、版本矩阵，以及 Liquid Glass 26→27 的差异。
//

import SwiftUI

extension Catalog {
    static let ios27Inventory = LabSection(
        id: "ios27.inventory",
        title: "iOS 27 清单 · 版本矩阵",
        symbol: "list.bullet.rectangle.portrait",
        summary: "按系统版本整理组件来源；iOS 27 变更逐条列出，并标注哪些需要 Xcode 27 才能编译运行。",
        items: [
            LabItem("ios27.matrix", "组件版本矩阵", "iOS 13 → iOS 27 的组件来源对照", keywords: ["版本", "矩阵", "since"]) { VersionMatrixLabView() },
            LabItem("ios27.api", "iOS 27 变更清单", "2027 releases 的 SwiftUI 新增面", keywords: ["ios27", "清单"]) { IOS27ListLabView() },
            LabItem("ios27.glass", "Liquid Glass 26 / 27", "两代材质的差异与选用", keywords: ["liquid glass", "材质"]) { GlassVersionLabView() }
        ]
    )
}

// MARK: - 版本矩阵

private struct VersionMatrixLabView: View {
    private struct Row: Identifiable {
        let id = UUID()
        let version: String
        let highlight: String
        let items: String
    }

    private let rows: [Row] = [
        Row(version: "iOS 13", highlight: "SwiftUI 元年", items: "Text / Image / Button / List / Form / NavigationView / TabView / Toggle / Slider / Stepper / Picker / DatePicker / ColorPicker / Sheet / Alert / ActionSheet / GeometryReader / ScrollView / VStack / HStack / ZStack / Spacer / Divider / Group / Shape / Path / DragGesture / TapGesture / Animation / BindableObject"),
        Row(version: "iOS 14", highlight: "网格与小组件", items: "LazyVGrid / LazyHGrid / LazyVStack / LazyHStack / GridItem / Map / ProgressView / Gauge / OutlineGroup / DisclosureGroup / Label / Link / Menu / Toolbar / matchedGeometryEffect / ContainerRelativeShape / WidgetKit / App Clips"),
        Row(version: "iOS 15", highlight: "并发与材质", items: "AsyncImage / .task / .refreshable / .material / .foregroundStyle / .background(.thinMaterial) / listRowSeparator / swipeActions / badge / searchable / focused / TextFormatting / AttributedString / Charts 预览"),
        Row(version: "iOS 16", highlight: "布局与图表", items: "NavigationStack / NavigationPath / Grid / Layout 协议 / AnyLayout / ViewThatFits / Charts / Table（iPad）/ ShareLink / PasteButton / ImageRenderer / Gauge / MultiDatePicker / .scrollDismissesKeyboard / Transferable / Live Activity / Dynamic Island"),
        Row(version: "iOS 17", highlight: "观察与动效", items: "@Observable / scrollTransition / visualEffect / geometryGroup / ScrollViewReader 增强 / .scrollPosition / ContentUnavailableView / TipKit / .symbolEffect / PhaseAnimator / KeyframeAnimator / .animation(completion:) / .onChange 两参 / MapKit 重写"),
        Row(version: "iOS 18", highlight: "Tab 与 Mesh", items: "Tab 值 API / TabView sidebarAdaptable / .navigationTransition(.zoom) / matchedTransitionSource / MeshGradient / TextRenderer / .symbolEffect(.wiggle/.rotate/.breathe) / onScrollVisibilityChange / ControlWidget / .scrollTargetBehavior / Charts 滚动"),
        Row(version: "iOS 26", highlight: "Liquid Glass", items: "glassEffect / GlassEffectContainer / ConcentricRectangle / backgroundExtensionEffect / scrollEdgeEffectStyle / tabBarMinimizeBehavior / ToolbarSpacer / WebView(SwiftUI) / TextEditor 富文本 / Chart3D / Foundation Models / 新图标渲染模式"),
        Row(version: "iOS 27", highlight: "通用化容器", items: "reorderable() / reorderContainer / swipeActionsContainer / swipeActions(onPresentationChanged:) / crossFade 转场 / AnyNavigationTransition / alert(item:) / alert(error:) / ArrangementView / TabSection / tabViewCustomization / visibilityPriority / ToolbarOverflowMenu / topBarPinnedTrailing / asyncImageURLSession / appearsActive / @State 宏 / ContentBuilder")
    ]

    var body: some View {
        DemoPage("组件版本矩阵", caption: "本项目中的每个章节都能在下面找到它所属的系统版本；标记 27 的能力需要 Xcode 27 才能实际编译。") {
            ForEach(rows) { row in
                DemoCard(row.version, note: row.highlight) {
                    Text(row.items)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }
}

// MARK: - iOS 27 清单

private struct IOS27ListLabView: View {
    private struct Entry: Identifiable {
        let id = UUID()
        let name: String
        let detail: String
        let gated: Bool
    }

    private let entries: [Entry] = [
        Entry(name: "reorderable() / reorderContainer(for:isEnabled:move:)", detail: "把拖拽排序从 List 推广到任意容器（网格、栈、自定义布局）。", gated: true),
        Entry(name: "swipeActionsContainer()", detail: "给 ScrollView / VStack 等非 List 容器加滑动操作。", gated: true),
        Entry(name: "swipeActions(edge:allowsFullSwipe:content:onPresentationChanged:)", detail: "新增呈现状态回调，可感知滑动是否展开。", gated: true),
        Entry(name: "crossFade / CrossFadeNavigationTransition / AnyNavigationTransition", detail: "交叉淡入转场，并可对转场做类型擦除。", gated: true),
        Entry(name: "alert(_:item:actions:) / alert(error:actions:)", detail: "用可选值或 Error 直接驱动弹窗，无需额外 Bool。", gated: true),
        Entry(name: "ArrangementView + arrangementViewStyle(.split)", detail: "主次内容按空间自动并排或堆叠；split 系列含 layoutRatio / axis。", gated: true),
        Entry(name: "TabSection / tabViewCustomization(_:)", detail: "标签分组与用户自定义排序。", gated: true),
        Entry(name: "visibilityPriority(_:) / ToolbarOverflowMenu / .topBarPinnedTrailing", detail: "工具栏空间不足时的优先级与溢出策略。", gated: true),
        Entry(name: "toolbarMinimizeBehavior(_:for:)", detail: "更细粒度的工具栏最小化控制。", gated: true),
        Entry(name: "AsyncImage 缓存 / asyncImageURLSession(_:)", detail: "默认遵守 HTTP 缓存，可注入自定义 URLSession。", gated: true),
        Entry(name: "appearsActive 环境值", detail: "窗口是否处于活跃状态，用于暂停动画/刷新。", gated: true),
        Entry(name: "@State 宏 / ContentBuilder", detail: "State 支持懒初始化写法；ViewBuilder 更名为 ContentBuilder。", gated: false),
        Entry(name: "Liquid Glass 精修", detail: "系统级渲染升级（更强散射、加深边缘、更亮高光、透明度滑块），无新 API，重编译即生效。", gated: false)
    ]

    var body: some View {
        DemoPage("iOS 27 变更清单", caption: "来源：WWDC26 / Apple 文档。标「需 Xcode 27」的条目在本仓库 CI（Xcode 26.6）里无法编译，已隔离在 IOS27_SDK 开关后。") {
            ForEach(entries) { entry in
                DemoCard(entry.name, note: entry.gated ? "需 Xcode 27" : "立即可用") {
                    Text(entry.detail)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            DemoCard("如何打开 iOS 27 章节") {
                VStack(alignment: .leading, spacing: 6) {
                    Text("1. 用 Xcode 27 打开 ComponentLab.xcodeproj")
                    Text("2. Target → Build Settings → SWIFT_ACTIVE_COMPILATION_CONDITIONS 追加 IOS27_SDK")
                    Text("3. Debug 与 Release 都加，重新编译后侧边栏会出现「iOS 27 专属」章节")
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - Liquid Glass 26 vs 27

private struct GlassVersionLabView: View {
    var body: some View {
        DemoPage("Liquid Glass 26 / 27", caption: "同一套 glassEffect API，26 与 27 的差别在系统渲染层，不在调用方。") {
            DemoCard("视觉对比") {
                HStack(spacing: 14) {
                    glassSample(title: "iOS 26 观感", description: "较轻的模糊与高光")
                    glassSample(title: "iOS 27 观感", description: "更强散射、边缘更深")
                }
            }

            DemoCard("结论") {
                Text("iOS 27 没有新增 glassEffect 重载；升级系统并重新编译，同样的代码会自动获得 27 的材质表现。设置里新增的透明度滑块也由系统统一接管。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    @ViewBuilder
    private func glassSample(title: String, description: String) -> some View {
        VStack(spacing: 8) {
            ZStack {
                LinearGradient(colors: [.purple, .orange, .teal], startPoint: .topLeading, endPoint: .bottomTrailing)
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(.white.opacity(0.22))
                    .overlay(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .stroke(.white.opacity(0.45), lineWidth: 1)
                    )
                    .padding(18)
            }
            .frame(height: 120)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

            Text(title).font(.caption.weight(.semibold))
            Text(description)
                .font(.caption2)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
    }
}
