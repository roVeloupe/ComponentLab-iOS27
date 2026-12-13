//
//  SystemSection.swift
//  ComponentLab
//
//  系统能力：触感反馈 / 无障碍 / 脱敏占位 / 外观与动态字体 / 文件导入 / 剪贴板
//

import SwiftUI
import UIKit
import UniformTypeIdentifiers

extension Catalog {
    static let system = LabSection(
        id: "system",
        title: "系统能力",
        symbol: "gearshape.2",
        summary: "触感、无障碍、隐私脱敏、外观切换、动态字体、文件选择与剪贴板。",
        items: [
            LabItem("system.haptics", "触感反馈", "sensoryFeedback / UIFeedbackGenerator", keywords: ["震动", "触感", "haptics"]) { HapticsLabView() },
            LabItem("system.accessibility", "无障碍 Accessibility", "label / value / hint / adjustable / 合并元素", keywords: ["无障碍", "voiceover", "accessibility"]) { AccessibilityLabView() },
            LabItem("system.redaction", "脱敏与占位", "redacted / privacySensitive / unredacted", keywords: ["占位", "redacted", "隐私"]) { RedactionLabView() },
            LabItem("system.appearance", "外观与动态字体", "colorScheme / dynamicTypeSize / tint", keywords: ["暗黑", "字号", "appearance"]) { AppearanceLabView() },
            LabItem("system.files", "fileImporter", "系统文件选择器 / 统一类型标识", keywords: ["文件", "fileimporter", "uttype"]) { FileImporterLabView() },
            LabItem("system.pasteboard", "剪贴板", "UIPasteboard 读写", keywords: ["复制", "粘贴", "pasteboard"]) { PasteboardLabView() }
        ]
    )
}

// MARK: - Haptics

private struct HapticsLabView: View {
    @State private var lastFeedback = "—"
    @State private var trigger = 0

    var body: some View {
        DemoPage("触感反馈", caption: "真机才有效果；模拟器不会震动。") {
            DemoCard("UIImpactFeedbackGenerator") {
                HStack(spacing: 8) {
                    ForEach(["light", "medium", "heavy", "soft", "rigid"], id: \.self) { style in
                        Button(style) {
                            impact(style)
                        }
                        .buttonStyle(.bordered)
                        .controlSize(.small)
                    }
                }
            }

            DemoCard("通知类反馈") {
                HStack(spacing: 8) {
                    Button("成功") {
                        UINotificationFeedbackGenerator().notificationOccurred(.success)
                        lastFeedback = "notification(.success)"
                    }
                    .buttonStyle(.bordered)
                    .tint(.green)

                    Button("警告") {
                        UINotificationFeedbackGenerator().notificationOccurred(.warning)
                        lastFeedback = "notification(.warning)"
                    }
                    .buttonStyle(.bordered)
                    .tint(.orange)

                    Button("错误") {
                        UINotificationFeedbackGenerator().notificationOccurred(.error)
                        lastFeedback = "notification(.error)"
                    }
                    .buttonStyle(.bordered)
                    .tint(.red)
                }
            }

            DemoCard("selection + sensoryFeedback") {
                VStack(spacing: 10) {
                    Button("选择变化") {
                        UISelectionFeedbackGenerator().selectionChanged()
                        lastFeedback = "selectionChanged"
                    }
                    .buttonStyle(.bordered)

                    Button("SwiftUI sensoryFeedback(.success)") {
                        trigger += 1
                        lastFeedback = "sensoryFeedback(.success)"
                    }
                    .buttonStyle(.borderedProminent)
                    .sensoryFeedback(.success, trigger: trigger)
                }
            }

            DemoCard("状态") {
                LabInfoRow(title: "最后一次", value: lastFeedback)
            }
        }
    }

    private func impact(_ style: String) {
        switch style {
        case "light":
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        case "medium":
            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        case "heavy":
            UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
        case "soft":
            UIImpactFeedbackGenerator(style: .soft).impactOccurred()
        default:
            UIImpactFeedbackGenerator(style: .rigid).impactOccurred()
        }
        lastFeedback = "impact(.\(style))"
    }
}

// MARK: - Accessibility

private struct AccessibilityLabView: View {
    @State private var level = 5

    var body: some View {
        DemoPage("无障碍", caption: "用 VoiceOver 读出这一页，能听到下面三个示例的差异。") {
            DemoCard("合并元素") {
                HStack {
                    Image(systemName: "thermometer.medium")
                        .font(.title2)
                    VStack(alignment: .leading) {
                        Text("室内温度")
                            .font(.subheadline.weight(.semibold))
                        Text("23.5 °C")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }
                .padding(10)
                .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
                .accessibilityElement(children: .combine)
                .accessibilityLabel("室内温度 23.5 摄氏度")
                .accessibilityHint("这是合并后的单个无障碍元素")
            }

            DemoCard("可调节元素 adjustableAction") {
                VStack(spacing: 10) {
                    HStack {
                        Text("音量档位")
                        Spacer()
                        ValuePill(text: "\(level)")
                    }
                    Slider(value: Binding(
                        get: { Double(level) },
                        set: { level = Int($0) }
                    ), in: 0...10, step: 1)
                }
                .accessibilityElement()
                .accessibilityLabel("音量档位")
                .accessibilityValue("\(level) 档")
                .accessibilityAdjustableAction { direction in
                    switch direction {
                    case .increment:
                        level = min(level + 1, 10)
                    case .decrement:
                        level = max(level - 1, 0)
                    @unknown default:
                        break
                    }
                    labLog("Accessibility", "adjustable → \(level)")
                }
            }

            DemoCard("按钮语义") {
                HStack {
                    Text("星标")
                    Spacer()
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .accessibilityLabel("已收藏")
                        .accessibilityAddTraits(.isButton)
                        .accessibilityHint("双击取消收藏")
                }
                .padding(10)
                .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
            }

            DemoCard("排序优先级") {
                Text("accessibilitySortPriority 影响 VoiceOver 的朗读顺序")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .accessibilitySortPriority(2)
            }
        }
    }
}

// MARK: - Redaction

private struct RedactionLabView: View {
    @State private var isLoading = true

    var body: some View {
        DemoPage("脱敏占位", caption: "加载骨架屏与隐私字段遮挡。") {
            DemoCard("redacted(.placeholder)") {
                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 10) {
                        Circle()
                            .fill(Color.secondary.opacity(0.3))
                            .frame(width: 44, height: 44)
                        VStack(alignment: .leading, spacing: 4) {
                            Text("用户名会显示在这里")
                                .font(.headline)
                            Text("这是一行比较长的简介文本，用来演示占位效果")
                                .font(.caption)
                        }
                    }
                    Text("第三行内容同样被占位")
                        .font(.footnote)
                }
                .redacted(reason: isLoading ? .placeholder : [])
            }

            DemoCard("切换") {
                Toggle("显示占位", isOn: $isLoading)
            }

            DemoCard("privacySensitive") {
                Text("账号余额 ¥8,888.00")
                    .font(.headline)
                    .privacySensitive()
                Text("标记为 privacySensitive 的内容在系统隐私场景（如录屏、通知预览）下会被遮挡。")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - Appearance

private struct AppearanceLabView: View {
    @Environment(\.colorScheme) private var colorScheme
    @State private var scheme: ColorScheme?
    @State private var typeSize: DynamicTypeSize = .large

    var body: some View {
        DemoPage("外观与动态字体", caption: "强制深浅色、动态字体尺寸与主题色。") {
            DemoCard("colorScheme") {
                VStack(alignment: .leading, spacing: 10) {
                    Text("当前色模式：\(colorScheme == .dark ? "深色" : "浅色")")
                        .font(.subheadline)
                    Picker("外观", selection: $scheme) {
                        Text("跟随系统").tag(Optional<ColorScheme>.none)
                        Text("浅色").tag(Optional<ColorScheme>.some(ColorScheme.light))
                        Text("深色").tag(Optional<ColorScheme>.some(ColorScheme.dark))
                    }
                    .pickerStyle(.segmented)
                }
            }

            DemoCard("dynamicTypeSize") {
                VStack(alignment: .leading, spacing: 10) {
                    Picker("字号", selection: $typeSize) {
                        Text("小").tag(DynamicTypeSize.small)
                        Text("标准").tag(DynamicTypeSize.large)
                        Text("大").tag(DynamicTypeSize.xxxLarge)
                        Text("超大").tag(DynamicTypeSize.accessibility3)
                    }
                    .pickerStyle(.segmented)

                    Text("这段文字的尺寸会跟随上面的选择变化，用来检查布局在极端字号下是否仍然可读。")
                        .font(.body)
                        .dynamicTypeSize(typeSize)
                }
            }

            DemoCard("tint") {
                HStack(spacing: 10) {
                    Button("默认") {}.buttonStyle(.borderedProminent)
                    Button("粉色") {}.buttonStyle(.borderedProminent).tint(.pink)
                    Button("绿色") {}.buttonStyle(.borderedProminent).tint(.green)
                }
            }
        }
        .preferredColorScheme(scheme)
    }
}

// MARK: - File importer

private struct FileImporterLabView: View {
    @State private var isPresented = false
    @State private var picked = "—"

    var body: some View {
        DemoPage("fileImporter", caption: "系统文件选择器，选择后会拿到沙盒内的临时 URL。") {
            DemoCard("选择文件") {
                VStack(alignment: .leading, spacing: 12) {
                    Button {
                        isPresented = true
                    } label: {
                        Label("打开文件选择器", systemImage: "folder")
                    }
                    .buttonStyle(.borderedProminent)

                    LabInfoRow(title: "已选文件", value: picked)
                }
            }

            DemoCard("允许的类型") {
                Text("allowedContentTypes: [.plainText, .image, .pdf, .json]")
                    .font(.footnote.monospaced())
                    .foregroundStyle(.secondary)
            }
        }
        .fileImporter(
            isPresented: $isPresented,
            allowedContentTypes: [.plainText, .image, .pdf, .json],
            allowsMultipleSelection: false
        ) { result in
            switch result {
            case .success(let urls):
                picked = urls.first?.lastPathComponent ?? "未知"
                labLog("fileImporter", "选择 \(picked)")
            case .failure(let error):
                picked = error.localizedDescription
                labLog("fileImporter", "失败：\(error.localizedDescription)")
            }
        }
    }
}

// MARK: - Pasteboard

private struct PasteboardLabView: View {
    @State private var input = "ComponentLab"
    @State private var pasted = "—"

    var body: some View {
        DemoPage("剪贴板", caption: "UIPasteboard 读写系统剪贴板。") {
            DemoCard("写入") {
                TextField("要复制的内容", text: $input)
                    .textFieldStyle(.roundedBorder)
                Button {
                    UIPasteboard.general.string = input
                    labLog("UIPasteboard", "复制：\(input)")
                } label: {
                    Label("复制到剪贴板", systemImage: "doc.on.clipboard")
                }
                .buttonStyle(.borderedProminent)
            }

            DemoCard("读取") {
                Button {
                    pasted = UIPasteboard.general.string ?? "（空）"
                } label: {
                    Label("读取剪贴板", systemImage: "doc.on.doc")
                }
                .buttonStyle(.bordered)
                LabInfoRow(title: "剪贴板内容", value: pasted)
            }
        }
    }
}
