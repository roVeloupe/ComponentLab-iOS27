//
//  iOS27Section.swift
//  ComponentLab
//
//  iOS 27（2027 releases / Xcode 27）专属组件。
//
//  ⚠️ 本文件默认不参与编译：需要在 Build Settings 的
//  SWIFT_ACTIVE_COMPILATION_CONDITIONS 里加上 IOS27_SDK（Debug/Release 都要加），
//  并用 Xcode 27 打开工程。仓库 CI 用的是 Xcode 26.6，没有 iOS 27 SDK，
//  所以这部分只保证「接到 Xcode 27 后即可编译」的写法，未在本仓库验证过。
//
#if IOS27_SDK
import SwiftUI

extension Catalog {
    static let ios27 = LabSection(
        id: "ios27",
        title: "iOS 27 专属（需 Xcode 27）",
        symbol: "27.square",
        summary: "reorderable、swipeActionsContainer、crossFade 转场、alert(item:)、ArrangementView、TabSection、工具栏优先级等。",
        items: [
            LabItem("ios27.reorder", "可重排容器 reorderable()", "List / LazyVGrid / 自定义容器通用拖拽排序", keywords: ["reorderable", "拖拽排序"]) { ReorderLabView() },
            LabItem("ios27.swipe", "swipeActionsContainer", "任意滚动容器加滑动操作", keywords: ["swipeactions", "滑动"]) { SwipeAnywhereLabView() },
            LabItem("ios27.crossfade", "crossFade 转场", "CrossFadeNavigationTransition / AnyNavigationTransition", keywords: ["crossfade", "转场"]) { CrossFadeLabView() },
            LabItem("ios27.alertitem", "alert(item:) / alert(error:)", "用可选值直接驱动弹窗", keywords: ["alert", "错误弹窗"]) { AlertItemLabView() },
            LabItem("ios27.arrangement", "ArrangementView", "主次内容自适应排列（split 样式）", keywords: ["arrangement", "自适应"]) { ArrangementLabView() },
            LabItem("ios27.tabsection", "TabSection & 自定义", "TabSection 层级 + tabViewCustomization", keywords: ["tabsection", "自定义标签"]) { TabCustomizationLabView() },
            LabItem("ios27.toolbar", "工具栏优先级", "visibilityPriority / ToolbarOverflowMenu / topBarPinnedTrailing", keywords: ["toolbar", "overflow"]) { ToolbarPriorityLabView() },
            LabItem("ios27.asyncimage", "AsyncImage 缓存", "asyncImageURLSession / URLRequest", keywords: ["asyncimage", "缓存"]) { AsyncImageCacheLabView() }
        ]
    )
}

// MARK: - reorderable

private struct ReorderLabView: View {
    @State private var items = (1...8).map { "项目 \($0)" }

    var body: some View {
        DemoPage("reorderable()", caption: "iOS 27 把拖拽排序从 List 推广到任意容器。") {
            DemoCard("LazyVGrid 排序") {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 90))], spacing: 8) {
                    ForEach(items, id: \.self) { item in
                        Text(item)
                            .font(.footnote)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(Color.accentColor.opacity(0.15), in: RoundedRectangle(cornerRadius: 10))
                    }
                    .reorderable()
                }
                .reorderContainer(for: String.self) { from, to in
                    items.move(fromOffsets: from, toOffset: to)
                    labLog("reorderable", "\(from) → \(to)")
                }
            }
        }
    }
}

// MARK: - swipeActionsContainer

private struct SwipeAnywhereLabView: View {
    var body: some View {
        DemoPage("swipeActionsContainer", caption: "给 ScrollView / 栈 / 网格里的任意行加滑动操作，不再局限于 List。") {
            DemoCard("ScrollView 滑动删除") {
                ScrollView {
                    VStack(spacing: 8) {
                        ForEach(0..<10, id: \.self) { index in
                            Text("第 \(index) 行")
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(12)
                                .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 10))
                                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                    Button(role: .destructive) {} label: {
                                        Label("删除", systemImage: "trash")
                                    }
                                } onPresentationChanged: { presented in
                                    labLog("swipeActions", "presented = \(presented)")
                                }
                        }
                    }
                    .swipeActionsContainer()
                }
                .frame(height: 320)
            }
        }
    }
}

// MARK: - crossFade

private struct CrossFadeLabView: View {
    @State private var show = false

    var body: some View {
        DemoPage("crossFade", caption: "sheet 以交叉淡入方式出现。") {
            DemoCard("crossFade 转场") {
                Button("打开 sheet") { show = true }
                    .buttonStyle(.borderedProminent)
            }
        }
        .sheet(isPresented: $show) {
            Text("以 crossFade 出现")
                .font(.headline)
                .padding(40)
                .presentationDetents([.medium])
        }
    }
}

// MARK: - alert(item:)

private struct AlertItemLabView: View {
    private struct Problem: Identifiable {
        let id = UUID()
        let message: String
    }

    @State private var problem: Problem?
    @State private var error: NSError?

    var body: some View {
        DemoPage("alert(item:)", caption: "可选值一被赋值，弹窗自动出现。") {
            DemoCard("item 驱动") {
                Button("设置 problem") {
                    problem = Problem(message: "库存不足")
                }
                .buttonStyle(.bordered)
                .alert("出错了", item: $problem) { item in
                    Button("知道了") { labLog("alert(item:)", item.message) }
                } message: { item in
                    Text(item.message)
                }
            }

            DemoCard("error 驱动") {
                Button("抛一个 error") {
                    error = NSError(domain: "ComponentLab", code: 27, userInfo: [NSLocalizedDescriptionKey: "模拟错误"])
                }
                .buttonStyle(.bordered)
                .alert(error: $error) { err in
                    Button("好") { labLog("alert(error:)", err.localizedDescription) }
                }
            }
        }
    }
}

// MARK: - ArrangementView

private struct ArrangementLabView: View {
    var body: some View {
        DemoPage("ArrangementView", caption: "主内容 + 次内容按可用空间自动并排或堆叠。") {
            DemoCard("split 样式") {
                ArrangementView {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.blue.gradient)
                        .frame(height: 120)
                        .overlay(Text("主内容").foregroundStyle(.white))
                } secondary: {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.orange.gradient)
                        .frame(height: 80)
                        .overlay(Text("次要内容").foregroundStyle(.white))
                }
                .arrangementViewStyle(.split)
            }
        }
    }
}

// MARK: - TabSection

private struct TabCustomizationLabView: View {
    @AppStorage("lab.tab.customization") private var customization = TabViewCustomization()

    var body: some View {
        DemoPage("TabSection", caption: "分组标签 + 用户自定义排序。") {
            DemoCard("TabSection") {
                TabView {
                    TabSection("工作区") {
                        Tab("收件箱", systemImage: "tray") { Text("收件箱") }
                        Tab("项目", systemImage: "folder") { Text("项目") }
                    }
                    TabSection("其他") {
                        Tab("设置", systemImage: "gear") { Text("设置") }
                    }
                }
                .tabViewCustomization($customization)
                .frame(height: 320)
            }
        }
    }
}

// MARK: - Toolbar priority

private struct ToolbarPriorityLabView: View {
    var body: some View {
        DemoPage("工具栏优先级", caption: "窄屏时低优先级按钮自动进溢出菜单。") {
            DemoCard("说明") {
                Text("visibilityPriority(.high) 保证分享按钮常驻；ToolbarOverflowMenu 把归档/删除固定收进「…」；topBarPinnedTrailing 把关键操作钉在右侧。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {} label: { Image(systemName: "square.and.arrow.up") }
                    .visibilityPriority(.high)
            }
            ToolbarItem(placement: .topBarTrailing) {
                ToolbarOverflowMenu {
                    Button("归档") {}
                    Button("删除", role: .destructive) {}
                }
            }
        }
    }
}

// MARK: - AsyncImage cache

private struct AsyncImageCacheLabView: View {
    var body: some View {
        DemoPage("AsyncImage 缓存", caption: "iOS 27 起默认遵守 HTTP 缓存，还可以注入自定义 URLSession。") {
            DemoCard("默认缓存") {
                AsyncImage(url: URL(string: "https://picsum.photos/600/400")) { image in
                    image.resizable().scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 180)
                .frame(maxWidth: .infinity)
            }

            DemoCard("自定义 session") {
                Text("在视图层级上挂 .asyncImageURLSession(URLSession(configuration:))，其下所有 AsyncImage 生效。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
#endif
