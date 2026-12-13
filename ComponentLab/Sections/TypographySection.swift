//
//  TypographySection.swift
//  ComponentLab
//
//  文本：字体样式 / 权重 / 设计 / 宽度 / 文本修饰 / AttributedString /
//  Markdown / 日期与数字格式化
//

import SwiftUI
import Foundation

extension Catalog {
    static let typography = LabSection(
        id: "typography",
        title: "排版与文本",
        symbol: "textformat",
        summary: "Dynamic Type 全部文本样式、字体设计、文本修饰、富文本与格式化输出。",
        items: [
            LabItem("typography.font", "Font 文本样式", "11 种文本样式 / 权重 / design / width", keywords: ["字体", "font", "dynamictype"]) { FontLabView() },
            LabItem("typography.text", "Text 修饰符", "行数 / 截断 / 字距 / 下划线 / 缩放", keywords: ["文本", "text", "kerning"]) { TextModifierLabView() },
            LabItem("typography.attributed", "AttributedString & Markdown", "富文本属性 / 内联 Markdown", keywords: ["富文本", "attributedstring", "markdown"]) { AttributedLabView() },
            LabItem("typography.format", "日期 / 数字 / 度量格式化", "Text(date:) / FormatStyle / Duration", keywords: ["格式化", "format", "日期"]) { FormatLabView() }
        ]
    )
}

// MARK: - Font

private struct FontLabView: View {
    var body: some View {
        DemoPage("Font", caption: "系统文本样式会跟随 Dynamic Type 缩放。") {
            DemoCard("文本样式") {
                VStack(alignment: .leading, spacing: 6) {
                    Text("largeTitle").font(.largeTitle)
                    Text("title").font(.title)
                    Text("title2").font(.title2)
                    Text("title3").font(.title3)
                    Text("headline").font(.headline)
                    Text("subheadline").font(.subheadline)
                    Text("body").font(.body)
                    Text("callout").font(.callout)
                    Text("footnote").font(.footnote)
                    Text("caption").font(.caption)
                    Text("caption2").font(.caption2)
                }
            }

            DemoCard("权重 fontWeight") {
                VStack(alignment: .leading, spacing: 4) {
                    Text("ultraLight").fontWeight(.ultraLight)
                    Text("light").fontWeight(.light)
                    Text("regular").fontWeight(.regular)
                    Text("medium").fontWeight(.medium)
                    Text("semibold").fontWeight(.semibold)
                    Text("bold").fontWeight(.bold)
                    Text("heavy").fontWeight(.heavy)
                    Text("black").fontWeight(.black)
                }
                .font(.title3)
            }

            DemoCard("设计 fontDesign") {
                HStack(spacing: 14) {
                    Text("默认").fontDesign(.default)
                    Text("圆体").fontDesign(.rounded)
                    Text("衬线").fontDesign(.serif)
                    Text("等宽").fontDesign(.monospaced)
                }
                .font(.title3)
            }

            DemoCard("宽度 fontWidth + 数字") {
                VStack(alignment: .leading, spacing: 6) {
                    Text("condensed 窄体").fontWidth(.condensed)
                    Text("standard 标准").fontWidth(.standard)
                    Text("expanded 宽体").fontWidth(.expanded)
                    Text("订单号 20261213 8842")
                        .font(.body.monospacedDigit())
                }
                .font(.body)
            }

            DemoCard("自定义字号") {
                Text("system(size: 28, weight: .semibold, design: .rounded)")
                    .font(.system(size: 28, weight: .semibold, design: .rounded))
            }
        }
    }
}

// MARK: - Text modifiers

private struct TextModifierLabView: View {
    private let longText = "这是一段比较长的文本，用来演示行数限制、截断方式、字距、行距以及最小缩放比例等修饰符。"

    var body: some View {
        DemoPage("Text", caption: "文本修饰符对排版的实际影响。") {
            DemoCard("行数与截断") {
                VStack(alignment: .leading, spacing: 8) {
                    Text(longText)
                        .lineLimit(1)
                    Text(longText)
                        .lineLimit(2)
                        .truncationMode(.middle)
                    Text(longText)
                        .lineLimit(2)
                        .truncationMode(.tail)
                }
                .font(.footnote)
            }

            DemoCard("字距与行距") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("默认字距").tracking(0)
                    Text("tracking 4").tracking(4)
                    Text("kerning 3").kerning(3)
                    Text("lineSpacing 10 的第一行\nlineSpacing 10 的第二行").lineSpacing(10)
                    Text("baselineOffset 6").baselineOffset(6)
                }
                .font(.subheadline)
            }

            DemoCard("装饰") {
                VStack(alignment: .leading, spacing: 6) {
                    Text("粗体").bold()
                    Text("斜体").italic()
                    Text("下划线").underline()
                    Text("删除线").strikethrough(true, color: .red)
                    Text("全部大写 uppercase").textCase(.uppercase)
                    Text("彩色与渐变").foregroundStyle(.pink.gradient)
                }
                .font(.subheadline)
            }

            DemoCard("缩放与对齐") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("这一行会被缩小到一行里显示，minimumScaleFactor 0.6")
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                        .allowsTightening(true)
                    Text(longText)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                }
                .font(.footnote)
            }

            DemoCard("可选中文本 textSelection") {
                Text("长按这段文字可以选中并复制。")
                    .textSelection(.enabled)
                    .font(.footnote)
            }
        }
    }
}

// MARK: - Attributed string

private struct AttributedLabView: View {
    private var attributed: AttributedString {
        var result = AttributedString("多彩 ")
        result.foregroundColor = .blue
        result.font = .title3.bold()

        var highlighted = AttributedString("高亮")
        highlighted.backgroundColor = .yellow
        highlighted.foregroundColor = .black

        var underlined = AttributedString(" 下划线")
        underlined.underlineStyle = .single
        underlined.foregroundColor = .purple

        result.append(highlighted)
        result.append(underlined)
        return result
    }

    var body: some View {
        DemoPage("AttributedString", caption: "富文本属性拼接，以及 Text 的内联 Markdown 支持。") {
            DemoCard("AttributedString") {
                Text(attributed)
            }

            DemoCard("Markdown 内联") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("**粗体** 与 *斜体* 和 ~~删除线~~")
                    Text("带 `code` 的行内代码与 [链接](https://www.apple.com)")
                    Text("包含 emoji 🎛️ 与中文混排")
                }
                .font(.subheadline)
            }

            DemoCard("Text(verbatim:) 与插值") {
                VStack(alignment: .leading, spacing: 6) {
                    Text(verbatim: "100% 原样输出，不解析 Markdown")
                    Text("插值：\(42) 与 \(3.1416, specifier: "%.2f")")
                }
                .font(.footnote)
            }
        }
    }
}

// MARK: - Format

private struct FormatLabView: View {
    @State private var date = Date()
    private let value = 1234.5678
    private let duration = Duration.seconds(3725)
    private let weight = Measurement(value: 72.4, unit: UnitMass.kilograms)

    var body: some View {
        DemoPage("格式化", caption: "日期、数字、货币、百分比、时长与度量单位的格式化输出。") {
            DemoCard("日期 Text(date:style:)") {
                VStack(alignment: .leading, spacing: 6) {
                    Text(date, style: .time)
                    Text(date, style: .date)
                    Text(date, style: .relative)
                    Text(date, style: .timer)
                    Text(date, format: .dateTime.year().month().day().hour().minute())
                }
                .font(.subheadline)
                Slider(value: Binding(
                    get: { date.timeIntervalSince1970 },
                    set: { date = Date(timeIntervalSince1970: $0) }
                ), in: 0...2_000_000_000)
            }

            DemoCard("数字 FormatStyle") {
                VStack(alignment: .leading, spacing: 6) {
                    Text(value, format: .number)
                    Text(value, format: .number.precision(.fractionLength(2)))
                    Text(value, format: .currency(code: "CNY"))
                    Text(0.367, format: .percent.precision(.fractionLength(1)))
                    Text(1234567, format: .number.notation(.compactName))
                }
                .font(.subheadline.monospacedDigit())
            }

            DemoCard("时长与度量") {
                VStack(alignment: .leading, spacing: 6) {
                    Text(duration, format: .time(pattern: .hourMinuteSecond))
                    Text(duration.formatted(.units(allowed: [.hours, .minutes, .seconds], width: .wide)))
                    Text(weight.formatted(.measurement(width: .abbreviated)))
                    Text(Measurement(value: 26.5, unit: UnitTemperature.celsius).formatted(.measurement(width: .narrow)))
                }
                .font(.subheadline)
            }
        }
    }
}
