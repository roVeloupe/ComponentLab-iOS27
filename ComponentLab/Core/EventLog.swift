//
//  EventLog.swift
//  ComponentLab
//
//  全局事件日志：每个组件页面的交互都会写入这里，用来证明「这个控件真的响应了」。
//

import SwiftUI
import Observation

@Observable
final class EventLog {
    struct Entry: Identifiable {
        let id = UUID()
        let timestamp: Date
        let name: String
        let detail: String
    }

    private(set) var entries: [Entry] = []
    static let shared = EventLog()

    private init() {}

    func log(_ name: String, _ detail: String = "") {
        entries.insert(Entry(timestamp: .now, name: name, detail: detail), at: 0)
        if entries.count > 400 {
            entries.removeLast(entries.count - 400)
        }
    }

    func clear() {
        entries.removeAll()
    }
}

struct EventLogConsole: View {
    private let log = EventLog.shared
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Group {
                if log.entries.isEmpty {
                    ContentUnavailableView("还没有事件", systemImage: "text.append", description: Text("回到组件页面点一下、拖一下、输入点什么。"))
                } else {
                    List {
                        ForEach(log.entries) { entry in
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text(entry.name).font(.subheadline.weight(.semibold))
                                    Spacer()
                                    Text(entry.timestamp, style: .time)
                                        .font(.caption.monospacedDigit())
                                        .foregroundStyle(.secondary)
                                }
                                if !entry.detail.isEmpty {
                                    Text(entry.detail)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .padding(.vertical, 2)
                        }
                    }
                }
            }
            .navigationTitle("事件日志")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("清空", role: .destructive) { log.clear() }
                        .disabled(log.entries.isEmpty)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") { dismiss() }
                }
            }
        }
    }
}

/// 页面右上角固定的「事件日志」入口，所有 DemoPage 自动挂载。
struct EventLogToolbarButton: View {
    @State private var isPresented = false

    var body: some View {
        Button {
            isPresented = true
        } label: {
            Image(systemName: "list.bullet.rectangle.portrait")
        }
        .accessibilityLabel("事件日志")
        .sheet(isPresented: $isPresented) {
            EventLogConsole()
        }
    }
}

/// 便捷写入日志。
func labLog(_ name: String, _ detail: String = "") {
    EventLog.shared.log(name, detail)
}
