//
//  GraphicsSection.swift
//  ComponentLab
//
//  图形绘制：Shape / Path / 渐变 / MeshGradient / Canvas / 滤镜与混合 /
//  SF Symbols / Image / AsyncImage / ImagePaint
//

import SwiftUI

extension Catalog {
    static let graphics = LabSection(
        id: "graphics",
        title: "绘制与图形",
        symbol: "paintpalette",
        summary: "形状、路径、五种渐变、Canvas 即时绘制、滤镜与混合模式、SF Symbols 动画、图片加载。",
        items: [
            LabItem("graphics.shape", "Shape & Path", "内置形状 / 自定义 Shape / Path 曲线", keywords: ["形状", "shape", "path"]) { ShapeLabView() },
            LabItem("graphics.gradient", "Gradient & MeshGradient", "线性 / 径向 / 角度 / 椭圆 / 网格渐变", keywords: ["渐变", "gradient", "meshgradient"]) { GradientLabView() },
            LabItem("graphics.canvas", "Canvas & TimelineView", "逐帧绘制 / GraphicsContext", keywords: ["canvas", "绘制", "timeline"]) { CanvasLabView() },
            LabItem("graphics.effects", "滤镜与混合", "blur / shadow / blendMode / mask / material", keywords: ["模糊", "混合", "滤镜"]) { EffectsLabView() },
            LabItem("graphics.symbols", "SF Symbols", "渲染模式 / symbolEffect / 变量色", keywords: ["符号", "symbols", "symboleffect"]) { SymbolLabView() },
            LabItem("graphics.image", "Image & AsyncImage", "系统图 / 网络图 / 占位 / 缩放", keywords: ["图片", "asyncimage"]) { ImageLabView() }
        ]
    )
}

// MARK: - Shape

private struct StarShape: Shape {
    var points: Int = 5
    var innerRatio: CGFloat = 0.42

    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.width, rect.height) / 2
        let angleStep = CGFloat.pi * 2 / CGFloat(points * 2)

        for index in 0..<(points * 2) {
            let radiusForPoint = index.isMultiple(of: 2) ? radius : radius * innerRatio
            let angle = CGFloat(index) * angleStep - CGFloat.pi / 2
            let point = CGPoint(
                x: center.x + cos(angle) * radiusForPoint,
                y: center.y + sin(angle) * radiusForPoint
            )
            if index == 0 {
                path.move(to: point)
            } else {
                path.addLine(to: point)
            }
        }
        path.closeSubpath()
        return path
    }
}

private struct ShapeLabView: View {
    var body: some View {
        DemoPage("Shape", caption: "内置形状、自定义 Shape、Path 曲线与描边样式。") {
            DemoCard("内置形状") {
                HStack(spacing: 10) {
                    Rectangle()
                        .fill(.blue.gradient)
                        .frame(width: 48, height: 48)
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(.green.gradient)
                        .frame(width: 48, height: 48)
                    Circle()
                        .fill(.orange.gradient)
                        .frame(width: 48, height: 48)
                    Ellipse()
                        .fill(.purple.gradient)
                        .frame(width: 56, height: 40)
                    Capsule()
                        .fill(.pink.gradient)
                        .frame(width: 56, height: 30)
                }
                .frame(maxWidth: .infinity)
            }

            DemoCard("UnevenRoundedRectangle", note: "iOS 17 起，四角可分别设置半径") {
                UnevenRoundedRectangle(
                    topLeadingRadius: 24,
                    bottomLeadingRadius: 4,
                    bottomTrailingRadius: 24,
                    topTrailingRadius: 4,
                    style: .continuous
                )
                .fill(.indigo.gradient)
                .frame(height: 90)
            }

            DemoCard("自定义 Shape") {
                StarShape()
                    .fill(.yellow.gradient)
                    .overlay(StarShape().stroke(.orange, lineWidth: 2))
                    .frame(width: 110, height: 110)
                    .frame(maxWidth: .infinity)
            }

            DemoCard("Path 曲线与描边", note: ".stroke / StrokeStyle(dash:)") {
                Canvas { context, size in
                    var path = Path()
                    path.move(to: CGPoint(x: 0, y: size.height))
                    path.addCurve(
                        to: CGPoint(x: size.width, y: 10),
                        control1: CGPoint(x: size.width * 0.3, y: 0),
                        control2: CGPoint(x: size.width * 0.7, y: size.height)
                    )
                    context.stroke(
                        path,
                        with: .linearGradient(
                            Gradient(colors: [.blue, .purple, .pink]),
                            startPoint: .zero,
                            endPoint: CGPoint(x: size.width, y: 0)
                        ),
                        style: StrokeStyle(lineWidth: 4, lineCap: .round, dash: [10, 6])
                    )
                }
                .frame(height: 120)
            }
        }
    }
}

// MARK: - Gradient

private struct GradientLabView: View {
    var body: some View {
        DemoPage("Gradient", caption: "五种渐变类型；MeshGradient 需要 iOS 18。") {
            DemoCard("LinearGradient") {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(height: 90)
            }

            DemoCard("RadialGradient") {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(
                        RadialGradient(
                            colors: [.white, .orange, .red],
                            center: .center,
                            startRadius: 2,
                            endRadius: 130
                        )
                    )
                    .frame(height: 90)
            }

            DemoCard("AngularGradient") {
                Circle()
                    .fill(AngularGradient(colors: [.red, .yellow, .green, .blue, .purple, .red], center: .center))
                    .frame(width: 110, height: 110)
                    .frame(maxWidth: .infinity)
            }

            DemoCard("EllipticalGradient + Gradient.Stop") {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(
                        EllipticalGradient(
                            stops: [
                                Gradient.Stop(color: .mint, location: 0),
                                Gradient.Stop(color: .teal, location: 0.55),
                                Gradient.Stop(color: .indigo, location: 1)
                            ]
                        )
                    )
                    .frame(height: 90)
            }

            DemoCard("MeshGradient", note: "iOS 18+，3×3 网格") {
                MeshGradient(
                    width: 3,
                    height: 3,
                    points: [
                        SIMD2<Float>(0, 0), SIMD2<Float>(0.5, 0), SIMD2<Float>(1, 0),
                        SIMD2<Float>(0, 0.5), SIMD2<Float>(0.55, 0.5), SIMD2<Float>(1, 0.5),
                        SIMD2<Float>(0, 1), SIMD2<Float>(0.5, 1), SIMD2<Float>(1, 1)
                    ],
                    colors: [
                        .pink, .purple, .indigo,
                        .orange, .pink, .blue,
                        .yellow, .mint, .teal
                    ]
                )
                .frame(height: 120)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
        }
    }
}

// MARK: - Canvas

private struct CanvasLabView: View {
    var body: some View {
        DemoPage("Canvas", caption: "Canvas 直接下笔绘制，配合 TimelineView 做逐帧动画。") {
            DemoCard("静态 Canvas") {
                Canvas { context, size in
                    let rect = CGRect(x: 20, y: 20, width: size.width - 40, height: size.height - 40)
                    context.fill(Path(roundedRect: rect, cornerRadius: 16), with: .color(.blue.opacity(0.12)))
                    context.stroke(Path(roundedRect: rect, cornerRadius: 16), with: .color(.blue), lineWidth: 2)

                    for index in 0..<5 {
                        let y = 34 + CGFloat(index) * 18
                        context.draw(
                            Text("Canvas 第 \(index + 1) 行")
                                .font(.caption)
                                .foregroundStyle(.blue),
                            at: CGPoint(x: size.width / 2, y: y)
                        )
                    }
                }
                .frame(height: 150)
            }

            DemoCard("TimelineView 动画", note: ".animation 每秒 60 帧驱动") {
                TimelineView(.animation) { timeline in
                    Canvas { context, size in
                        let time = timeline.date.timeIntervalSinceReferenceDate
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        let radius = min(size.width, size.height) / 2 - 12

                        var orbit = Path()
                        orbit.addEllipse(in: CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2))
                        context.stroke(orbit, with: .color(.secondary.opacity(0.3)), lineWidth: 1)

                        for index in 0..<3 {
                            let angle = time * (0.8 + Double(index) * 0.25) + Double(index)
                            let point = CGPoint(
                                x: center.x + cos(angle) * radius,
                                y: center.y + sin(angle) * radius
                            )
                            let dot = Path(ellipseIn: CGRect(x: point.x - 8, y: point.y - 8, width: 16, height: 16))
                            context.fill(dot, with: .color([.blue, .orange, .pink][index]))
                        }
                    }
                }
                .frame(height: 180)
                .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
            }
        }
    }
}

// MARK: - Effects

private struct EffectsLabView: View {
    @State private var blur: Double = 0
    @State private var opacity: Double = 1
    @State private var grayscale = false
    @State private var useBlend = false

    var body: some View {
        DemoPage("效果", caption: "模糊、阴影、透明度、灰度、混合模式与材质。") {
            DemoCard("可调效果") {
                VStack(spacing: 12) {
                    Text("ComponentLab")
                        .font(.title2.weight(.bold))
                        .padding(20)
                        .frame(maxWidth: .infinity)
                        .background(LinearGradient(colors: [.blue, .purple], startPoint: .leading, endPoint: .trailing))
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .blur(radius: blur)
                        .opacity(opacity)
                        .grayscale(grayscale ? 1 : 0)
                        .shadow(color: .purple.opacity(0.4), radius: 12, x: 0, y: 6)

                    HStack {
                        Text("模糊")
                        Slider(value: $blur, in: 0...12)
                    }
                    HStack {
                        Text("透明度")
                        Slider(value: $opacity, in: 0.2...1)
                    }
                    Toggle("灰度", isOn: $grayscale)
                    Toggle("混合模式 overlay", isOn: $useBlend)
                }
            }

            DemoCard("blendMode", note: "两个圆叠加，切换混合模式") {
                ZStack {
                    Circle().fill(Color.blue).frame(width: 90).offset(x: -22)
                    Circle().fill(Color.orange).frame(width: 90).offset(x: 22)
                        .blendMode(useBlend ? .overlay : .normal)
                }
                .frame(height: 130)
                .frame(maxWidth: .infinity)
                .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
            }

            DemoCard("mask + material") {
                ZStack {
                    LinearGradient(colors: [.mint, .teal, .blue], startPoint: .top, endPoint: .bottom)
                    Text("Material")
                        .font(.title3.weight(.semibold))
                        .padding(.horizontal, 22)
                        .padding(.vertical, 12)
                        .background(.ultraThinMaterial, in: Capsule())
                }
                .frame(height: 110)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .mask(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }

            DemoCard("颜色调整") {
                HStack(spacing: 10) {
                    ForEach(Array(["原色", "饱和", "对比", "色相"]).indices, id: \.self) { index in
                        VStack(spacing: 4) {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.cyan)
                                .frame(height: 50)
                                .saturation(index == 1 ? 3 : 1)
                                .contrast(index == 2 ? 2 : 1)
                                .hueRotation(.degrees(index == 3 ? 120 : 0))
                            Text(["原色", "饱和", "对比", "色相"][index]).font(.caption2)
                        }
                    }
                }
            }
        }
    }
}

// MARK: - Symbols

private struct SymbolLabView: View {
    @State private var bounceTrigger = 0
    @State private var isActive = true
    @State private var symbolIndex = 0

    private let symbolNames = ["star.fill", "heart.fill", "bolt.fill", "cloud.sun.fill"]

    var body: some View {
        DemoPage("SF Symbols", caption: "渲染模式、权重、变量色与 symbolEffect。") {
            DemoCard("渲染模式") {
                HStack(spacing: 18) {
                    Image(systemName: "cloud.sun.rain.fill")
                        .symbolRenderingMode(.monochrome)
                    Image(systemName: "cloud.sun.rain.fill")
                        .symbolRenderingMode(.hierarchical)
                    Image(systemName: "cloud.sun.rain.fill")
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(.blue, .yellow, .teal)
                    Image(systemName: "cloud.sun.rain.fill")
                        .symbolRenderingMode(.multicolor)
                }
                .font(.system(size: 34))
            }

            DemoCard("权重与尺寸") {
                HStack(spacing: 14) {
                    Image(systemName: "wifi").fontWeight(.ultraLight)
                    Image(systemName: "wifi").fontWeight(.regular)
                    Image(systemName: "wifi").fontWeight(.bold)
                    Image(systemName: "wifi").fontWeight(.black)
                }
                .font(.title2)
            }

            DemoCard("symbolEffect", note: "bounce / pulse / variableColor") {
                HStack(spacing: 26) {
                    Image(systemName: "bell.fill")
                        .font(.title)
                        .symbolEffect(.bounce, value: bounceTrigger)
                    Image(systemName: "waveform")
                        .font(.title)
                        .symbolEffect(.variableColor.iterative, isActive: isActive)
                    Image(systemName: "arrow.triangle.2.circlepath")
                        .font(.title)
                        .symbolEffect(.rotate, isActive: isActive)
                }
                HStack {
                    Button("触发 bounce") {
                        bounceTrigger += 1
                        labLog("SF Symbols", "bounce #\(bounceTrigger)")
                    }
                    .buttonStyle(.bordered)
                    Toggle("循环动画", isOn: $isActive)
                        .labelsHidden()
                }
            }

            DemoCard("contentTransition") {
                HStack(spacing: 14) {
                    Image(systemName: symbolNames[symbolIndex])
                        .font(.system(size: 40))
                        .foregroundStyle(.pink)
                        .contentTransition(.symbolEffect(.replace))
                    Button("换一个") {
                        withAnimation {
                            symbolIndex = (symbolIndex + 1) % symbolNames.count
                        }
                    }
                    .buttonStyle(.bordered)
                }
            }
        }
    }
}

// MARK: - Image

private struct ImageLabView: View {
    private let remoteURL = URL(string: "https://picsum.photos/600/400")!

    var body: some View {
        DemoPage("Image", caption: "系统符号图、网络图加载与占位；需要网络才能看到真实照片。") {
            DemoCard("Image(systemName:)") {
                HStack(spacing: 18) {
                    Image(systemName: "photo.on.rectangle.angled")
                        .font(.system(size: 44))
                    Image(systemName: "sparkles")
                        .font(.system(size: 44))
                        .foregroundStyle(.yellow)
                    Image(systemName: "flame.fill")
                        .font(.system(size: 44))
                        .foregroundStyle(.orange.gradient)
                }
            }

            DemoCard("AsyncImage 相位") {
                AsyncImage(url: remoteURL) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                            .frame(height: 160)
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(height: 160)
                            .clipped()
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    case .failure:
                        ContentUnavailableView("加载失败", systemImage: "wifi.exclamationmark")
                            .frame(height: 160)
                    @unknown default:
                        EmptyView()
                    }
                }
            }

            DemoCard("ImagePaint 平铺") {
                Rectangle()
                    .fill(ImagePaint(image: Image(systemName: "star.fill"), scale: 0.25))
                    .frame(height: 80)
                    .foregroundStyle(.indigo)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            DemoCard("缩放与插值") {
                Image(systemName: "circle.grid.cross")
                    .resizable()
                    .interpolation(.high)
                    .antialiased(true)
                    .scaledToFit()
                    .frame(width: 60, height: 60)
                    .foregroundStyle(.teal)
            }
        }
    }
}
