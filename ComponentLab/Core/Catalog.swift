//
//  Catalog.swift
//  ComponentLab
//
//  组件目录的数据模型。全部章节在 Sections/ 下各自注册，Catalog.sections 汇总。
//

import SwiftUI

struct LabItem: Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let keywords: [String]
    let destination: () -> AnyView

    init<V: View>(
        _ id: String,
        _ title: String,
        _ subtitle: String = "",
        keywords: [String] = [],
        @ViewBuilder destination: @escaping () -> V
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.keywords = keywords
        self.destination = { AnyView(destination()) }
    }

    func matches(_ rawQuery: String) -> Bool {
        let query = rawQuery.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !query.isEmpty else { return true }
        if title.lowercased().contains(query) { return true }
        if subtitle.lowercased().contains(query) { return true }
        if id.lowercased().contains(query) { return true }
        return keywords.contains { $0.lowercased().contains(query) }
    }
}

struct LabSection: Identifiable {
    let id: String
    let title: String
    let symbol: String
    let summary: String
    let items: [LabItem]
}

enum Catalog {
    static var allItems: [LabItem] { sections.flatMap(\.items) }

    static var sections: [LabSection] {
        var list: [LabSection] = [
            controls,
            layout,
            containers,
            graphics,
            typography,
            presentation,
            animation,
            gestures,
            media,
            charts,
            modern,
            system,
            widgets,
            dynamicIsland,
            uikitControls,
            uikitContainers,
            uikitDrawing,
            uikitExtras,
            ios27Inventory
        ]
        #if compiler(>=6.2)
        list.append(frontier)
        list.append(ios26)
        #endif
        #if IOS27_SDK
        list.append(ios27)
        #endif
        return list
    }

    static var totalItemCount: Int { allItems.count }

    static var totalVariantCount: Int {
        // 变体数在每个章节里以 keywords 的数量近似统计，仅用于首页展示。
        allItems.reduce(0) { $0 + max(1, $1.keywords.filter { $0.hasPrefix("variant:") }.count) }
    }
}
