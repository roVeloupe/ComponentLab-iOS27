//
//  WidgetSection.swift
//  ComponentLab
//
//  灵动岛 / Live Activity / 主屏幕小组件 / 控制中心控件
//

import SwiftUI

extension Catalog {
    static let widgets = LabSection(
        id: "widgets",
        title: "灵动岛与小组件",
        symbol: "platter.filled.top.iphone",
        summary: "Live Activity 三态（展开 / 紧凑 / 极简）、锁屏卡片、主屏幕小组件、控制中心控件。",
        items: [
            LabItem("widgets.liveactivity", "灵动岛 Live Activity", "start / update / end，三态布局", keywords: ["灵动岛", "liveactivity", "activitykit", "dynamicisland"]) { LiveActivityLabView() },
            LabItem("widgets.home", "小组件与控件", "WidgetKit 主屏幕 / ControlWidget 控制中心", keywords: ["小组件", "widgetkit", "controlwidget"]) { HomeWidgetLabView() },
            LabItem("widgets.intent", "App Intents", "AppIntent / AppShortcuts 接入", keywords: ["intent", "快捷指令", "appintents"]) { AppIntentLabView() }
        ]
    )
}

// MARK: - Live Activity

private struct LiveActivityLabView: View {
    private let controller = LiveActivityController.shared
    @State private var progress = 0.25
    @State private var title = "组件实验室"
    @State private var caption = "正在加载组件…"

    var body: some View {
        DemoPage("灵动岛 · Live Activity", caption: "真机（或 iPhone 16 模拟器）上开始活动后，锁屏出现卡片，灵动岛出现紧凑与展开两种形态。") {
            DemoCard("状态") {
                LabInfoRow(title: "实时活动权限", value: controller.activitiesEnabled ? "已开启" : "未开启")
                LabInfoRow(title: "运行中", value: controller.isRunning ? "是" : "否")
                if let id = controller.activityID {
                    Text("id: \(id.prefix(12))…")
                        .font(.caption2.monospaced())
                        .foregroundStyle(.secondary)
                }
                if let error = controller.lastError {
                    Text(error)
                        .font(.caption)
                        .foregroundStyle(.red)
                }
            }

            DemoCard("内容") {
                TextField("标题", text: $title)
                    .textFieldStyle(.roundedBorder)
                TextField("说明", text: $caption)
                    .textFieldStyle(.roundedBorder)
                HStack {
                    Text("进度")
                    Slider(value: $progress, in: 0...1)
                    ValuePill(text: progress.formatted(.percent.precision(.fractionLength(0))))
                }
            }

            DemoCard("控制") {
                VStack(spacing: 10) {
                    Button {
                        controller.start(title: title, caption: caption, progress: progress)
                    } label: {
                        Label("开始实时活动", systemImage: "play.circle.fill")
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(controller.isRunning)

                    Button {
                        controller.update(progress: progress, caption: caption)
                    } label: {
                        Label("推送当前进度", systemImage: "arrow.triangle.2.circlepath")
                    }
                    .buttonStyle(.bordered)
                    .disabled(!controller.isRunning)

                    Button(role: .destructive) {
                        controller.end()
                    } label: {
                        Label("结束活动", systemImage: "stop.circle")
                    }
                    .buttonStyle(.bordered)
                    .disabled(!controller.isRunning)
                }
                .frame(maxWidth: .infinity)
            }

            DemoCard("灵动岛三态说明") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("紧凑 compact：左侧图标 + 右侧百分比，贴在刘海/药丸两侧。")
                    Text("极简 minimal：多个活动并存时只显示一个图标。")
                    Text("展开 expanded：leading / trailing / center / bottom 四个区域。")
                    Text("锁屏：LockScreenLiveView，带 activityBackgroundTint。")
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - Home widget

private struct HomeWidgetLabView: View {
    var body: some View {
        DemoPage("小组件与控件", caption: "主屏幕长按 → 添加小组件 → 搜索 ComponentLab；控制中心可添加「打开组件实验室」。") {
            DemoCard("主屏幕小组件") {
                VStack(alignment: .leading, spacing: 8) {
                    Label("StaticConfiguration + TimelineProvider", systemImage: "square.grid.2x2")
                        .font(.subheadline)
                    Text("支持 systemSmall / systemMedium，使用 containerBackground(.fill.tertiary, for: .widget) 适配 iOS 17+。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }

            DemoCard("控制中心控件") {
                VStack(alignment: .leading, spacing: 8) {
                    Label("ControlWidget + ControlWidgetButton", systemImage: "switch.2")
                        .font(.subheadline)
                    Text("iOS 18 起可用。绑定 OpenLabIntent，点击直接拉起 App。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }

            DemoCard("添加步骤") {
                VStack(alignment: .leading, spacing: 6) {
                    Text("1. 主屏幕长按空白处 → 左上角「+」")
                    Text("2. 搜索 ComponentLab → 选择尺寸 → 添加")
                    Text("3. 控制中心下拉 → 左上角「+」→ 添加控制")
                }
                .font(.footnote)
            }
        }
    }
}

// MARK: - App Intents

private struct AppIntentLabView: View {
    var body: some View {
        DemoPage("App Intents", caption: "本工程的 OpenLabIntent 已随扩展提供；这里说明如何继续扩展成快捷指令与 Spotlight 动作。") {
            DemoCard("已有 Intent") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("OpenLabIntent")
                        .font(.subheadline.weight(.semibold))
                    Text("title = 打开组件实验室，openAppWhenRun = true。用于 ControlWidgetButton。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }

            DemoCard("扩展成 App Shortcuts") {
                Text("""
                struct LabShortcuts: AppShortcutsProvider {
                    static var appShortcuts: [AppShortcut] {
                        AppShortcut(
                            intent: OpenLabIntent(),
                            phrases: ["打开 \\(.applicationName)"],
                            shortTitle: "打开组件实验室",
                            systemImageName: "square.grid.3x3"
                        )
                    }
                }
                """)
                .font(.caption.monospaced())
                .textSelection(.enabled)
            }

            DemoCard("说明") {
                Text("AppShortcutsProvider 需要在 App target 内声明，系统会在首次启动后索引；也可在「快捷指令」App 里搜索到。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
