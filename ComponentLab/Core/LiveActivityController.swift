//
//  LiveActivityController.swift
//  ComponentLab
//
//  Live Activity 生命周期：request / update / end。
//  灵动岛的展示代码在 ComponentLabWidgets 扩展里。
//

import Foundation
import ActivityKit
import Observation

@Observable
final class LiveActivityController {
    static let shared = LiveActivityController()

    private(set) var activityID: String?
    private(set) var activitiesEnabled = ActivityAuthorizationInfo().areActivitiesEnabled
    private(set) var lastError: String?

    @ObservationIgnored private var activity: Activity<ComponentLabActivityAttributes>?

    private init() {}

    var isRunning: Bool { activityID != nil }

    func refreshAuthorization() {
        activitiesEnabled = ActivityAuthorizationInfo().areActivitiesEnabled
    }

    func start(title: String, caption: String, progress: Double) {
        refreshAuthorization()
        guard activitiesEnabled else {
            lastError = "系统未开启实时活动（设置 → 组件实验室 → 实时活动）"
            labLog("Live Activity", "未授权")
            return
        }
        do {
            let attributes = ComponentLabActivityAttributes(title: title)
            let state = ComponentLabActivityAttributes.ContentState(progress: progress, caption: caption)
            let activity = try Activity.request(
                attributes: attributes,
                content: ActivityContent(state: state, staleDate: nil),
                pushType: nil
            )
            self.activity = activity
            self.activityID = activity.id
            self.lastError = nil
            labLog("Live Activity", "已开始 \(activity.id)")
        } catch {
            lastError = error.localizedDescription
            labLog("Live Activity", "失败：\(error.localizedDescription)")
        }
    }

    func update(progress: Double, caption: String) {
        guard let activity else { return }
        let state = ComponentLabActivityAttributes.ContentState(progress: progress, caption: caption)
        Task {
            await activity.update(ActivityContent(state: state, staleDate: nil))
            labLog("Live Activity", String(format: "更新到 %.0f%%", progress * 100))
        }
    }

    func end() {
        guard let activity else { return }
        let state = ComponentLabActivityAttributes.ContentState(progress: 1, caption: "已结束")
        Task {
            await activity.end(ActivityContent(state: state, staleDate: nil), dismissalPolicy: .immediate)
            labLog("Live Activity", "已结束")
        }
        self.activity = nil
        self.activityID = nil
    }
}
