//
//  ContainersSection.swift
//  ComponentLab
//
//  容器与导航：List / Form / DisclosureGroup / OutlineGroup / TabView /
//  NavigationStack / NavigationSplitView / searchable / ScrollViewReader / GroupBox
//

import SwiftUI

extension Catalog {
    static let containers = LabSection(
        id: "containers",
        title: "列表与导航",
        symbol: "list.bullet.rectangle",
        summary: "List、Form、折叠面板、TabView、NavigationStack、NavigationSplitView、搜索与滚动定位。",
        items: [
            LabItem("containers.list", "List", "分组 / 滑动操作 / 排序删除 / 多选 / 样式", keywords: ["列表", "list", "swipeactions"]) { ListLabView() },
            LabItem("containers.form", "Form", "设置页表单 / Section / 混合控件", keywords: ["表单", "form", "section"]) { FormLabView() },
            LabItem("containers.disclosure", "DisclosureGroup & OutlineGroup", "折叠面板 / 树形展开", keywords: ["折叠", "outlinegroup", "树"]) { DisclosureLabView() },
            LabItem("containers.tabview", "TabView", "标签栏 / 分页样式 / 角标", keywords: ["标签栏", "tabview", "tabItem"]) { TabLabView() },
            LabItem("containers.navigation", "NavigationStack", "value 驱动跳转 / navigationDestination", keywords: ["导航", "navigationlink"]) { NavigationLabView() },
            LabItem("containers.split", "NavigationSplitView", "双栏 / 三栏（全屏呈现）", keywords: ["分栏", "splitview", "ipad"]) { SplitViewLabView() },
            LabItem("containers.search", "searchable", "搜索栏 / 作用域 / 搜索建议", keywords: ["搜索", "searchable", "searchscopes"]) { SearchLabView() },
            LabItem("containers.scrollreader", "ScrollViewReader", "scrollTo 定位到指定元素", keywords: ["scrollto", "滚动定位"]) { ScrollReaderLabView() },
            LabItem("containers.groupbox", "GroupBox & Group", "分组卡片 / groupBoxStyle", keywords: ["groupbox", "分组"]) { GroupBoxLabView() }
        ]
    )
}

// MARK: - List

private struct ListLabView: View {
    @State private var items = ["收件箱", "已发送", "草稿箱", "垃圾箱", "归档"]
    @State private var selection = Set<String>()
    @State private var editMode: EditMode = .inactive

    var body: some View {
        List {
            Section {
                ForEach(items, id: \.self) { item in
                    Label(item, systemImage: "tray")
                }
                .onMove { indices, newOffset in
                    items.move(fromOffsets: indices, toOffset: newOffset)
                    labLog("List", "onMove 调整顺序")
                }
                .onDelete { offsets in
                    items.remove(atOffsets: offsets)
                    labLog("List", "onDelete 删除 \(offsets.count) 项")
                }
            } header: {
                Text("可排序 / 可删除")
            } footer: {
                Text("点右上角「编辑」进入拖动或删除模式，或左滑单个条目。")
            }

            Section("滑动操作 swipeActions") {
                ForEach(["置顶消息", "普通消息", "已读消息"], id: \.self) { row in
                    Text(row)
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            Button(role: .destructive) {
                                labLog("List", "滑动删除 \(row)")
                            } label: {
                                Label("删除", systemImage: "trash")
                            }
                            Button {
                                labLog("List", "滑动置顶 \(row)")
                            } label: {
                                Label("置顶", systemImage: "pin")
                            }
                            .tint(.orange)
                        }
                        .swipeActions(edge: .leading) {
                            Button {
                                labLog("List", "标记未读 \(row)")
                            } label: {
                                Label("未读", systemImage: "envelope.badge")
                            }
                            .tint(.blue)
                        }
                }
            }

            Section("多选 selection") {
                ForEach(items, id: \.self) { item in
                    Text(item).tag(item)
                }
            }

            Section {
                LabInfoRow(title: "已选", value: selection.isEmpty ? "—" : selection.sorted().joined(separator: "、"))
                LabInfoRow(title: "编辑模式", value: editMode.isEditing ? "编辑中" : "浏览")
            }
        }
        .listStyle(.insetGrouped)
        .environment(\.editMode, $editMode)
        .navigationTitle("List")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                EditButton()
            }
            ToolbarItem(placement: .topBarLeading) {
                EventLogToolbarButton()
            }
        }
    }
}

// MARK: - Form

private struct FormLabView: View {
    @State private var notify = true
    @State private var sound = false
    @State private var volume = 0.6
    @State private var theme = 0
    @State private var nickname = "豆包"

    var body: some View {
        Form {
            Section {
                TextField("昵称", text: $nickname)
                Toggle("允许通知", isOn: $notify)
                Toggle("提示音", isOn: $sound)
            } header: {
                Text("账号")
            } footer: {
                Text("Form 会自动套用 grouped 列表样式，适合设置类页面。")
            }

            Section("偏好") {
                Picker("主题", selection: $theme) {
                    Text("跟随系统").tag(0)
                    Text("浅色").tag(1)
                    Text("深色").tag(2)
                }
                Slider(value: $volume, in: 0...1) {
                    Text("音量")
                }
            }

            Section("说明") {
                LabeledContent("版本", value: "1.0")
                LabeledContent("事件日志", value: "右上角图标")
            }
        }
        .navigationTitle("Form")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                EventLogToolbarButton()
            }
        }
        .onChange(of: notify) { _, newValue in
            labLog("Form", "通知 → \(newValue)")
        }
    }
}

// MARK: - Disclosure

private struct TreeNode: Identifiable, Hashable {
    let id = UUID()
    let name: String
    var children: [TreeNode]? = nil
}

private struct DisclosureLabView: View {
    @State private var expanded = true
    @State private var expanded2 = false

    private let tree: [TreeNode] = [
        TreeNode(name: "Sources", children: [
            TreeNode(name: "App", children: [TreeNode(name: "ComponentLabApp.swift")]),
            TreeNode(name: "Core", children: [TreeNode(name: "Catalog.swift")]),
            TreeNode(name: "Sections", children: [TreeNode(name: "ControlsSection.swift")])
        ]),
        TreeNode(name: "Resources", children: [TreeNode(name: "Assets.xcassets")]),
        TreeNode(name: "README.md")
    ]

    var body: some View {
        DemoPage("DisclosureGroup", caption: "折叠面板与树形结构展示。") {
            DemoCard("受控展开") {
                DisclosureGroup("高级设置", isExpanded: $expanded) {
                    VStack(alignment: .leading, spacing: 8) {
                        Toggle("自动更新", isOn: .constant(true))
                        Toggle("后台刷新", isOn: .constant(false))
                    }
                    .padding(.top, 6)
                }
            }

            DemoCard("嵌套折叠") {
                DisclosureGroup("第一层", isExpanded: $expanded2) {
                    DisclosureGroup("第二层") {
                        Text("最内层内容")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.leading, 8)
                }
            }

            DemoCard("OutlineGroup 树形") {
                OutlineGroup(tree, children: \.children) { node in
                    Label(node.name, systemImage: node.children == nil ? "doc" : "folder")
                        .font(.subheadline)
                }
            }
        }
    }
}

// MARK: - TabView

private struct TabLabView: View {
    @State private var selection = 0

    var body: some View {
        DemoPage("TabView", caption: "标签栏与分页样式；标签栏带角标。") {
            DemoCard("标签栏 tabItem + badge") {
                TabView(selection: $selection) {
                    VStack(spacing: 8) {
                        Image(systemName: "house.fill").font(.largeTitle)
                        Text("首页内容")
                    }
                    .tabItem { Label("首页", systemImage: "house") }
                    .tag(0)
                    .badge(3)

                    VStack(spacing: 8) {
                        Image(systemName: "square.grid.2x2.fill").font(.largeTitle)
                        Text("发现内容")
                    }
                    .tabItem { Label("发现", systemImage: "square.grid.2x2") }
                    .tag(1)

                    VStack(spacing: 8) {
                        Image(systemName: "person.crop.circle.fill").font(.largeTitle)
                        Text("我的内容")
                    }
                    .tabItem { Label("我的", systemImage: "person.crop.circle") }
                    .tag(2)
                }
                .frame(height: 320)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("分页样式 page") {
                TabView {
                    ForEach([Color.red, .orange, .green, .blue], id: \.self) { color in
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(color.gradient)
                            .overlay(Text("分页").font(.headline).foregroundStyle(.white))
                            .padding(.horizontal, 2)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                .indexViewStyle(.page(backgroundDisplayMode: .always))
                .frame(height: 200)
            }

            DemoCard("状态") {
                LabInfoRow(title: "当前标签", value: "\(selection)")
            }
        }
        .onChange(of: selection) { _, newValue in
            labLog("TabView", "切换到标签 \(newValue)")
        }
    }
}

// MARK: - NavigationStack

private struct NavigationLabView: View {
    @State private var path = NavigationPath()
    @State private var valueLinkCount = 0

    var body: some View {
        DemoPage("NavigationStack", caption: "value 驱动跳转与 navigationDestination；也可用 path 程序化控制。") {
            DemoCard("NavigationLink(value:)") {
                VStack(alignment: .leading, spacing: 10) {
                    NavigationLink("跳到详情页", value: "详情")
                    NavigationLink(value: 42) {
                        Label("跳到数字 42", systemImage: "number")
                    }
                }
                .font(.subheadline)
            }

            DemoCard("程序化 push") {
                Button {
                    path.append("第三页")
                    labLog("NavigationStack", "path.append(\"第三页\")")
                } label: {
                    Label("append 到 path", systemImage: "arrow.right.circle")
                }
                .buttonStyle(.borderedProminent)
            }

            DemoCard("当前的 destination 注册") {
                Text(".navigationDestination(for: String.self) 与 Int.self 已注册，任意深度都能解析。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                LabInfoRow(title: "path 深度", value: "\(path.count)")
            }
        }
        .navigationDestination(for: String.self) { value in
            destinationView(title: value, detail: "由 String 值驱动")
        }
        .navigationDestination(for: Int.self) { value in
            destinationView(title: "数字 \(value)", detail: "由 Int 值驱动")
        }
    }

    private func destinationView(title: String, detail: String) -> some View {
        DemoPage(title, caption: detail) {
            DemoCard("这是 destination") {
                Text("通过 navigationDestination 构建，可以继续向下跳转。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                NavigationLink("再跳一层（String）", value: "深层页面")
            }
        }
    }
}

// MARK: - NavigationSplitView

private struct SplitViewLabView: View {
    @State private var isPresented = false
    @State private var selected: String?

    private let categories = ["收件箱", "项目", "归档", "设置"]

    var body: some View {
        DemoPage("NavigationSplitView", caption: "双栏布局；用全屏方式呈现，避免与外层导航栈冲突。") {
            DemoCard("说明") {
                Text("NavigationSplitView 在 iPad 上并排显示，在 iPhone 上折叠成导航栈。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            Button {
                isPresented = true
                labLog("NavigationSplitView", "打开分栏")
            } label: {
                Label("全屏打开分栏示例", systemImage: "sidebar.left")
            }
            .buttonStyle(.borderedProminent)
        }
        .fullScreenCover(isPresented: $isPresented) {
            NavigationSplitView {
                List(categories, id: \.self, selection: $selected) { item in
                    Text(item).tag(item)
                }
                .navigationTitle("侧边栏")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("关闭") { isPresented = false }
                    }
                }
            } detail: {
                if let selected {
                    ContentUnavailableView {
                        Label(selected, systemImage: "square.stack.3d.up")
                    } description: {
                        Text("这是 detail 列")
                    }
                } else {
                    ContentUnavailableView("选择一项", systemImage: "sidebar.left", description: Text("从左侧列表中选择"))
                }
            }
        }
    }
}

// MARK: - searchable

private struct SearchLabView: View {
    @State private var query = ""
    @State private var scope = 0

    private let fruits = ["苹果", "苹果醋饮", "香蕉", "橙子", "橘子", "柠檬", "西瓜", "葡萄", "荔枝", "桃子"]

    private var results: [String] {
        var base = fruits
        if !query.isEmpty {
            base = base.filter { $0.contains(query) }
        }
        switch scope {
        case 1:
            return base.filter { ["橙子", "橘子", "柠檬"].contains($0) }
        case 2:
            return base.filter { ["西瓜", "葡萄", "荔枝", "桃子"].contains($0) }
        default:
            return base
        }
    }

    var body: some View {
        List {
            Section {
                ForEach(results, id: \.self) { fruit in
                    Label(fruit, systemImage: "leaf")
                }
            } footer: {
                Text("作用域：全部 / 柑橘类 / 夏季水果。输入时上方会出现搜索建议。")
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("searchable")
        .navigationBarTitleDisplayMode(.inline)
        .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always), prompt: "搜索水果")
        .searchScopes($scope) {
            Text("全部").tag(0)
            Text("柑橘类").tag(1)
            Text("夏季").tag(2)
        }
        .searchSuggestions {
            Text("苹果").searchCompletion("苹果")
            Text("西瓜").searchCompletion("西瓜")
            Text("柠檬").searchCompletion("柠檬")
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                EventLogToolbarButton()
            }
        }
        .onChange(of: query) { _, newValue in
            labLog("searchable", "query = \(newValue)")
        }
    }
}

// MARK: - ScrollViewReader

private struct ScrollReaderLabView: View {
    @State private var target = 0

    var body: some View {
        DemoPage("ScrollViewReader", caption: "用 scrollTo 定位到任意行，并支持滚动动画。") {
            DemoCard("跳转") {
                HStack {
                    Button("第一行") { target = 0 }
                        .buttonStyle(.bordered)
                    Button("中间") { target = 25 }
                        .buttonStyle(.bordered)
                    Button("最后") { target = 49 }
                        .buttonStyle(.bordered)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }

            DemoCard("可滚动列表", note: "scrollTo(_:anchor:)") {
                ScrollViewReader { proxy in
                    ScrollView {
                        VStack(spacing: 6) {
                            ForEach(0..<50, id: \.self) { index in
                                Text("第 \(index) 行")
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(8)
                                    .background(
                                        Color.accentColor.opacity(index == target ? 0.25 : 0.06),
                                        in: RoundedRectangle(cornerRadius: 8)
                                    )
                                    .id(index)
                            }
                        }
                    }
                    .frame(height: 220)
                    .onChange(of: target) { _, newValue in
                        withAnimation {
                            proxy.scrollTo(newValue, anchor: .center)
                        }
                        labLog("ScrollViewReader", "scrollTo(\(newValue))")
                    }
                }
            }
        }
    }
}

// MARK: - GroupBox

private struct GroupBoxLabView: View {
    var body: some View {
        DemoPage("GroupBox", caption: "带标题的分组卡片，适合信息块。") {
            DemoCard("默认 GroupBox") {
                GroupBox("网络状态") {
                    VStack(alignment: .leading, spacing: 6) {
                        LabInfoRow(title: "Wi-Fi", value: "已连接")
                        LabInfoRow(title: "延迟", value: "18 ms")
                    }
                    .padding(.top, 4)
                }
            }

            DemoCard("GroupBox + Label") {
                GroupBox {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("没有标题的 GroupBox")
                            .font(.subheadline.weight(.semibold))
                        Text("内容可以直接放任意视图。")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.top, 2)
                }
            }

            DemoCard("Group 合并修饰符") {
                Group {
                    Text("Group 内第一段")
                    Text("Group 内第二段")
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
            }
        }
    }
}
