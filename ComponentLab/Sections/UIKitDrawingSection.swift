//
//  UIKitDrawingSection.swift
//  ComponentLab
//
//  UIKit 绘制与动画：UIGraphicsImageRenderer / UIView.animate(spring)
//

import SwiftUI
import UIKit

extension Catalog {
    static let uikitDrawing = LabSection(
        id: "uikit.drawing",
        title: "UIKit 绘制",
        symbol: "scribble.variable",
        summary: "Core Graphics 位图绘制与 UIKit 弹簧动画，验证两条渲染管线的互操作。",
        items: [
            LabItem("uikit.renderer", "UIGraphicsImageRenderer", "渐变 + 文字合成位图", keywords: ["绘图", "coregraphics", "位图"]) { RendererLabView() },
            LabItem("uikit.animate", "UIView.animate", "弹簧动画 / transform 变化", keywords: ["uikit动画", "spring", "transform"]) { UIViewAnimateLabView() }
        ]
    )
}

// MARK: - Renderer

private struct RendererLabView: View {
    @State private var image: UIImage?

    var body: some View {
        DemoPage("UIGraphicsImageRenderer", caption: "用 Core Graphics 画一张图，再交给 SwiftUI Image 显示。") {
            DemoCard("合成位图") {
                Group {
                    if let image {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                    } else {
                        ProgressView()
                    }
                }
                .frame(height: 200)
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("说明") {
                Text("绘制流程：CGGradient 铺底 → NSString.draw 写字 → 返回 UIImage。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .task {
            if image == nil {
                image = RendererLabView.makeImage(size: CGSize(width: 600, height: 320))
                labLog("UIGraphicsImageRenderer", "生成位图完成")
            }
        }
    }

    private static func makeImage(size: CGSize) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: size)
        return renderer.image { context in
            let cgContext = context.cgContext
            let colors = [UIColor.systemPink.cgColor, UIColor.systemIndigo.cgColor] as CFArray
            if let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: [0, 1]) {
                cgContext.drawLinearGradient(
                    gradient,
                    start: .zero,
                    end: CGPoint(x: size.width, y: size.height),
                    options: []
                )
            }

            let title = "UIGraphicsImageRenderer" as NSString
            let titleAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.boldSystemFont(ofSize: 34),
                .foregroundColor: UIColor.white
            ]
            let titleSize = title.size(withAttributes: titleAttributes)
            title.draw(
                at: CGPoint(x: (size.width - titleSize.width) / 2, y: (size.height - titleSize.height) / 2),
                withAttributes: titleAttributes
            )

            let subtitle = "Core Graphics → UIImage → SwiftUI" as NSString
            let subtitleAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 20, weight: .medium),
                .foregroundColor: UIColor.white.withAlphaComponent(0.85)
            ]
            let subtitleSize = subtitle.size(withAttributes: subtitleAttributes)
            subtitle.draw(
                at: CGPoint(x: (size.width - subtitleSize.width) / 2, y: (size.height - subtitleSize.height) / 2 + 44),
                withAttributes: subtitleAttributes
            )
        }
    }
}

// MARK: - UIView.animate

private struct AnimatedBoxRepresentable: UIViewRepresentable {
    var expanded: Bool

    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .systemIndigo
        view.layer.cornerRadius = 18
        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        UIView.animate(
            withDuration: 0.55,
            delay: 0,
            usingSpringWithDamping: 0.62,
            initialSpringVelocity: 0.4,
            options: [.allowUserInteraction, .beginFromCurrentState]
        ) {
            uiView.transform = expanded ? CGAffineTransform(scaleX: 1.25, y: 1.25).rotated(by: .pi / 12) : .identity
        }
    }
}

private struct UIViewAnimateLabView: View {
    @State private var expanded = false

    var body: some View {
        DemoPage("UIView.animate", caption: "在 SwiftUI 里驱动 UIKit 的弹簧动画。") {
            DemoCard("弹簧 + 旋转") {
                ZStack {
                    AnimatedBoxRepresentable(expanded: expanded)
                        .frame(width: 120, height: 120)
                }
                .frame(height: 220)
                .frame(maxWidth: .infinity)
                .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
            }

            DemoCard("控制") {
                Button(expanded ? "还原" : "放大旋转") {
                    expanded.toggle()
                    labLog("UIView.animate", "expanded → \(expanded)")
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity)
            }
        }
    }
}
