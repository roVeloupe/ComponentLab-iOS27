//
//  ControlsSection.swift
//  ComponentLab
//
//  输入型控件：Button / Toggle / Slider / Stepper / Picker / DatePicker /
//  ColorPicker / TextField / Menu / Link / ShareLink / ProgressView / Gauge /
//  Label / LabeledContent / ControlGroup
//

import SwiftUI
import UIKit

extension Catalog {
    static let controls = LabSection(
        id: "controls",
        title: "输入与控件",
        symbol: "switch.2",
        summary: "全部 SwiftUI 输入控件：按钮、开关、滑块、步进、选择器、日期、颜色、文本输入、菜单、分享、进度与仪表。",
        items: [
            LabItem("controls.button", "Button", "iOS 26/27 玻璃样式 + 经典样式 · 形状 · 尺寸 · role", keywords: ["按钮", "buttonstyle", "glass", "玻璃"]) { ButtonLabView() },
            LabItem("controls.toggle", "Toggle", "switch / button 两种样式 + tint", keywords: ["开关", "togglestyle"]) { ToggleLabView() },
            LabItem("controls.slider", "Slider", "连续 / 步进 / 自定义标签 / 编辑回调", keywords: ["滑块"]) { SliderLabView() },
            LabItem("controls.stepper", "Stepper", "范围 / 步长 / 自定义标签", keywords: ["步进器", "stepper"]) { StepperLabView() },
            LabItem("controls.picker", "Picker", "segmented / menu / wheel / palette / navigationLink", keywords: ["选择器", "pickerstyle"]) { PickerLabView() },
            LabItem("controls.date", "DatePicker & MultiDatePicker", "compact / graphical / wheel + 多选日期", keywords: ["日期", "日历"]) { DateLabView() },
            LabItem("controls.color", "ColorPicker", "取色 + 透明度 + 色板预览", keywords: ["颜色", "取色器"]) { ColorLabView() },
            LabItem("controls.textfield", "TextField / SecureField / TextEditor", "样式 / 焦点 / 键盘 / 格式 / 多行", keywords: ["输入框", "textfield", "securefield", "texteditor"]) { TextInputLabView() },
            LabItem("controls.menu", "Menu", "子菜单 / primaryAction / menuStyle", keywords: ["菜单", "contextmenu"]) { MenuLabView() },
            LabItem("controls.link", "Link & ShareLink", "URL 打开 / 分享面板 / 拦截 openURL", keywords: ["链接", "分享", "sharelink"]) { LinkLabView() },
            LabItem("controls.progress", "ProgressView", "线性 / 圆形 / 不确定态 / 自定义标签", keywords: ["进度", "progress"]) { ProgressLabView() },
            LabItem("controls.gauge", "Gauge", "accessoryCircular / accessoryLinear / capacity", keywords: ["仪表", "gauge"]) { GaugeLabView() },
            LabItem("controls.label", "Label & LabeledContent", "labelStyle / iconOnly / 值对齐", keywords: ["标签", "labeledcontent"]) { LabelLabView() },
            LabItem("controls.controlgroup", "ControlGroup", "控件组 / 样式 / 分组排列", keywords: ["控件组", "controlgroup"]) { ControlGroupLabView() }
        ]
    )
}

// MARK: - Button

private struct ButtonLabView: View {
    @State private var taps = 0

    var body: some View {
        DemoPage("Button", caption: "iOS 26/27 优先：玻璃按钮（.glass / .glassProminent）在系统 26+ 上由 Liquid Glass 实时渲染；下方保留经典样式用于对照。") {
            if #available(iOS 26.0, *) {
                GlassButtonRow(taps: $taps)
            }

            DemoCard("经典样式 Styles", note: "borderedProminent / bordered / borderless / plain（iOS 13–18）") {
                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 8) {
                        Button("Prominent") { tap("borderedProminent") }
                            .buttonStyle(.borderedProminent)
                        Button("Bordered") { tap("bordered") }
                            .buttonStyle(.bordered)
                    }
                    HStack(spacing: 8) {
                        Button("Borderless") { tap("borderless") }
                            .buttonStyle(.borderless)
                        Button("Plain") { tap("plain") }
                            .buttonStyle(.plain)
                        Button("自动") { tap("automatic") }
                    }
                }
            }

            DemoCard("角色 Role", note: "destructive / cancel / disabled") {
                HStack(spacing: 8) {
                    Button(role: .destructive) {
                        tap("destructive")
                    } label: {
                        Label("删除", systemImage: "trash")
                    }
                    .buttonStyle(.bordered)

                    Button(role: .cancel) {
                        tap("cancel")
                    } label: {
                        Text("取消")
                    }
                    .buttonStyle(.bordered)

                    Button("禁用") { tap("disabled") }
                        .buttonStyle(.bordered)
                        .disabled(true)
                }
            }

            DemoCard("边框形状 ButtonBorderShape") {
                HStack(spacing: 10) {
                    Button { tap("capsule") } label: { Text("Capsule") }
                        .buttonStyle(.bordered)
                        .buttonBorderShape(.capsule)
                    Button { tap("roundedRectangle") } label: { Text("Rounded") }
                        .buttonStyle(.bordered)
                        .buttonBorderShape(.roundedRectangle)
                    Button { tap("circle") } label: { Image(systemName: "heart.fill") }
                        .buttonStyle(.borderedProminent)
                        .buttonBorderShape(.circle)
                }
            }

            DemoCard("尺寸 ControlSize", note: "mini / small / regular / large / extraLarge") {
                HStack(alignment: .center, spacing: 8) {
                    Button("Mini") { tap("mini") }.buttonStyle(.bordered).controlSize(.mini)
                    Button("Small") { tap("small") }.buttonStyle(.bordered).controlSize(.small)
                    Button("Regular") { tap("regular") }.buttonStyle(.bordered).controlSize(.regular)
                    Button("Large") { tap("large") }.buttonStyle(.bordered).controlSize(.large)
                    Button("XL") { tap("extraLarge") }.buttonStyle(.bordered).controlSize(.extraLarge)
                }
            }

            DemoCard("着色与状态") {
                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 8) {
                        Button("粉色") { tap("tint pink") }.buttonStyle(.borderedProminent).tint(.pink)
                        Button("绿色") { tap("tint green") }.buttonStyle(.bordered).tint(.green)
                    }
                    HStack {
                        Text("点击次数")
                        Spacer()
                        ValuePill(text: "\(taps)")
                    }
                }
            }
        }
    }

    private func tap(_ style: String) {
        taps += 1
        labLog("Button", "style=\(style) 累计=\(taps)")
    }
}

// MARK: - Button（玻璃）

@available(iOS 26.0, *)
private struct GlassButtonRow: View {
    @Binding var taps: Int
    @State private var last = "—"

    var body: some View {
        DemoCard("iOS 26/27 玻璃样式", note: ".buttonStyle(.glass) / .glassProminent / .glassEffect(.regular.interactive())") {
            ZStack {
                LinearGradient(colors: [.pink, .purple, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing)

                VStack(spacing: 14) {
                    HStack(spacing: 10) {
                        Button {
                            taps += 1; last = "glass"
                            labLog("Button", "glass")
                        } label: {
                            Label("Glass", systemImage: "sparkles")
                        }
                        .buttonStyle(.glass)

                        Button {
                            taps += 1; last = "glassProminent"
                            labLog("Button", "glassProminent")
                        } label: {
                            Label("Prominent", systemImage: "bolt.fill")
                        }
                        .buttonStyle(.glassProminent)
                    }

                    HStack(spacing: 10) {
                        Button {
                            taps += 1; last = "circle"
                            labLog("Button", "glass circle")
                        } label: {
                            Image(systemName: "heart.fill")
                        }
                        .buttonStyle(.glass)
                        .buttonBorderShape(.circle)
                        .controlSize(.large)

                        Button {
                            taps += 1; last = "capsule"
                            labLog("Button", "glass capsule")
                        } label: {
                            Text("Capsule")
                        }
                        .buttonStyle(.glass)
                        .buttonBorderShape(.capsule)

                        Button {
                            taps += 1; last = "glassEffect"
                            labLog("Button", "glassEffect interactive")
                        } label: {
                            Image(systemName: "play.fill")
                                .padding(10)
                        }
                        .glassEffect(.regular.interactive(), in: .circle)
                    }
                }
                .padding(16)
            }
            .frame(height: 170)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

            LabInfoRow(title: "最近一次", value: last)
        }
    }
}

// MARK: - Toggle

private struct ToggleLabView: View {
    @State private var notifications = true
    @State private var wifi = false
    @State private var buttonStyle = false
    @State private var tinted = true

    var body: some View {
        DemoPage("Toggle", caption: "开关型控件的全部样式组合。") {
            DemoCard("默认样式", note: "label + isOn") {
                Toggle("接收通知", isOn: $notifications)
                Toggle(isOn: $wifi) {
                    Label("Wi-Fi", systemImage: "wifi")
                }
            }

            DemoCard("按钮样式 toggleStyle(.button)") {
                Toggle("按钮开关", isOn: $buttonStyle)
                    .toggleStyle(.button)
                Toggle("描边按钮开关", isOn: $tinted)
                    .toggleStyle(.button)
                    .buttonStyle(.bordered)
                    .tint(.indigo)
            }

            DemoCard("着色与禁用") {
                Toggle("绿色 tint", isOn: $notifications)
                    .tint(.green)
                Toggle("禁用（开）", isOn: .constant(true))
                    .disabled(true)
                Toggle("禁用（关）", isOn: .constant(false))
                    .disabled(true)
            }

            DemoCard("状态") {
                LabInfoRow(title: "接收通知", value: notifications ? "开" : "关")
                LabInfoRow(title: "Wi-Fi", value: wifi ? "开" : "关")
                LabInfoRow(title: "按钮开关", value: buttonStyle ? "开" : "关")
            }
        }
        .onChange(of: notifications) { _, newValue in
            labLog("Toggle", "接收通知 → \(newValue)")
        }
        .onChange(of: wifi) { _, newValue in
            labLog("Toggle", "Wi-Fi → \(newValue)")
        }
    }
}

// MARK: - Slider

private struct SliderLabView: View {
    @State private var volume = 0.4
    @State private var stepped = 3.0
    @State private var editing = false

    var body: some View {
        DemoPage("Slider", caption: "连续值、步进值、最小/最大标签与编辑回调。") {
            DemoCard("基础") {
                Slider(value: $volume, in: 0...1)
                HStack {
                    Text("音量")
                    Spacer()
                    ValuePill(text: String(format: "%.2f", volume))
                }
            }

            DemoCard("带标签与图标", note: "label / minimumValueLabel / maximumValueLabel") {
                Slider(value: $volume, in: 0...1) {
                    Text("音量")
                } minimumValueLabel: {
                    Image(systemName: "speaker")
                } maximumValueLabel: {
                    Image(systemName: "speaker.wave.3")
                }
                .tint(.orange)
            }

            DemoCard("步进 Slider", note: "step: 0.5，范围 0...10") {
                Slider(value: $stepped, in: 0...10, step: 0.5) {
                    Text("档位")
                } minimumValueLabel: {
                    Text("0")
                } maximumValueLabel: {
                    Text("10")
                }
                Text("当前档位 \(stepped, specifier: "%.1f")")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            DemoCard("编辑状态 onEditingChanged") {
                Slider(value: $volume, in: 0...1) { isEditing in
                    editing = isEditing
                    labLog("Slider", "onEditingChanged = \(isEditing)")
                }
                LabInfoRow(title: "正在拖动", value: editing ? "是" : "否")
            }
        }
    }
}

// MARK: - Stepper

private struct StepperLabView: View {
    @State private var count = 3
    @State private var temperature = 22.0

    var body: some View {
        DemoPage("Stepper", caption: "范围、步长、自定义标签与隐藏标签。") {
            DemoCard("基础") {
                Stepper("数量：\(count)", value: $count, in: 0...20)
            }

            DemoCard("步长 step", note: "0.5 度一档") {
                Stepper(value: $temperature, in: 16...30, step: 0.5) {
                    Label("温度 \(temperature, specifier: "%.1f")°C", systemImage: "thermometer.medium")
                }
            }

            DemoCard("无界与隐藏标签") {
                Stepper(value: $count, step: 5) {
                    Text("每次 ±5")
                }
                Stepper("隐藏标签", value: $count, in: 0...100)
                    .labelsHidden()
            }

            DemoCard("状态") {
                LabInfoRow(title: "数量", value: "\(count)")
                LabInfoRow(title: "温度", value: String(format: "%.1f °C", temperature))
            }
        }
        .onChange(of: count) { _, newValue in
            labLog("Stepper", "数量 → \(newValue)")
        }
    }
}

// MARK: - Picker

private enum Flavor: String, CaseIterable, Identifiable {
    case vanilla = "香草"
    case chocolate = "巧克力"
    case matcha = "抹茶"
    case taro = "芋泥"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .vanilla: return "leaf"
        case .chocolate: return "square.stack.3d.up"
        case .matcha: return "cup.and.saucer"
        case .taro: return "circle.hexagongrid"
        }
    }
}

private struct PickerLabView: View {
    @State private var flavor: Flavor = .vanilla
    @State private var size = 1
    @State private var wheelValue = 2

    private let sizes = ["小杯", "中杯", "大杯", "超大杯"]

    var body: some View {
        DemoPage("Picker", caption: "五种 pickerStyle：segmented / menu / wheel / palette / navigationLink。") {
            DemoCard("分段 segmented") {
                Picker("口味", selection: $flavor) {
                    ForEach(Flavor.allCases) { item in
                        Text(item.rawValue).tag(item)
                    }
                }
                .pickerStyle(.segmented)
            }

            DemoCard("菜单 menu") {
                Picker("杯型", selection: $size) {
                    ForEach(sizes.indices, id: \.self) { index in
                        Text(sizes[index]).tag(index)
                    }
                }
                .pickerStyle(.menu)
            }

            DemoCard("色板 palette", note: "iOS 17+，图标选择器") {
                Picker("口味", selection: $flavor) {
                    ForEach(Flavor.allCases) { item in
                        Label(item.rawValue, systemImage: item.symbol).tag(item)
                    }
                }
                .pickerStyle(.palette)
            }

            DemoCard("滚轮 wheel") {
                Picker("数值", selection: $wheelValue) {
                    ForEach(0...9, id: \.self) { value in
                        Text("第 \(value) 项").tag(value)
                    }
                }
                .pickerStyle(.wheel)
                .frame(height: 110)
                .clipped()
            }

            DemoCard("导航链接 navigationLink", note: "在当前 NavigationStack 中推入选项页") {
                Picker("口味", selection: $flavor) {
                    ForEach(Flavor.allCases) { item in
                        Label(item.rawValue, systemImage: item.symbol).tag(item)
                    }
                }
                .pickerStyle(.navigationLink)
            }

            DemoCard("状态") {
                LabInfoRow(title: "口味", value: flavor.rawValue)
                LabInfoRow(title: "杯型", value: sizes[size])
                LabInfoRow(title: "滚轮", value: "\(wheelValue)")
            }
        }
    }
}

// MARK: - Date

private struct DateLabView: View {
    @State private var date = Date()
    @State private var birthday = Date(timeIntervalSince1970: 631152000)
    @State private var multiple: Set<DateComponents> = []

    var body: some View {
        DemoPage("DatePicker", caption: "日期 + 时间、图形日历、滚轮、多选日期。") {
            DemoCard("紧凑 compact", note: "默认样式，点击弹出日历") {
                DatePicker("约会时间", selection: $date, displayedComponents: [.date, .hourAndMinute])
            }

            DemoCard("图形 graphical") {
                DatePicker("生日", selection: $birthday, displayedComponents: .date)
                    .datePickerStyle(.graphical)
                    .tint(.purple)
            }

            DemoCard("滚轮 wheel", note: "labelsHidden 只显示滚轮") {
                DatePicker("时间", selection: $date, displayedComponents: .hourAndMinute)
                    .datePickerStyle(.wheel)
                    .labelsHidden()
                    .frame(maxWidth: .infinity)
            }

            DemoCard("多选日期 MultiDatePicker") {
                MultiDatePicker("选择多个日期", selection: $multiple)
                Text("已选 \(multiple.count) 天")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            DemoCard("状态") {
                LabInfoRow(title: "当前时间", value: date.formatted(date: .abbreviated, time: .shortened))
                LabInfoRow(title: "生日", value: birthday.formatted(date: .long, time: .omitted))
            }
        }
    }
}

// MARK: - Color

private struct ColorLabView: View {
    @State private var color = Color.blue
    @State private var background = Color(.systemBackground)

    private let palette: [Color] = [.red, .orange, .yellow, .green, .mint, .teal, .cyan, .blue, .indigo, .purple, .pink, .brown]

    var body: some View {
        DemoPage("ColorPicker", caption: "系统取色器，支持透明度与色板预览。") {
            DemoCard("取色器") {
                ColorPicker("主题色", selection: $color, supportsOpacity: true)
                ColorPicker("背景色", selection: $background, supportsOpacity: false)
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(color)
                    .frame(height: 90)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .strokeBorder(Color.primary.opacity(0.08), lineWidth: 1)
                    )
            }

            DemoCard("色板") {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 6), spacing: 10) {
                    ForEach(palette.indices, id: \.self) { index in
                        Circle()
                            .fill(palette[index])
                            .frame(height: 34)
                            .onTapGesture {
                                color = palette[index]
                                labLog("ColorPicker", "选中色板颜色")
                            }
                    }
                }
            }
        }
    }
}

// MARK: - Text input

private struct TextInputLabView: View {
    private enum Field: Hashable {
        case name
        case note
    }

    @State private var name = ""
    @State private var password = ""
    @State private var amount = 0.0
    @State private var note = ""
    @State private var submitted = "—"
    @FocusState private var focusedField: Field?

    var body: some View {
        DemoPage("TextField", caption: "输入框样式、焦点管理、键盘、格式化与多行输入。") {
            DemoCard("roundedBorder", note: "submitLabel + FocusState 跳转") {
                TextField("姓名", text: $name, prompt: Text("请输入姓名"))
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.words)
                    .autocorrectionDisabled()
                    .submitLabel(.next)
                    .focused($focusedField, equals: .name)
                    .onSubmit {
                        focusedField = .note
                        labLog("TextField", "姓名提交：\(name)")
                    }
            }

            DemoCard("安全输入 SecureField") {
                SecureField("密码", text: $password)
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.password)
            }

            DemoCard("格式化 TextField", note: "value + format，键盘 decimalPad") {
                TextField("金额", value: $amount, format: .currency(code: "CNY"))
                    .keyboardType(.decimalPad)
                    .textFieldStyle(.roundedBorder)
            }

            DemoCard("多行 axis: .vertical") {
                TextField("备注", text: $note, axis: .vertical)
                    .lineLimit(3...6)
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .note)
            }

            DemoCard("TextEditor", note: "scrollContentBackground(.hidden) + 自定义背景") {
                TextEditor(text: $note)
                    .frame(height: 100)
                    .scrollContentBackground(.hidden)
                    .padding(8)
                    .background(
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(Color(.tertiarySystemGroupedBackground))
                    )
            }

            DemoCard("状态") {
                LabInfoRow(title: "姓名", value: name.isEmpty ? "—" : name)
                LabInfoRow(title: "密码长度", value: "\(password.count)")
                LabInfoRow(title: "金额", value: amount.formatted(.currency(code: "CNY")))
                LabInfoRow(title: "焦点", value: String(describing: focusedField))
            }
        }
    }
}

// MARK: - Menu

private struct MenuLabView: View {
    @State private var lastAction = "—"

    var body: some View {
        DemoPage("Menu", caption: "弹出菜单、子菜单、primaryAction 与不同 menuStyle。") {
            DemoCard("基础菜单", note: "Button + Divider + 子菜单") {
                Menu("操作") {
                    Button {
                        lastAction = "复制"
                    } label: {
                        Label("复制", systemImage: "doc.on.doc")
                    }
                    Button {
                        lastAction = "重命名"
                    } label: {
                        Label("重命名", systemImage: "pencil")
                    }
                    Divider()
                    Menu("更多") {
                        Button("导出 PDF") { lastAction = "导出 PDF" }
                        Button("打印") { lastAction = "打印" }
                    }
                }
                .buttonStyle(.borderedProminent)
            }

            DemoCard("primaryAction", note: "点主体直接执行，长按/点箭头才展开") {
                Menu {
                    Button("收藏") { lastAction = "收藏" }
                    Button("稍后阅读") { lastAction = "稍后阅读" }
                } label: {
                    Label("阅读", systemImage: "book")
                } primaryAction: {
                    lastAction = "直接打开阅读"
                }
                .buttonStyle(.bordered)
            }

            DemoCard("menuStyle", note: ".button / 带图标菜单项") {
                Menu {
                    Label("共享", systemImage: "square.and.arrow.up")
                    Label("书签", systemImage: "bookmark")
                } label: {
                    Text("菜单样式")
                }
                .menuStyle(.button)
                .buttonStyle(.bordered)
            }

            DemoCard("结果") {
                LabInfoRow(title: "最后一次操作", value: lastAction)
            }
        }
    }
}

// MARK: - Link & ShareLink

private struct LinkLabView: View {
    @State private var handledURL = "—"

    var body: some View {
        DemoPage("Link", caption: "Link / ShareLink，以及用 OpenURLAction 拦截链接。") {
            DemoCard("Link") {
                Link("apple.com", destination: URL(string: "https://www.apple.com")!)
                Link(destination: URL(string: "https://developer.apple.com/cn/")!) {
                    Label("开发者网站", systemImage: "chevron.left.forwardslash.chevron.right")
                }
            }

            DemoCard("拦截 openURL", note: "环境注入 OpenURLAction，不真的跳转") {
                VStack(alignment: .leading, spacing: 8) {
                    Link("点我（会被拦截）", destination: URL(string: "componentlab://demo")!)
                    Text("拦截到：\(handledURL)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .environment(\.openURL, OpenURLAction { url in
                    handledURL = url.absoluteString
                    labLog("Link", "拦截 \(url.absoluteString)")
                    return .handled
                })
            }

            DemoCard("ShareLink") {
                ShareLink(item: "ComponentLab：iOS 27 组件全集测试工程")
                ShareLink(
                    item: URL(string: "https://www.apple.com")!,
                    subject: Text("推荐链接"),
                    message: Text("这个链接来自 ComponentLab")
                ) {
                    Label("分享链接", systemImage: "square.and.arrow.up")
                }
                ShareLink(item: "带预览的文字分享", preview: SharePreview("ComponentLab", image: Image(systemName: "square.stack.3d.up")))
            }
        }
    }
}

// MARK: - ProgressView

private struct ProgressLabView: View {
    @State private var progress = 0.35

    var body: some View {
        DemoPage("ProgressView", caption: "不确定态、确定态、线性/圆形样式与自定义标签。") {
            DemoCard("不确定态") {
                HStack(spacing: 20) {
                    ProgressView()
                    ProgressView()
                        .controlSize(.large)
                    ProgressView()
                        .tint(.orange)
                }
            }

            DemoCard("线性 + 值") {
                ProgressView("下载中", value: progress, total: 1)
                ProgressView(value: progress, total: 1) {
                    Text("自定义标签")
                } currentValueLabel: {
                    Text(progress, format: .percent.precision(.fractionLength(0)))
                }
                .tint(.green)
                Slider(value: $progress, in: 0...1)
            }

            DemoCard("圆形 + 值") {
                HStack(spacing: 24) {
                    ProgressView(value: progress)
                        .progressViewStyle(.circular)
                    ProgressView(value: progress, total: 1) {
                        Text("圆形")
                    }
                    .progressViewStyle(.circular)
                    .tint(.pink)
                }
            }
        }
    }
}

// MARK: - Gauge

private struct GaugeLabView: View {
    @State private var level = 0.62
    @State private var score = 45.0

    private let scoreRange = 0.0...100.0

    var body: some View {
        DemoPage("Gauge", caption: "iOS 16 起的仪表控件，四种 accessory 样式。") {
            DemoCard("accessoryCircular") {
                HStack(spacing: 24) {
                    Gauge(value: level) {
                        Text("电量")
                    }
                    .gaugeStyle(.accessoryCircular)
                    .tint(Gradient(colors: [.green, .yellow]))

                    Gauge(value: level) {
                        Image(systemName: "bolt.fill")
                    } currentValueLabel: {
                        Text(level, format: .percent.precision(.fractionLength(0)))
                    }
                    .gaugeStyle(.accessoryCircularCapacity)
                    .tint(.orange)
                }
            }

            DemoCard("accessoryLinear") {
                Gauge(value: score, in: scoreRange) {
                    Text("得分")
                } currentValueLabel: {
                    Text(score, format: .number.precision(.fractionLength(0)))
                } minimumValueLabel: {
                    Text("0")
                } maximumValueLabel: {
                    Text("100")
                }
                .gaugeStyle(.accessoryLinearCapacity)
                Slider(value: $score, in: scoreRange)
            }

            DemoCard("默认样式") {
                Gauge(value: level) {
                    Text("音量")
                }
                Slider(value: $level, in: 0...1)
            }
        }
    }
}

// MARK: - Label

private struct LabelLabView: View {
    var body: some View {
        DemoPage("Label", caption: "Label 的三种 labelStyle，以及 LabeledContent 的值排版。") {
            DemoCard("labelStyle") {
                VStack(alignment: .leading, spacing: 10) {
                    Label("默认（图标 + 标题）", systemImage: "star.fill")
                    Label("只看标题", systemImage: "star.fill")
                        .labelStyle(.titleOnly)
                    Label("只看图标", systemImage: "star.fill")
                        .labelStyle(.iconOnly)
                    Label("彩色图标", systemImage: "flame.fill")
                        .foregroundStyle(.orange)
                }
            }

            DemoCard("Label + 自定义样式", note: "HStack 手工组合") {
                HStack(spacing: 6) {
                    Image(systemName: "bolt.circle.fill")
                        .imageScale(.large)
                    VStack(alignment: .leading) {
                        Text("快速充电")
                            .font(.subheadline.weight(.semibold))
                        Text("30 分钟充至 60%")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            DemoCard("LabeledContent") {
                LabeledContent("版本", value: "1.0 (27)")
                LabeledContent("设备") {
                    Text(UIDevice.current.model)
                        .foregroundStyle(.secondary)
                }
                LabeledContent {
                    ValuePill(text: "在线")
                } label: {
                    Label("状态", systemImage: "dot.radiowaves.left.and.right")
                }
            }
        }
    }
}

// MARK: - ControlGroup

private struct ControlGroupLabView: View {
    @State private var alignment: TextAlignment = .center
    @State private var bold = true
    @State private var italic = false

    var body: some View {
        DemoPage("ControlGroup", caption: "把多个控件组织成一组，配合不同 controlGroupStyle。") {
            DemoCard("默认") {
                ControlGroup {
                    Button { labLog("ControlGroup", "对齐左") } label: { Image(systemName: "text.alignleft") }
                    Button { labLog("ControlGroup", "对齐中") } label: { Image(systemName: "text.aligncenter") }
                    Button { labLog("ControlGroup", "对齐右") } label: { Image(systemName: "text.alignright") }
                }
            }

            DemoCard("菜单样式 controlGroupStyle(.menu)") {
                ControlGroup {
                    Toggle("粗体", isOn: $bold)
                    Toggle("斜体", isOn: $italic)
                }
                .controlGroupStyle(.menu)
            }

            DemoCard("导航样式 controlGroupStyle(.navigation)") {
                ControlGroup {
                    Button("上一页") { labLog("ControlGroup", "上一页") }
                    Button("下一页") { labLog("ControlGroup", "下一页") }
                }
                .controlGroupStyle(.navigation)
            }

            DemoCard("状态") {
                LabInfoRow(title: "粗体", value: bold ? "开" : "关")
                LabInfoRow(title: "斜体", value: italic ? "开" : "关")
            }
        }
    }
}
