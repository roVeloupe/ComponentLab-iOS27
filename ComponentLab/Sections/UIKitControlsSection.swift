//
//  UIKitControlsSection.swift
//  ComponentLab
//
//  UIKit 控件桥接：UIViewRepresentable 逐个演示
//  UISwitch / UISlider / UIStepper / UISegmentedControl / UIPageControl /
//  UIDatePicker / UIColorWell / UISearchBar / UIActivityIndicatorView /
//  UIProgressView / UIVisualEffectView / UIButton / UILabel / UITextField
//

import SwiftUI
import UIKit

extension Catalog {
    static let uikitControls = LabSection(
        id: "uikit.controls",
        title: "UIKit 控件",
        symbol: "square.stack.3d.up",
        summary: "用 UIViewRepresentable 把 UIKit 控件搬进 SwiftUI，验证混编与双向绑定。",
        items: [
            LabItem("uikit.basic", "基础控件（一）", "UISwitch / UISlider / UIStepper / UISegmentedControl / UIPageControl", keywords: ["uikit", "uiswitch", "uislider"]) { UIKitBasicOneLabView() },
            LabItem("uikit.basic2", "基础控件（二）", "UIDatePicker / UIColorWell / UISearchBar / 指示器 / 进度条", keywords: ["uidatepicker", "uisearchbar", "uiprogressview"]) { UIKitBasicTwoLabView() },
            LabItem("uikit.text", "按钮与文本控件", "UIButton.Configuration / UILabel / UITextField", keywords: ["uibutton", "uilabel", "uitextfield"]) { UIKitTextLabView() },
            LabItem("uikit.effect", "视觉效果视图", "UIVisualEffectView 毛玻璃", keywords: ["毛玻璃", "uivisualeffectview"]) { UIKitEffectLabView() }
        ]
    )
}

// MARK: - Representables

private struct SwitchRepresentable: UIViewRepresentable {
    @Binding var isOn: Bool

    func makeUIView(context: Context) -> UISwitch {
        let control = UISwitch()
        control.addTarget(context.coordinator, action: #selector(Coordinator.valueChanged(_:)), for: .valueChanged)
        return control
    }

    func updateUIView(_ uiView: UISwitch, context: Context) {
        uiView.isOn = isOn
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject {
        var parent: SwitchRepresentable
        init(_ parent: SwitchRepresentable) { self.parent = parent }
        @objc func valueChanged(_ sender: UISwitch) { parent.isOn = sender.isOn }
    }
}

private struct SliderRepresentable: UIViewRepresentable {
    @Binding var value: Double
    var range: ClosedRange<Double> = 0...1

    func makeUIView(context: Context) -> UISlider {
        let control = UISlider()
        control.minimumValue = Float(range.lowerBound)
        control.maximumValue = Float(range.upperBound)
        control.addTarget(context.coordinator, action: #selector(Coordinator.valueChanged(_:)), for: .valueChanged)
        return control
    }

    func updateUIView(_ uiView: UISlider, context: Context) {
        uiView.value = Float(value)
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject {
        var parent: SliderRepresentable
        init(_ parent: SliderRepresentable) { self.parent = parent }
        @objc func valueChanged(_ sender: UISlider) { parent.value = Double(sender.value) }
    }
}

private struct StepperRepresentable: UIViewRepresentable {
    @Binding var value: Double
    var stepValue: Double = 1
    var range: ClosedRange<Double> = 0...20

    func makeUIView(context: Context) -> UIStepper {
        let control = UIStepper()
        control.stepValue = stepValue
        control.minimumValue = range.lowerBound
        control.maximumValue = range.upperBound
        control.addTarget(context.coordinator, action: #selector(Coordinator.valueChanged(_:)), for: .valueChanged)
        return control
    }

    func updateUIView(_ uiView: UIStepper, context: Context) {
        uiView.value = value
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject {
        var parent: StepperRepresentable
        init(_ parent: StepperRepresentable) { self.parent = parent }
        @objc func valueChanged(_ sender: UIStepper) { parent.value = sender.value }
    }
}

private struct SegmentedRepresentable: UIViewRepresentable {
    @Binding var index: Int
    var titles: [String]

    func makeUIView(context: Context) -> UISegmentedControl {
        let control = UISegmentedControl(items: titles)
        control.selectedSegmentIndex = index
        control.addTarget(context.coordinator, action: #selector(Coordinator.valueChanged(_:)), for: .valueChanged)
        return control
    }

    func updateUIView(_ uiView: UISegmentedControl, context: Context) {
        uiView.selectedSegmentIndex = index
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject {
        var parent: SegmentedRepresentable
        init(_ parent: SegmentedRepresentable) { self.parent = parent }
        @objc func valueChanged(_ sender: UISegmentedControl) { parent.index = sender.selectedSegmentIndex }
    }
}

private struct PageControlRepresentable: UIViewRepresentable {
    @Binding var page: Int
    var numberOfPages: Int

    func makeUIView(context: Context) -> UIPageControl {
        let control = UIPageControl()
        control.numberOfPages = numberOfPages
        control.addTarget(context.coordinator, action: #selector(Coordinator.valueChanged(_:)), for: .valueChanged)
        return control
    }

    func updateUIView(_ uiView: UIPageControl, context: Context) {
        uiView.numberOfPages = numberOfPages
        uiView.currentPage = page
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject {
        var parent: PageControlRepresentable
        init(_ parent: PageControlRepresentable) { self.parent = parent }
        @objc func valueChanged(_ sender: UIPageControl) { parent.page = sender.currentPage }
    }
}

private struct DatePickerRepresentable: UIViewRepresentable {
    @Binding var date: Date

    func makeUIView(context: Context) -> UIDatePicker {
        let picker = UIDatePicker()
        picker.datePickerMode = .dateAndTime
        picker.preferredDatePickerStyle = .compact
        picker.addTarget(context.coordinator, action: #selector(Coordinator.valueChanged(_:)), for: .valueChanged)
        return picker
    }

    func updateUIView(_ uiView: UIDatePicker, context: Context) {
        uiView.date = date
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject {
        var parent: DatePickerRepresentable
        init(_ parent: DatePickerRepresentable) { self.parent = parent }
        @objc func valueChanged(_ sender: UIDatePicker) { parent.date = sender.date }
    }
}

private struct ColorWellRepresentable: UIViewRepresentable {
    @Binding var color: Color

    func makeUIView(context: Context) -> UIColorWell {
        let well = UIColorWell()
        well.supportsAlpha = true
        well.addTarget(context.coordinator, action: #selector(Coordinator.valueChanged(_:)), for: .valueChanged)
        return well
    }

    func updateUIView(_ uiView: UIColorWell, context: Context) {
        uiView.selectedColor = UIColor(color)
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject {
        var parent: ColorWellRepresentable
        init(_ parent: ColorWellRepresentable) { self.parent = parent }
        @objc func valueChanged(_ sender: UIColorWell) {
            if let selected = sender.selectedColor {
                parent.color = Color(uiColor: selected)
            }
        }
    }
}

private struct SearchBarRepresentable: UIViewRepresentable {
    @Binding var text: String
    var placeholder: String = "搜索"

    func makeUIView(context: Context) -> UISearchBar {
        let bar = UISearchBar()
        bar.placeholder = placeholder
        bar.delegate = context.coordinator
        bar.searchBarStyle = .minimal
        return bar
    }

    func updateUIView(_ uiView: UISearchBar, context: Context) {
        if uiView.text != text {
            uiView.text = text
        }
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject, UISearchBarDelegate {
        var parent: SearchBarRepresentable
        init(_ parent: SearchBarRepresentable) { self.parent = parent }

        func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
            parent.text = searchText
        }
    }
}

private struct ActivityIndicatorRepresentable: UIViewRepresentable {
    var style: UIActivityIndicatorView.Style = .medium
    var animating: Bool = true

    func makeUIView(context: Context) -> UIActivityIndicatorView {
        let view = UIActivityIndicatorView(style: style)
        view.hidesWhenStopped = false
        return view
    }

    func updateUIView(_ uiView: UIActivityIndicatorView, context: Context) {
        if animating {
            uiView.startAnimating()
        } else {
            uiView.stopAnimating()
        }
    }
}

private struct ProgressViewRepresentable: UIViewRepresentable {
    @Binding var progress: Float
    var tint: UIColor = .systemBlue

    func makeUIView(context: Context) -> UIProgressView {
        let view = UIProgressView(progressViewStyle: .default)
        view.progressTintColor = tint
        return view
    }

    func updateUIView(_ uiView: UIProgressView, context: Context) {
        uiView.progress = progress
    }
}

private struct ButtonRepresentable: UIViewRepresentable {
    let title: String
    let systemImage: String
    let action: () -> Void

    func makeUIView(context: Context) -> UIButton {
        var configuration = UIButton.Configuration.filled()
        configuration.title = title
        configuration.image = UIImage(systemName: systemImage)
        configuration.imagePadding = 6
        configuration.cornerStyle = .capsule
        let button = UIButton(configuration: configuration)
        button.addAction(UIAction { _ in action() }, for: .touchUpInside)
        return button
    }

    func updateUIView(_ uiView: UIButton, context: Context) {
        uiView.configuration?.title = title
    }
}

private struct LabelRepresentable: UIViewRepresentable {
    let text: String
    let font: UIFont
    let color: UIColor

    func makeUIView(context: Context) -> UILabel {
        let label = UILabel()
        label.numberOfLines = 0
        return label
    }

    func updateUIView(_ uiView: UILabel, context: Context) {
        let paragraph = NSMutableParagraphStyle()
        paragraph.lineSpacing = 4
        uiView.attributedText = NSAttributedString(
            string: text,
            attributes: [
                .font: font,
                .foregroundColor: color,
                .paragraphStyle: paragraph,
                .kern: 0.5
            ]
        )
    }
}

private struct TextFieldRepresentable: UIViewRepresentable {
    @Binding var text: String
    var placeholder: String = "UIKit UITextField"

    func makeUIView(context: Context) -> UITextField {
        let field = UITextField()
        field.placeholder = placeholder
        field.borderStyle = .roundedRect
        field.clearButtonMode = .whileEditing
        field.addTarget(context.coordinator, action: #selector(Coordinator.editingChanged(_:)), for: .editingChanged)
        return field
    }

    func updateUIView(_ uiView: UITextField, context: Context) {
        if uiView.text != text {
            uiView.text = text
        }
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject {
        var parent: TextFieldRepresentable
        init(_ parent: TextFieldRepresentable) { self.parent = parent }
        @objc func editingChanged(_ sender: UITextField) { parent.text = sender.text ?? "" }
    }
}

// MARK: - Pages

private struct UIKitBasicOneLabView: View {
    @State private var isOn = true
    @State private var sliderValue = 0.35
    @State private var stepperValue = 5.0
    @State private var segment = 1
    @State private var page = 1

    var body: some View {
        DemoPage("UIKit 基础控件（一）", caption: "UISwitch / UISlider / UIStepper / UISegmentedControl / UIPageControl") {
            DemoCard("UISwitch") {
                HStack {
                    Text("开关").font(.subheadline)
                    Spacer()
                    SwitchRepresentable(isOn: $isOn)
                }
            }

            DemoCard("UISlider") {
                VStack(alignment: .leading, spacing: 8) {
                    SliderRepresentable(value: $sliderValue, range: 0...1)
                    ValuePill(text: String(format: "%.2f", sliderValue))
                }
            }

            DemoCard("UIStepper") {
                HStack {
                    Text("计数 \(Int(stepperValue))").font(.subheadline)
                    Spacer()
                    StepperRepresentable(value: $stepperValue, stepValue: 1, range: 0...20)
                }
            }

            DemoCard("UISegmentedControl") {
                VStack(alignment: .leading, spacing: 8) {
                    SegmentedRepresentable(index: $segment, titles: ["日", "周", "月"])
                    LabInfoRow(title: "选中段", value: "\(segment)")
                }
            }

            DemoCard("UIPageControl") {
                VStack(spacing: 6) {
                    PageControlRepresentable(page: $page, numberOfPages: 5)
                    LabInfoRow(title: "当前页", value: "\(page)")
                }
            }
        }
        .onChange(of: isOn) { _, newValue in
            labLog("UISwitch", "isOn → \(newValue)")
        }
    }
}

private struct UIKitBasicTwoLabView: View {
    @State private var date = Date()
    @State private var color = Color.blue
    @State private var query = ""
    @State private var progress: Float = 0.4
    @State private var running = true

    var body: some View {
        DemoPage("UIKit 基础控件（二）", caption: "UIDatePicker / UIColorWell / UISearchBar / UIActivityIndicatorView / UIProgressView") {
            DemoCard("UIDatePicker") {
                HStack {
                    Text("时间").font(.subheadline)
                    Spacer()
                    DatePickerRepresentable(date: $date)
                }
            }

            DemoCard("UIColorWell") {
                HStack(spacing: 12) {
                    ColorWellRepresentable(color: $color)
                    RoundedRectangle(cornerRadius: 8)
                        .fill(color)
                        .frame(height: 40)
                }
            }

            DemoCard("UISearchBar") {
                VStack(alignment: .leading, spacing: 6) {
                    SearchBarRepresentable(text: $query, placeholder: "搜索点东西")
                    LabInfoRow(title: "输入", value: query.isEmpty ? "—" : query)
                }
            }

            DemoCard("UIActivityIndicatorView") {
                HStack(spacing: 18) {
                    ActivityIndicatorRepresentable(style: .medium, animating: running)
                    ActivityIndicatorRepresentable(style: .large, animating: running)
                    Spacer()
                    Toggle("转动", isOn: $running)
                        .labelsHidden()
                }
            }

            DemoCard("UIProgressView") {
                VStack(alignment: .leading, spacing: 8) {
                    ProgressViewRepresentable(progress: $progress, tint: .systemGreen)
                    Slider(value: $progress, in: 0...1)
                }
            }
        }
    }
}

private struct UIKitTextLabView: View {
    @State private var name = ""
    @State private var taps = 0

    var body: some View {
        DemoPage("UIKit 文本与按钮", caption: "UIButton.Configuration / UILabel 富文本 / UITextField") {
            DemoCard("UIButton") {
                HStack(spacing: 12) {
                    ButtonRepresentable(title: "点我", systemImage: "hand.tap") {
                        taps += 1
                        labLog("UIButton", "taps \(taps)")
                    }
                    ValuePill(text: "\(taps)")
                }
            }

            DemoCard("UILabel + NSAttributedString") {
                LabelRepresentable(
                    text: "这是 UILabel 渲染的富文本，包含自定义字距与行距。",
                    font: .systemFont(ofSize: 16, weight: .semibold),
                    color: .label
                )
                .frame(height: 50)
            }

            DemoCard("UITextField") {
                VStack(alignment: .leading, spacing: 8) {
                    TextFieldRepresentable(text: $name, placeholder: "输入点什么")
                        .frame(height: 36)
                    LabInfoRow(title: "内容", value: name.isEmpty ? "—" : name)
                }
            }
        }
    }
}

private struct UIKitEffectLabView: View {
    @State private var styleIndex = 0

    private let styles: [(String, UIBlurEffect.Style)] = [
        ("systemUltraThinMaterial", .systemUltraThinMaterial),
        ("systemThinMaterial", .systemThinMaterial),
        ("systemMaterial", .systemMaterial),
        ("systemThickMaterial", .systemThickMaterial)
    ]

    var body: some View {
        DemoPage("UIVisualEffectView", caption: "UIKit 毛玻璃容器，和 SwiftUI 的 .material 对照看。") {
            DemoCard("模糊样式") {
                Picker("样式", selection: $styleIndex) {
                    ForEach(styles.indices, id: \.self) { index in
                        Text(styles[index].0).tag(index)
                    }
                }
                .pickerStyle(.segmented)

                ZStack {
                    LinearGradient(colors: [.pink, .purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                    VisualEffectView(effect: UIBlurEffect(style: styles[styleIndex].1))
                        .overlay(
                            Text("UIVisualEffectView")
                                .font(.headline)
                                .padding(14)
                        )
                }
                .frame(height: 180)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("对照：SwiftUI material") {
                ZStack {
                    LinearGradient(colors: [.pink, .purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                    Text("SwiftUI .ultraThinMaterial")
                        .font(.headline)
                        .padding(14)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 10))
                }
                .frame(height: 120)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
        }
    }
}

private struct VisualEffectView: UIViewRepresentable {
    let effect: UIVisualEffect

    func makeUIView(context: Context) -> UIVisualEffectView {
        UIVisualEffectView(effect: effect)
    }

    func updateUIView(_ uiView: UIVisualEffectView, context: Context) {
        uiView.effect = effect
    }
}
