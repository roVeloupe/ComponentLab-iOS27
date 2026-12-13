//
//  ComponentLabWidgets.swift
//  ComponentLabWidgets
//
//  一个 Widget Extension 装三样东西：
//  1. 主屏幕小组件（StaticConfiguration / containerBackground）
//  2. Live Activity + 灵动岛（ActivityConfiguration，展开 / 紧凑 / 极简三态）
//  3. 控制中心控件（ControlWidget，iOS 18+）
//

import WidgetKit
import SwiftUI
import ActivityKit
import AppIntents

@main
struct ComponentLabWidgetBundle: WidgetBundle {
    var body: some Widget {
        ComponentLabHomeWidget()
        ComponentLabLiveActivityWidget()
        ComponentLabControlWidget()
    }
}

// MARK: - 主屏幕小组件

private struct LabEntry: TimelineEntry {
    let date: Date
}

private struct LabProvider: TimelineProvider {
    func placeholder(in context: Context) -> LabEntry {
        LabEntry(date: .now)
    }

    func getSnapshot(in context: Context, completion: @escaping (LabEntry) -> Void) {
        completion(LabEntry(date: .now))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<LabEntry>) -> Void) {
        let next = Calendar.current.date(byAdding: .minute, value: 30, to: .now) ?? .now
        completion(Timeline(entries: [LabEntry(date: .now)], policy: .after(next)))
    }
}

struct ComponentLabHomeWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "ComponentLabHomeWidget", provider: LabProvider()) { entry in
            HomeWidgetView(entry: entry)
        }
        .configurationDisplayName("组件实验室")
        .description("组件总览入口，点一下回到 App。")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

private struct HomeWidgetView: View {
    let entry: LabEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "square.grid.3x3.fill")
                    .foregroundStyle(.blue)
                Text("ComponentLab")
                    .font(.caption.weight(.bold))
                Spacer()
            }

            Text("iOS 27")
                .font(.system(size: 26, weight: .heavy, design: .rounded))
                .foregroundStyle(.primary)

            Text("组件全集 · 章节 + 灵动岛")
                .font(.caption2)
                .foregroundStyle(.secondary)

            Spacer(minLength: 0)

            HStack(spacing: 6) {
                ForEach([Color.blue, .purple, .pink, .orange], id: \.self) { color in
                    RoundedRectangle(cornerRadius: 4, style: .continuous)
                        .fill(color.gradient)
                        .frame(height: 10)
                }
            }
        }
        .containerBackground(.fill.tertiary, for: .widget)
    }
}

// MARK: - Live Activity + 灵动岛

struct ComponentLabLiveActivityWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: ComponentLabActivityAttributes.self) { context in
            LockScreenLiveView(state: context.state, title: context.attributes.title)
                .activityBackgroundTint(Color.black.opacity(0.55))
                .activitySystemActionForegroundColor(.cyan)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Label("实时", systemImage: "waveform.path.ecg")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.cyan)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    HStack(spacing: 8) {
                        Text(context.state.progress, format: .percent.precision(.fractionLength(0)))
                            .font(.headline.monospacedDigit())
                            .foregroundStyle(.cyan)
                        Button(intent: LabAdvanceIntent()) {
                            Image(systemName: "plus.circle.fill")
                        }
                        .buttonStyle(.plain)
                        .foregroundStyle(.cyan)
                    }
                }
                DynamicIslandExpandedRegion(.center) {
                    Text(context.attributes.title)
                        .font(.subheadline.weight(.semibold))
                        .lineLimit(1)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    VStack(spacing: 6) {
                        ProgressView(value: context.state.progress)
                            .tint(.cyan)
                        Text(context.state.caption)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }
            } compactLeading: {
                Image(systemName: "square.grid.3x3.fill")
                    .foregroundStyle(.cyan)
            } compactTrailing: {
                Text(context.state.progress, format: .percent.precision(.fractionLength(0)))
                    .font(.caption2.monospacedDigit())
                    .foregroundStyle(.cyan)
            } minimal: {
                Image(systemName: "sparkles")
                    .foregroundStyle(.cyan)
            }
            .widgetURL(URL(string: "componentlab://live-activity"))
            .keylineTint(.cyan)
        }
    }
}

private struct LockScreenLiveView: View {
    let state: ComponentLabActivityAttributes.ContentState
    let title: String

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .stroke(Color.cyan.opacity(0.25), lineWidth: 6)
                Circle()
                    .trim(from: 0, to: state.progress)
                    .stroke(Color.cyan, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                Text(state.progress, format: .percent.precision(.fractionLength(0)))
                    .font(.caption2.monospacedDigit())
            }
            .frame(width: 46, height: 46)

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                Text(state.caption)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}

// MARK: - 控制中心控件（iOS 18+）

struct OpenLabIntent: AppIntent {
    static var title: LocalizedStringResource = "打开组件实验室"
    static var openAppWhenRun: Bool = true

    func perform() async throws -> some IntentResult {
        .result()
    }
}

/// 灵动岛里的按钮：点击直接推进进度，不打开 App。
struct LabAdvanceIntent: LiveActivityIntent {
    static var title: LocalizedStringResource = "推进进度"

    func perform() async throws -> some IntentResult {
        for activity in Activity<ComponentLabActivityAttributes>.activities {
            var state = activity.content.state
            state.progress = min(1, state.progress + 0.1)
            await activity.update(ActivityContent(state: state, staleDate: nil))
        }
        return .result()
    }
}

struct ComponentLabControlWidget: ControlWidget {
    var body: some ControlWidgetConfiguration {
        StaticControlConfiguration(kind: "com.componentlab.control.open") {
            ControlWidgetButton(action: OpenLabIntent()) {
                Label("组件实验室", systemImage: "square.grid.3x3.fill")
            }
        }
        .displayName("打开组件实验室")
        .description("一键进入组件目录")
    }
}
