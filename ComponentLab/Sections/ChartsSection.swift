//
//  ChartsSection.swift
//  ComponentLab
//
//  Swift Charts：柱状 / 折线 / 面积 / 散点 / 标注线 / 饼图 / 交互选择 / 滚动
//

import SwiftUI
import Charts

extension Catalog {
    static let charts = LabSection(
        id: "charts",
        title: "图表",
        symbol: "chart.bar.xaxis",
        summary: "Swift Charts 的全部标记类型与交互：柱、线、面、点、参考线、扇区、选择与滚动。",
        items: [
            LabItem("charts.bar", "BarMark", "分组 / 堆叠 / 横向 / 圆角", keywords: ["柱状图", "barmark"]) { BarChartLabView() },
            LabItem("charts.line", "LineMark & AreaMark", "折线 / 面积 / 插值 / 渐变填充", keywords: ["折线", "linemark", "areamark"]) { LineChartLabView() },
            LabItem("charts.point", "PointMark & RuleMark", "散点 / 参考线 / 矩形标注", keywords: ["散点", "pointmark", "rulemark"]) { PointChartLabView() },
            LabItem("charts.sector", "SectorMark", "环形图 / 角度选择", keywords: ["饼图", "扇区", "sectormark"]) { SectorChartLabView() },
            LabItem("charts.interaction", "图表交互", "chartXSelection / 滚动 / 可见区间", keywords: ["交互", "chartxselection", "滚动图表"]) { InteractionChartLabView() }
        ]
    )
}

private struct SalesRecord: Identifiable {
    let id = UUID()
    let month: String
    let product: String
    let value: Double
}

private struct DaySample: Identifiable {
    let id: Int
    let value: Double
}

private struct ShareSegment: Identifiable {
    let name: String
    let value: Double
    var id: String { name }
}

private let monthlySales: [SalesRecord] = {
    let months = ["1月", "2月", "3月", "4月", "5月", "6月"]
    var result: [SalesRecord] = []
    for (index, month) in months.enumerated() {
        result.append(SalesRecord(month: month, product: "手机", value: 120 + Double(index) * 18))
        result.append(SalesRecord(month: month, product: "配件", value: 70 + Double(index) * 9))
    }
    return result
}()

private let trendSamples: [DaySample] = (1...40).map { day in
    DaySample(id: day, value: 30 + sin(Double(day) / 3) * 20 + Double(day) * 0.8)
}

// MARK: - Bar

private struct BarChartLabView: View {
    var body: some View {
        DemoPage("BarMark", caption: "分组柱状图、堆叠柱状图与横向条形图。") {
            DemoCard("分组柱状", note: "position(by:) 让两组并排") {
                Chart(monthlySales) { item in
                    BarMark(
                        x: .value("月份", item.month),
                        y: .value("销量", item.value)
                    )
                    .foregroundStyle(by: .value("产品", item.product))
                    .position(by: .value("产品", item.product))
                    .cornerRadius(4)
                }
                .chartForegroundStyleScale(["手机": Color.blue, "配件": Color.orange])
                .chartLegend(position: .bottom, spacing: 8)
                .frame(height: 220)
            }

            DemoCard("堆叠柱状") {
                Chart(monthlySales) { item in
                    BarMark(
                        x: .value("月份", item.month),
                        y: .value("销量", item.value)
                    )
                    .foregroundStyle(by: .value("产品", item.product))
                }
                .chartForegroundStyleScale(["手机": Color.indigo, "配件": Color.mint])
                .chartLegend(position: .top)
                .frame(height: 200)
            }

            DemoCard("横向条形") {
                Chart(monthlySales.filter { $0.product == "手机" }) { item in
                    BarMark(
                        x: .value("销量", item.value),
                        y: .value("月份", item.month)
                    )
                    .foregroundStyle(Color.teal.gradient)
                    .annotation(position: .trailing) {
                        Text("\(Int(item.value))")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(height: 200)
            }
        }
    }
}

// MARK: - Line

private struct LineChartLabView: View {
    var body: some View {
        DemoPage("LineMark", caption: "折线、面积、插值方式与渐变填充。") {
            DemoCard("折线 + 面积") {
                Chart {
                    ForEach(trendSamples) { point in
                        AreaMark(
                            x: .value("日期", point.id),
                            y: .value("访问量", point.value)
                        )
                        .foregroundStyle(
                            LinearGradient(colors: [.blue.opacity(0.45), .blue.opacity(0.02)], startPoint: .top, endPoint: .bottom)
                        )

                        LineMark(
                            x: .value("日期", point.id),
                            y: .value("访问量", point.value)
                        )
                        .foregroundStyle(.blue)
                        .interpolationMethod(.catmullRom)
                        .lineStyle(StrokeStyle(lineWidth: 2.5, lineCap: .round))
                    }
                }
                .chartXAxis {
                    AxisMarks(values: .stride(by: 5)) { value in
                        AxisGridLine()
                        AxisValueLabel {
                            if let day = value.as(Int.self) {
                                Text("\(day)日")
                            }
                        }
                    }
                }
                .frame(height: 220)
            }

            DemoCard("插值方式对比") {
                Chart {
                    ForEach(trendSamples) { point in
                        LineMark(
                            x: .value("日期", point.id),
                            y: .value("线性", point.value)
                        )
                        .interpolationMethod(.linear)
                        .foregroundStyle(by: .value("方式", "linear"))

                        LineMark(
                            x: .value("日期", point.id),
                            y: .value("平滑", point.value + 12)
                        )
                        .interpolationMethod(.catmullRom)
                        .foregroundStyle(by: .value("方式", "catmullRom"))
                    }
                }
                .chartLegend(position: .bottom)
                .frame(height: 180)
            }
        }
    }
}

// MARK: - Point & Rule

private struct PointChartLabView: View {
    private let samples: [DaySample] = (0..<24).map { index in
        DaySample(id: index, value: Double.random(in: 10...60))
    }

    var body: some View {
        DemoPage("PointMark & RuleMark", caption: "散点、均值参考线与矩形区域标注。") {
            DemoCard("散点 + 参考线") {
                Chart {
                    ForEach(samples) { sample in
                        PointMark(
                            x: .value("序号", sample.id),
                            y: .value("数值", sample.value)
                        )
                        .symbolSize(70)
                        .foregroundStyle(Color.purple.opacity(0.75))
                    }

                    RuleMark(y: .value("平均", 35))
                        .foregroundStyle(.orange)
                        .lineStyle(StrokeStyle(lineWidth: 1.5, dash: [6, 4]))
                        .annotation(position: .top, alignment: .leading) {
                            Text("平均线")
                                .font(.caption2)
                                .foregroundStyle(.orange)
                        }

                    RuleMark(x: .value("重点", 12))
                        .foregroundStyle(.red.opacity(0.6))
                        .annotation(position: .bottom) {
                            Text("重点")
                                .font(.caption2)
                                .foregroundStyle(.red)
                        }
                }
                .frame(height: 220)
            }

            DemoCard("RectangleMark 区域") {
                Chart {
                    ForEach(samples) { sample in
                        PointMark(x: .value("序号", sample.id), y: .value("数值", sample.value))
                    }
                    RectangleMark(
                        xStart: .value("起点", 4),
                        xEnd: .value("终点", 10),
                        yStart: .value("下限", 20),
                        yEnd: .value("上限", 50)
                    )
                    .foregroundStyle(.teal.opacity(0.15))
                }
                .frame(height: 180)
            }
        }
    }
}

// MARK: - Sector

private struct SectorChartLabView: View {
    private let segments: [ShareSegment] = [
        ShareSegment(name: "手机", value: 52),
        ShareSegment(name: "平板", value: 22),
        ShareSegment(name: "配件", value: 16),
        ShareSegment(name: "服务", value: 10)
    ]
    @State private var selectedAngle: Double?

    private var selectedName: String? {
        guard let selectedAngle else { return nil }
        var cumulative: Double = 0
        for segment in segments {
            cumulative += segment.value
            if selectedAngle <= cumulative { return segment.name }
        }
        return segments.last?.name
    }

    var body: some View {
        DemoPage("SectorMark", caption: "环形图，点击扇区查看选中项。") {
            DemoCard("环形图") {
                Chart(segments) { segment in
                    SectorMark(
                        angle: .value("占比", segment.value),
                        innerRadius: .ratio(0.58),
                        angularInset: 2.5
                    )
                    .cornerRadius(4)
                    .foregroundStyle(by: .value("类别", segment.name))
                }
                .chartLegend(position: .bottom, alignment: .center, spacing: 8)
                .chartAngleSelection(value: $selectedAngle)
                .frame(height: 240)
            }

            DemoCard("选择结果") {
                LabInfoRow(title: "选中扇区", value: selectedName ?? "—")
                LabInfoRow(title: "角度", value: selectedAngle.map { String(format: "%.1f", $0) } ?? "—")
            }
        }
    }
}

// MARK: - Interaction

private struct InteractionChartLabView: View {
    @State private var selectedDay: Int?

    private var selectedValue: Double? {
        guard let selectedDay else { return nil }
        return trendSamples.first { $0.id == selectedDay }?.value
    }

    var body: some View {
        DemoPage("图表交互", caption: "点选数值、横向滚动与可视区间控制。") {
            DemoCard("chartXSelection") {
                Chart {
                    ForEach(trendSamples) { point in
                        LineMark(x: .value("日期", point.id), y: .value("数值", point.value))
                            .foregroundStyle(.blue)
                        AreaMark(x: .value("日期", point.id), y: .value("数值", point.value))
                            .foregroundStyle(.blue.opacity(0.12))
                    }

                    if let selectedDay, let selectedValue {
                        RuleMark(x: .value("选中", selectedDay))
                            .foregroundStyle(.orange)
                            .annotation(position: .top) {
                                Text("\(selectedDay) 日 · \(Int(selectedValue))")
                                    .font(.caption2)
                                    .padding(4)
                                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 6))
                            }
                        PointMark(x: .value("选中", selectedDay), y: .value("数值", selectedValue))
                            .foregroundStyle(.orange)
                            .symbolSize(80)
                    }
                }
                .chartXSelection(value: $selectedDay)
                .frame(height: 220)
            }

            DemoCard("横向滚动图表") {
                Chart(trendSamples) { point in
                    BarMark(x: .value("日期", point.id), y: .value("数值", point.value))
                        .foregroundStyle(Color.green.gradient)
                }
                .chartScrollableAxes(.horizontal)
                .chartXVisibleDomain(length: 12)
                .chartScrollPosition(initialX: 1)
                .frame(height: 180)
            }
        }
    }
}
