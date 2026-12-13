//
//  UIKitExtrasSection.swift
//  ComponentLab
//
//  UIKit 里 SwiftUI 没有直接对应物的组件：UIAlertController、UIActivityViewController、
//  UIPickerView、UIRefreshControl、手势识别器全家桶、CALayer / UIViewPropertyAnimator。
//

import SwiftUI
import UIKit

extension Catalog {
    static let uikitExtras = LabSection(
        id: "uikit.extras",
        title: "UIKit 补充组件",
        symbol: "square.stack.3d.up",
        summary: "系统弹窗、分享面板、选择器、下拉刷新、UIGestureRecognizer、CALayer 动画与 UIViewPropertyAnimator。",
        items: [
            LabItem("uikit.alert", "UIAlertController", "系统弹窗与动作表（含 iPad 适配）", keywords: ["uialertcontroller", "弹窗"]) { AlertControllerLabView() },
            LabItem("uikit.activity", "UIActivityViewController", "系统分享面板", keywords: ["分享", "activity"]) { ActivityViewLabView() },
            LabItem("uikit.picker", "UIPickerView", "滚轮选择器", keywords: ["picker", "滚轮"]) { PickerViewLabView() },
            LabItem("uikit.refresh", "UIRefreshControl", "UITableView 下拉刷新", keywords: ["下拉刷新", "refreshcontrol"]) { RefreshControlLabView() },
            LabItem("uikit.gestures", "UIGestureRecognizer 全家桶", "点按/长按/拖拽/捏合/旋转/轻扫/边缘", keywords: ["手势", "gesturerecognizer"]) { GestureSetLabView() },
            LabItem("uikit.layers", "CALayer 动画", "CAGradientLayer / CAEmitterLayer / CAKeyframeAnimation", keywords: ["calayer", "粒子"]) { LayerLabView() },
            LabItem("uikit.property", "UIViewPropertyAnimator", "可暂停、可反向的 UIView 动画", keywords: ["propertyanimator", "动画"]) { PropertyAnimatorLabView() }
        ]
    )
}

// MARK: - 通用：把 UIViewController 嵌进 SwiftUI

private struct ControllerHost<Controller: UIViewController>: UIViewControllerRepresentable {
    let make: () -> Controller
    var update: (Controller) -> Void = { _ in }

    func makeUIViewController(context: Context) -> Controller { make() }
    func updateUIViewController(_ controller: Controller, context: Context) { update(controller) }
}

// MARK: - UIAlertController

private struct AlertControllerLabView: View {
    @State private var trigger = 0
    @State private var style: UIAlertController.Style = .alert
    @State private var result = "—"

    var body: some View {
        DemoPage("UIAlertController", caption: "UIKit 的弹窗与动作表；这里把它挂在真实的 UIViewController 上呈现。") {
            DemoCard("样式") {
                Picker("样式", selection: $style) {
                    Text("Alert").tag(UIAlertController.Style.alert)
                    Text("ActionSheet").tag(UIAlertController.Style.actionSheet)
                }
                .pickerStyle(.segmented)

                Button("弹出") {
                    trigger += 1
                    labLog("UIAlertController", "present \(style == .alert ? "alert" : "actionSheet")")
                }
                .buttonStyle(.borderedProminent)

                LabInfoRow(title: "用户选择", value: result)

                ControllerHost(make: { UIViewController() }) { controller in
                    guard trigger > 0, trigger != controller.view.tag, controller.view.window != nil else { return }
                    controller.view.tag = trigger
                    let alert = UIAlertController(title: "UIKit 弹窗", message: "由 UIAlertController 呈现", preferredStyle: style)
                    alert.addAction(UIAlertAction(title: "取消", style: .cancel) { _ in
                        result = "取消"
                    })
                    alert.addAction(UIAlertAction(title: "确定", style: .default) { _ in
                        result = "确定"
                    })
                    alert.addAction(UIAlertAction(title: "删除", style: .destructive) { _ in
                        result = "删除"
                    })
                    if let popover = alert.popoverPresentationController {
                        popover.sourceView = controller.view
                        popover.sourceRect = CGRect(x: controller.view.bounds.midX, y: controller.view.bounds.midY, width: 1, height: 1)
                        popover.permittedArrowDirections = []
                    }
                    controller.present(alert, animated: true)
                }
                .frame(height: 0)
            }
        }
    }
}

// MARK: - UIActivityViewController

private struct ActivityViewLabView: View {
    @State private var trigger = 0
    @State private var lastActivity = "—"

    private var items: [Any] {
        ["ComponentLab 分享测试", URL(string: "https://github.com/roVeloupe/ComponentLab-iOS27") as Any]
    }

    var body: some View {
        DemoPage("UIActivityViewController", caption: "系统分享面板，自动列出 AirDrop、信息、拷贝等。") {
            DemoCard("分享") {
                Button("打开分享面板") {
                    trigger += 1
                    labLog("UIActivityViewController", "present")
                }
                .buttonStyle(.borderedProminent)

                LabInfoRow(title: "完成动作", value: lastActivity)

                ControllerHost(make: { UIViewController() }) { controller in
                    guard trigger > 0, trigger != controller.view.tag, controller.view.window != nil else { return }
                    controller.view.tag = trigger
                    let activity = UIActivityViewController(activityItems: items, applicationActivities: nil)
                    activity.completionWithItemsHandler = { type, completed, _, _ in
                        lastActivity = completed ? (type?.rawValue ?? "完成") : "取消"
                    }
                    if let popover = activity.popoverPresentationController {
                        popover.sourceView = controller.view
                        popover.sourceRect = CGRect(x: controller.view.bounds.midX, y: controller.view.bounds.midY, width: 1, height: 1)
                        popover.permittedArrowDirections = []
                    }
                    controller.present(activity, animated: true)
                }
                .frame(height: 0)
            }
        }
    }
}

// MARK: - UIPickerView

private struct PickerViewLabView: View {
    @State private var selection = "SwiftUI"

    private let options = ["SwiftUI", "UIKit", "WidgetKit", "ActivityKit", "Charts", "MapKit"]

    var body: some View {
        DemoPage("UIPickerView", caption: "经典滚轮选择器，通过 delegate / dataSource 驱动。") {
            DemoCard("单列滚轮") {
                PickerHost(options: options, selection: $selection)
                    .frame(height: 160)

                LabInfoRow(title: "选中", value: selection)
            }
        }
    }
}

private struct PickerHost: UIViewRepresentable {
    let options: [String]
    @Binding var selection: String

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    func makeUIView(context: Context) -> UIPickerView {
        let picker = UIPickerView()
        picker.dataSource = context.coordinator
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIView(_ picker: UIPickerView, context: Context) {
        if let index = options.firstIndex(of: selection), picker.selectedRow(inComponent: 0) != index {
            picker.selectRow(index, inComponent: 0, animated: false)
        }
    }

    final class Coordinator: NSObject, UIPickerViewDataSource, UIPickerViewDelegate {
        private let parent: PickerHost

        init(_ parent: PickerHost) { self.parent = parent }

        func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }
        func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { parent.options.count }
        func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? { parent.options[row] }
        func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
            parent.selection = parent.options[row]
            labLog("UIPickerView", parent.options[row])
        }
    }
}

// MARK: - UIRefreshControl

private struct RefreshControlLabView: View {
    @State private var count = 0
    @State private var lastRefresh = "还没刷新"

    var body: some View {
        DemoPage("UIRefreshControl", caption: "UITableView 的下拉刷新控件。") {
            DemoCard("下拉试试") {
                RefreshTable(count: count, lastRefresh: lastRefresh) {
                    count += 1
                    lastRefresh = Date().formatted(date: .omitted, time: .standard)
                    labLog("UIRefreshControl", "第 \(count) 次刷新")
                }
                .frame(height: 300)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                LabInfoRow(title: "刷新次数", value: "\(count)")
            }
        }
    }
}

private struct RefreshTable: UIViewRepresentable {
    let count: Int
    let lastRefresh: String
    let onRefresh: () -> Void

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    func makeUIView(context: Context) -> UITableView {
        let table = UITableView(frame: .zero, style: .plain)
        table.dataSource = context.coordinator
        table.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        let control = UIRefreshControl()
        control.addTarget(context.coordinator, action: #selector(Coordinator.refresh(_:)), for: .valueChanged)
        table.refreshControl = control
        return table
    }

    func updateUIView(_ table: UITableView, context: Context) {
        context.coordinator.parent = self
        table.reloadData()
    }

    final class Coordinator: NSObject, UITableViewDataSource {
        var parent: RefreshTable

        init(_ parent: RefreshTable) { self.parent = parent }

        @objc func refresh(_ control: UIRefreshControl) {
            parent.onRefresh()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                control.endRefreshing()
            }
        }

        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 12 }

        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
            var content = cell.defaultContentConfiguration()
            content.text = "第 \(indexPath.row) 行"
            content.secondaryText = "最近刷新：\(parent.lastRefresh)"
            cell.contentConfiguration = content
            return cell
        }
    }
}

// MARK: - 手势识别器全家桶

private struct GestureSetLabView: View {
    private static let names = ["点按", "双击", "长按", "拖拽", "捏合", "旋转", "轻扫", "边缘"]

    @State private var fired: [String: Int] = [:]

    var body: some View {
        DemoPage("UIGestureRecognizer", caption: "八种识别器挂在同一个 UIView 上，命中即计数。") {
            DemoCard("在方块上做手势") {
                GesturePad(store: $fired)
                    .frame(height: 240)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

                ForEach(Self.names, id: \.self) { name in
                    LabInfoRow(title: name, value: "\(fired[name] ?? 0) 次")
                }
            }
        }
    }
}

private struct GesturePad: UIViewRepresentable {
    @Binding var store: [String: Int]

    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .secondarySystemBackground
        view.isMultipleTouchEnabled = true

        func add(_ recognizer: UIGestureRecognizer, name: String) {
            recognizer.addTarget(context.coordinator, action: #selector(Coordinator.handle(_:)))
            context.coordinator.names[ObjectIdentifier(recognizer)] = name
            view.addGestureRecognizer(recognizer)
        }

        add(UITapGestureRecognizer(), name: "点按")
        let doubleTap = UITapGestureRecognizer()
        doubleTap.numberOfTapsRequired = 2
        add(doubleTap, name: "双击")
        add(UILongPressGestureRecognizer(), name: "长按")
        add(UIPanGestureRecognizer(), name: "拖拽")
        add(UIPinchGestureRecognizer(), name: "捏合")
        add(UIRotationGestureRecognizer(), name: "旋转")
        let swipe = UISwipeGestureRecognizer()
        swipe.direction = .right
        add(swipe, name: "轻扫")
        let edge = UIScreenEdgePanGestureRecognizer()
        edge.edges = .left
        add(edge, name: "边缘")

        let label = UILabel()
        label.text = "在此区域做手势\n轻扫需向右，边缘需从左边缘开始"
        label.numberOfLines = 0
        label.textAlignment = .center
        label.font = .preferredFont(forTextStyle: .footnote)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            label.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 16)
        ])
        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        context.coordinator.parent = self
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject {
        var parent: GesturePad
        var names: [ObjectIdentifier: String] = [:]

        init(_ parent: GesturePad) { self.parent = parent }

        @objc func handle(_ recognizer: UIGestureRecognizer) {
            guard let name = names[ObjectIdentifier(recognizer)] else { return }
            switch recognizer.state {
            case .ended, .recognized:
                parent.store[name, default: 0] += 1
                labLog("UIGestureRecognizer", name)
            default:
                break
            }
        }
    }
}

// MARK: - CALayer

private struct LayerLabView: View {
    var body: some View {
        DemoPage("CALayer 动画", caption: "渐变层、粒子层与关键帧动画，全部由 Core Animation 驱动。") {
            DemoCard("CAGradientLayer + 关键帧") {
                LayerCanvas()
                    .frame(height: 220)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("CAEmitterLayer") {
                Text("上面那张图里的下落圆点是 CAEmitterLayer 发射的粒子。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

private struct LayerCanvas: UIViewRepresentable {
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .black
        view.clipsToBounds = true

        let gradient = CAGradientLayer()
        gradient.colors = [UIColor.systemIndigo.cgColor, UIColor.systemPink.cgColor, UIColor.systemTeal.cgColor]
        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint = CGPoint(x: 1, y: 1)
        gradient.frame = CGRect(x: 0, y: 0, width: 400, height: 220)
        gradient.name = "gradient"
        view.layer.addSublayer(gradient)

        let emitter = CAEmitterLayer()
        emitter.emitterPosition = CGPoint(x: 200, y: -10)
        emitter.emitterSize = CGSize(width: 320, height: 2)
        emitter.emitterShape = .line
        let cell = CAEmitterCell()
        cell.contents = Self.dotImage().cgImage
        cell.birthRate = 18
        cell.lifetime = 6
        cell.velocity = 60
        cell.velocityRange = 30
        cell.yAcceleration = 40
        cell.scale = 0.4
        cell.scaleRange = 0.2
        cell.alphaSpeed = -0.15
        cell.color = UIColor.white.cgColor
        emitter.emitterCells = [cell]
        emitter.name = "emitter"
        view.layer.addSublayer(emitter)

        let keyframe = CAKeyframeAnimation(keyPath: "position.y")
        keyframe.values = [110, 80, 140, 110]
        keyframe.keyTimes = [0, 0.3, 0.7, 1]
        keyframe.duration = 3
        keyframe.repeatCount = .infinity
        let ball = CALayer()
        ball.frame = CGRect(x: 24, y: 100, width: 18, height: 18)
        ball.cornerRadius = 9
        ball.backgroundColor = UIColor.white.cgColor
        ball.add(keyframe, forKey: "bounce")
        view.layer.addSublayer(ball)

        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        uiView.layer.sublayers?.first(where: { $0.name == "gradient" })?.frame = uiView.bounds
        (uiView.layer.sublayers?.first(where: { $0.name == "emitter" }) as? CAEmitterLayer)?.emitterPosition = CGPoint(x: uiView.bounds.midX, y: -10)
        CATransaction.commit()
    }

    private static func dotImage() -> UIImage {
        let size = CGSize(width: 12, height: 12)
        return UIGraphicsImageRenderer(size: size).image { context in
            UIColor.white.setFill()
            context.cgContext.fillEllipse(in: CGRect(origin: .zero, size: size))
        }
    }
}

// MARK: - UIViewPropertyAnimator

private struct PropertyAnimatorLabView: View {
    var body: some View {
        DemoPage("UIViewPropertyAnimator", caption: "可暂停、可反向、可交互打断的 UIView 动画。") {
            DemoCard("暂停 / 继续 / 反向") {
                AnimatorCanvas()
                    .frame(height: 240)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
        }
    }
}

private struct AnimatorCanvas: UIViewRepresentable {
    func makeUIView(context: Context) -> UIView {
        let container = UIView()
        container.backgroundColor = .secondarySystemBackground

        let box = UIView(frame: CGRect(x: 20, y: 90, width: 60, height: 60))
        box.backgroundColor = .systemBlue
        box.layer.cornerRadius = 14
        box.tag = 1
        container.addSubview(box)

        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 8
        stack.distribution = .fillEqually
        for (title, action) in [("播放", #selector(Coordinator.play)), ("暂停", #selector(Coordinator.pause)), ("反向", #selector(Coordinator.reverse))] {
            let button = UIButton(type: .system)
            button.setTitle(title, for: .normal)
            button.addTarget(context.coordinator, action: action, for: .touchUpInside)
            stack.addArrangedSubview(button)
        }
        stack.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 12),
            stack.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -12),
            stack.bottomAnchor.constraint(equalTo: container.safeAreaLayoutGuide.bottomAnchor, constant: -8),
            stack.heightAnchor.constraint(equalToConstant: 34)
        ])
        return container
    }

    func updateUIView(_ uiView: UIView, context: Context) {}

    func makeCoordinator() -> Coordinator { Coordinator() }

    final class Coordinator: NSObject {
        private var animator: UIViewPropertyAnimator?

        private func box(in view: UIView) -> UIView? { view.viewWithTag(1) }

        @objc func play(_ sender: UIButton) {
            guard let container = sender.superview?.superview, let box = box(in: container) else { return }
            if let animator, animator.isRunning { return }
            let target = box.frame.minX > container.bounds.midX ? 20.0 : container.bounds.width - 80
            let animator = UIViewPropertyAnimator(duration: 1.4, dampingRatio: 0.6) {
                box.frame.origin.x = target
                box.transform = CGAffineTransform(rotationAngle: .pi / 6)
            }
            animator.addCompletion { _ in
                box.transform = .identity
            }
            animator.startAnimation()
            self.animator = animator
            labLog("UIViewPropertyAnimator", "play → \(Int(target))")
        }

        @objc func pause(_ sender: UIButton) {
            guard let animator else { return }
            if animator.isRunning {
                animator.pauseAnimation()
                labLog("UIViewPropertyAnimator", "paused")
            } else {
                animator.startAnimation()
                labLog("UIViewPropertyAnimator", "resumed")
            }
        }

        @objc func reverse(_ sender: UIButton) {
            animator?.isReversed.toggle()
            labLog("UIViewPropertyAnimator", "reversed = \(animator?.isReversed ?? false)")
        }
    }
}
