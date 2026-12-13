//
//  RootView.swift
//  ComponentLab
//

import SwiftUI

struct RootView: View {
    @State private var query = ""
    @State private var showAbout = false

    private var filteredSections: [LabSection] {
        Catalog.sections.compactMap { section in
            let items = section.items.filter { $0.matches(query) }
            guard !items.isEmpty else { return nil }
            return LabSection(id: section.id, title: section.title, symbol: section.symbol, summary: section.summary, items: items)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("iOS 27 组件实验室")
                            .font(.title3.weight(.semibold))
                        Text("\(Catalog.sections.count) 个章节 · \(Catalog.totalItemCount) 个组件页面 · 全部可交互，操作会写进事件日志")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text("运行环境：\(ProcessInfo.processInfo.operatingSystemVersionString) · 构建基线 iOS 26 SDK")
                            .font(.caption2)
                            .foregroundStyle(.tertiary)
                    }
                    .padding(.vertical, 4)
                }

                ForEach(filteredSections) { section in
                    Section {
                        ForEach(section.items) { item in
                            NavigationLink {
                                item.destination()
                            } label: {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(item.title)
                                        .font(.body)
                                    if !item.subtitle.isEmpty {
                                        Text(item.subtitle)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                                .padding(.vertical, 2)
                            }
                        }
                    } header: {
                        Label(section.title, systemImage: section.symbol)
                    } footer: {
                        if query.isEmpty {
                            Text(section.summary)
                        }
                    }
                }

                if filteredSections.isEmpty {
                    ContentUnavailableView.search(text: query)
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("组件目录")
            .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always), prompt: "搜索控件、API、关键词")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    EventLogToolbarButton()
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAbout = true
                    } label: {
                        Image(systemName: "info.circle")
                    }
                    .accessibilityLabel("关于")
                }
            }
            .sheet(isPresented: $showAbout) {
                AboutView()
            }
        }
    }
}

struct AboutView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section("运行环境") {
                    LabInfoRow(title: "系统版本", value: ProcessInfo.processInfo.operatingSystemVersionString)
                    LabInfoRow(title: "部署目标", value: "iOS 18.0+")
                    LabInfoRow(title: "SwiftUI SDK", value: "按 Xcode 实际版本")
                }

                Section("覆盖") {
                    LabInfoRow(title: "章节", value: "\(Catalog.sections.count)")
                    LabInfoRow(title: "组件页面", value: "\(Catalog.totalItemCount)")
                    ForEach(Catalog.sections) { section in
                        LabInfoRow(title: section.title, value: "\(section.items.count)")
                    }
                }

                Section {
                    Text("iOS 26/27 的新 API（Liquid Glass、WebKit 的 SwiftUI WebView 等）放在「前沿 · iOS 26/27」章节，用 `#if compiler(>=6.2)` 做编译期开关：旧版 Xcode 直接跳过，工程依旧能编译。")
                        .font(.footnote)
                } header: {
                    Text("编译期开关")
                }

                Section {
                    Text("需要独立 target 或系统授权的能力（Widget、Live Activity、App Intent、通知扩展、键盘扩展、ARKit 世界追踪等）不在单个 App target 内演示，清单见仓库根目录 COVERAGE.md。")
                        .font(.footnote)
                } header: {
                    Text("不在单 target 内")
                }
            }
            .navigationTitle("关于")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") { dismiss() }
                }
            }
        }
    }
}
