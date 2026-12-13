//
//  FrontierSection.swift
//  ComponentLab
//
//  前沿：iOS 26 起的 Liquid Glass 玻璃材质与玻璃按钮。
//  整个文件由 `#if compiler(>=6.2)` 包裹（Swift 6.2 = Xcode 26 起），
//  旧版 Xcode 直接跳过这部分，工程仍可编译。
//

#if compiler(>=6.2)
import SwiftUI

extension Catalog {
    static let frontier = LabSection(
        id: "frontier",
        title: "前沿 · iOS 26/27",
        symbol: "sparkles",
        summary: "Liquid Glass 玻璃材质、GlassEffectContainer 与玻璃按钮样式；运行期再按 iOS 26 做 #available 判断。",
        items: [
            LabItem("frontier.glass", "Liquid Glass", "glassEffect / GlassEffectContainer / glassEffectID", keywords: ["玻璃", "liquid glass", "glasseffect"]) { GlassLabView() },
            LabItem("frontier.glassbutton", "玻璃按钮", "buttonStyle(.glass) / .glassProminent", keywords: ["玻璃按钮", "glassbutton"]) { GlassButtonLabView() }
        ]
    )
}

// MARK: - Glass

private struct GlassLabView: View {
    var body: some View {
        DemoPage("Liquid Glass", caption: "iOS 26 引入的玻璃材质；低于 iOS 26 的系统会显示占位说明。") {
            if #available(iOS 26.0, *) {
                GlassContent()
            } else {
                ContentUnavailableView {
                    Label("需要 iOS 26 或更高版本", systemImage: "sparkles")
                } description: {
                    Text("当前系统不支持 Liquid Glass API。")
                }
            }
        }
    }
}

@available(iOS 26.0, *)
private struct GlassContent: View {
    @Namespace private var namespace
    @State private var spread = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            DemoCard("基础玻璃", note: "glassEffect(.regular, in: .rect(cornerRadius: 20))") {
                ZStack {
                    LinearGradient(colors: [.pink, .purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                    Text("玻璃卡片")
                        .font(.headline)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 16)
                        .glassEffect(.regular, in: .rect(cornerRadius: 20))
                }
                .frame(height: 150)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("着色与交互", note: ".regular.tint(_:) / .interactive()") {
                ZStack {
                    LinearGradient(colors: [.mint, .teal], startPoint: .leading, endPoint: .trailing)
                    HStack(spacing: 12) {
                        Text("Tint")
                            .padding(12)
                            .glassEffect(.regular.tint(.orange), in: .capsule)
                        Text("Interactive")
                            .padding(12)
                            .glassEffect(.regular.interactive(), in: .capsule)
                    }
                }
                .frame(height: 120)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("GlassEffectContainer", note: "容器内多个玻璃元素可以合并与分离") {
                ZStack {
                    LinearGradient(colors: [.indigo, .blue], startPoint: .top, endPoint: .bottom)
                    GlassEffectContainer(spacing: 18) {
                        HStack(spacing: spread ? 40 : 8) {
                            Image(systemName: "heart.fill")
                                .font(.title2)
                                .padding(14)
                                .glassEffect()
                                .glassEffectID("heart", in: namespace)
                            Image(systemName: "star.fill")
                                .font(.title2)
                                .padding(14)
                                .glassEffect()
                                .glassEffectID("star", in: namespace)
                            Image(systemName: "bolt.fill")
                                .font(.title2)
                                .padding(14)
                                .glassEffect()
                                .glassEffectID("bolt", in: namespace)
                        }
                        .foregroundStyle(.white)
                    }
                }
                .frame(height: 150)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

                Button(spread ? "收拢" : "散开") {
                    withAnimation(.spring(duration: 0.5, bounce: 0.3)) {
                        spread.toggle()
                    }
                }
                .buttonStyle(.bordered)
                .frame(maxWidth: .infinity)
            }

            DemoCard("说明") {
                Text("玻璃效果由系统按背景内容实时计算，截图/录屏下会退化为半透明材质。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - Glass buttons

private struct GlassButtonLabView: View {
    var body: some View {
        DemoPage("玻璃按钮", caption: "iOS 26 的 .glass / .glassProminent 按钮样式。") {
            if #available(iOS 26.0, *) {
                GlassButtonContent()
            } else {
                ContentUnavailableView {
                    Label("需要 iOS 26 或更高版本", systemImage: "capsule")
                } description: {
                    Text("当前系统不支持玻璃按钮样式。")
                }
            }
        }
    }
}

@available(iOS 26.0, *)
private struct GlassButtonContent: View {
    @State private var count = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            DemoCard("样式") {
                ZStack {
                    LinearGradient(colors: [.orange, .pink, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
                    VStack(spacing: 14) {
                        Button {
                            count += 1
                        } label: {
                            Label("玻璃按钮", systemImage: "sparkles")
                                .padding(.horizontal, 8)
                        }
                        .buttonStyle(.glass)

                        Button {
                            count += 1
                        } label: {
                            Label("强调玻璃按钮", systemImage: "bolt.fill")
                                .padding(.horizontal, 8)
                        }
                        .buttonStyle(.glassProminent)
                    }
                }
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("状态") {
                LabInfoRow(title: "点击次数", value: "\(count)")
            }
        }
    }
}
#endif
