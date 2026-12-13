//
//  ComponentLabActivity.swift
//  同时编译进 App 与 Widget Extension 的 Live Activity 模型。
//

import Foundation
import ActivityKit

struct ComponentLabActivityAttributes: ActivityAttributes {
    struct ContentState: Codable, Hashable {
        var progress: Double
        var caption: String
    }

    var title: String
}
