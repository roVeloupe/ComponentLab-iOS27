//
//  PresentationSection.swift
//  ComponentLab
//
//  模态与呈现：sheet / fullScreenCover / popover / alert / confirmationDialog /
//  contextMenu / inspector / toolbar
//

import SwiftUI
import UIKit

extension Catalog {
    static let presentation = LabSection(
        id: "presentation",
        title: "模态与呈现",
        symbol: "rectangle.on.rectangle",
        summary: "所有弹出式呈现方式：半屏 sheet、全屏、气泡、警告、确认框、长按菜单、检查器、工具栏。",
        items: [
            LabItem("presentation.sheet", "Sheet", "detents / 拖拽指示 / 圆角 / 背景", keywords: ["半屏", "sheet", "detents"]) { SheetLabView() },
            LabItem("presentation.fullscreen", "fullScreenCover", "全屏模态 / 关闭按钮", keywords: ["全屏", "fullscreencover"]) { FullScreenLabView() },
            LabItem("presentation.popover", "Popover", "气泡定位 / 箭头方向", keywords: ["气泡", "popover"]) { PopoverLabView() },
            LabItem("presentation.alert", "Alert", "按钮角色 / 输入框 / 消息", keywords: ["警告", "alert"]) { AlertLabView() },
            LabItem("presentation.confirmation", "confirmationDialog", "操作表 / destructive / 取消", keywords: ["确认", "actionsheet"]) { ConfirmationLabView() },
            LabItem("presentation.contextmenu", "contextMenu", "长按菜单 / 预览", keywords: ["长按菜单", "contextmenu"]) { ContextMenuLabView() },
            LabItem("presentation.inspector", "Inspector", "侧边检查器 / 列宽", keywords: ["检查器", "inspector"]) { InspectorLabView() },
            LabItem("presentation.toolbar", "Toolbar", "位置 / 分组 / 底部栏 / 键盘栏", keywords: ["工具栏", "toolbar"]) { ToolbarLabView() }
        ]
    )
}

// MARK: - Sheet

private struct SheetLabView: View {
    @State private var basic = false
    @State private var detents = false
    @State private var styled = false
    @State private var lockDismiss = false

    var body: some View {
        DemoPage("Sheet", caption: "半屏模态的尺寸档位、圆角、背景与交互控制。") {
            DemoCard("基础 sheet") {
                Button("打开基础 sheet") { basic = true }
                    .buttonStyle(.borderedProminent)
            }

            DemoCard("尺寸档位 presentationDetents") {
                Button("medium / large 双档") { detents = true }
                    .buttonStyle(.bordered)
            }

            DemoCard("样式修饰符") {
                VStack(alignment: .leading, spacing: 10) {
                    Button("圆角 + 材质背景") { styled = true }
                        .buttonStyle(.bordered)
                    Toggle("禁止下滑关闭 interactiveDismissDisabled", isOn: $lockDismiss)
                        .font(.footnote)
                }
            }
        }
        .sheet(isPresented: $basic) {
            SheetContent(title: "基础 Sheet", bodyText: "默认从底部弹出，可下滑关闭。")
                .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $detents) {
            SheetContent(title: "双档 Sheet", bodyText: "向上拖动可以切换到 .large。")
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $styled) {
            SheetContent(title: "自定义外观", bodyText: "圆角 28、材质背景、指定高度档位。")
                .presentationDetents([.fraction(0.45)])
                .presentationCornerRadius(28)
                .presentationBackground(.regularMaterial)
                .presentationBackgroundInteraction(.enabled(upThrough: .fraction(0.45)))
                .interactiveDismissDisabled(lockDismiss)
        }
    }
}

private struct SheetContent: View {
    let title: String
    let bodyText: String
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 16) {
            Capsule()
                .fill(Color.secondary.opacity(0.3))
                .frame(width: 44, height: 5)
                .padding(.top, 8)
            Text(title).font(.title3.weight(.semibold))
            Text(bodyText)
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Button("关闭") {
                labLog("Sheet", "关闭 \(title)")
                dismiss()
            }
            .buttonStyle(.borderedProminent)
            Spacer()
        }
        .padding(20)
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Full screen

private struct FullScreenLabView: View {
    @State private var isPresented = false

    var body: some View {
        DemoPage("fullScreenCover", caption: "覆盖整屏的模态，常用于相机、引导页。") {
            DemoCard("全屏模态") {
                Button {
                    isPresented = true
                } label: {
                    Label("全屏打开", systemImage: "arrow.up.left.and.arrow.down.right")
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .fullScreenCover(isPresented: $isPresented) {
            ZStack {
                LinearGradient(colors: [.indigo, .blue, .teal], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                VStack(spacing: 18) {
                    Image(systemName: "rectangle.on.rectangle.angled")
                        .font(.system(size: 62))
                        .foregroundStyle(.white)
                    Text("全屏模态")
                        .font(.title.weight(.bold))
                        .foregroundStyle(.white)
                    Text("没有下滑关闭手势，只能点按钮退出。")
                        .font(.footnote)
                        .foregroundStyle(.white.opacity(0.85))
                    Button("返回") {
                        isPresented = false
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.white)
                    .foregroundStyle(.indigo)
                }
            }
        }
    }
}

// MARK: - Popover

private struct PopoverLabView: View {
    @State private var showTop = false
    @State private var showBottom = false

    var body: some View {
        DemoPage("Popover", caption: "iPad 上是气泡，iPhone 上会退化成 sheet。") {
            DemoCard("箭头方向") {
                VStack(spacing: 12) {
                    Button("从上方弹出") { showTop = true }
                        .buttonStyle(.bordered)
                        .popover(isPresented: $showTop, attachmentAnchor: .point(.top), arrowEdge: .top) {
                            PopoverContent(title: "顶部气泡")
                        }

                    Button("从下方弹出") { showBottom = true }
                        .buttonStyle(.bordered)
                        .popover(isPresented: $showBottom, attachmentAnchor: .point(.bottom), arrowEdge: .bottom) {
                            PopoverContent(title: "底部气泡")
                        }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
            }
        }
    }
}

private struct PopoverContent: View {
    let title: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.headline)
            Text("气泡内容可以放任意视图。")
                .font(.footnote)
                .foregroundStyle(.secondary)
            Button("知道了") { labLog("Popover", "关闭 \(title)") }
                .buttonStyle(.bordered)
        }
        .padding(16)
        .frame(width: 240, alignment: .leading)
    }
}

// MARK: - Alert

private struct AlertLabView: View {
    @State private var showSimple = false
    @State private var showDestructive = false
    @State private var showInput = false
    @State private var inputText = ""
    @State private var result = "—"

    var body: some View {
        DemoPage("Alert", caption: "按钮角色、长消息与弹窗内输入框。") {
            DemoCard("基础") {
                VStack(alignment: .leading, spacing: 10) {
                    Button("简单警告") { showSimple = true }
                        .buttonStyle(.bordered)
                    Button("危险操作") { showDestructive = true }
                        .buttonStyle(.bordered)
                        .tint(.red)
                }
            }

            DemoCard("带输入框") {
                Button("重命名…") { showInput = true }
                    .buttonStyle(.borderedProminent)
            }

            DemoCard("结果") {
                LabInfoRow(title: "最后一次", value: result)
            }
        }
        .alert("提示", isPresented: $showSimple) {
            Button("好的") { result = "点了「好的」"; labLog("Alert", result) }
            Button("取消", role: .cancel) { result = "点了「取消」" }
        } message: {
            Text("这是一个只有一段说明文字的警告框。")
        }
        .alert("确定删除？", isPresented: $showDestructive) {
            Button("删除", role: .destructive) {
                result = "已删除"
                labLog("Alert", "destructive 删除")
            }
            Button("取消", role: .cancel) {}
        } message: {
            Text("删除后无法恢复。")
        }
        .alert("重命名", isPresented: $showInput) {
            TextField("新名称", text: $inputText)
            Button("确定") {
                result = "重命名为 \(inputText)"
                labLog("Alert", result)
            }
            Button("取消", role: .cancel) {}
        } message: {
            Text("请输入新的名称。")
        }
    }
}

// MARK: - Confirmation dialog

private struct ConfirmationLabView: View {
    @State private var showDialog = false
    @State private var showSilent = false
    @State private var result = "—"

    var body: some View {
        DemoPage("confirmationDialog", caption: "底部操作表，常配合破坏性操作使用。") {
            DemoCard("标准操作表") {
                Button("删除项目") { showDialog = true }
                    .buttonStyle(.bordered)
                    .tint(.red)
            }

            DemoCard("不显示标题", note: "titleVisibility: .hidden") {
                Button("更多选项") { showSilent = true }
                    .buttonStyle(.bordered)
            }

            DemoCard("结果") {
                LabInfoRow(title: "最后一次", value: result)
            }
        }
        .confirmationDialog("确认删除该项目？", isPresented: $showDialog, titleVisibility: .visible) {
            Button("删除", role: .destructive) {
                result = "删除"
                labLog("confirmationDialog", "删除")
            }
            Button("移到归档") {
                result = "归档"
            }
            Button("取消", role: .cancel) {}
        } message: {
            Text("此操作不可撤销。")
        }
        .confirmationDialog("选择操作", isPresented: $showSilent, titleVisibility: .hidden) {
            Button("分享") { result = "分享" }
            Button("复制链接") { result = "复制链接" }
            Button("取消", role: .cancel) {}
        }
    }
}

// MARK: - Context menu

private struct ContextMenuLabView: View {
    @State private var result = "—"

    var body: some View {
        DemoPage("contextMenu", caption: "长按卡片弹出菜单，带预览与子菜单。") {
            DemoCard("长按试试") {
                Text("长按这块内容")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .frame(height: 110)
                    .background(
                        LinearGradient(colors: [.blue.opacity(0.25), .purple.opacity(0.25)], startPoint: .topLeading, endPoint: .bottomTrailing),
                        in: RoundedRectangle(cornerRadius: 14, style: .continuous)
                    )
                    .contextMenu {
                        Button {
                            result = "复制"
                        } label: {
                            Label("复制", systemImage: "doc.on.doc")
                        }
                        Button {
                            result = "收藏"
                        } label: {
                            Label("收藏", systemImage: "star")
                        }
                        Divider()
                        Menu("分享到") {
                            Button("信息") { result = "分享到信息" }
                            Button("邮件") { result = "分享到邮件" }
                        }
                    } preview: {
                        VStack {
                            Text("预览卡片")
                                .font(.headline)
                                .padding()
                        }
                        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 14))
                    }
            }

            DemoCard("结果") {
                LabInfoRow(title: "最后一次", value: result)
            }
        }
    }
}

// MARK: - Inspector

private struct InspectorLabView: View {
    @State private var showInspector = false
    @State private var fontSize = 17.0

    var body: some View {
        DemoPage("Inspector", caption: "右侧（iPhone 上为覆盖层）检查器面板，适合参数调节。") {
            DemoCard("打开检查器") {
                Button {
                    withAnimation {
                        showInspector.toggle()
                    }
                } label: {
                    Label("切换检查器", systemImage: "sidebar.trailing")
                }
                .buttonStyle(.borderedProminent)
            }

            DemoCard("当前字号") {
                Text("字号 \(fontSize, specifier: "%.0f") pt")
                    .font(.system(size: fontSize))
            }
        }
        .inspector(isPresented: $showInspector) {
            Form {
                Section("参数") {
                    Slider(value: $fontSize, in: 12...34) {
                        Text("字号")
                    }
                    LabInfoRow(title: "当前", value: String(format: "%.0f", fontSize))
                }
            }
            .inspectorColumnWidth(min: 220, ideal: 260, max: 320)
        }
    }
}

// MARK: - Toolbar

private struct ToolbarLabView: View {
    @State private var count = 0

    var body: some View {
        DemoPage("Toolbar", caption: "导航栏左右项、principal 自定义标题、底部工具栏。") {
            DemoCard("导航栏项") {
                Text("看顶部的导航栏：左侧是编辑，中间是自定义标题，右侧是日志与加号。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            DemoCard("底部栏") {
                Text("底部工具栏由 ToolbarItemGroup(placement: .bottomBar) 提供。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                LabInfoRow(title: "点击次数", value: "\(count)")
            }

            DemoCard("键盘工具栏", note: "placement: .keyboard") {
                TextField("聚焦后看键盘上方", text: .constant(""))
                    .textFieldStyle(.roundedBorder)
            }
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Toolbar 演示")
                    .font(.headline)
            }
            ToolbarItem(placement: .topBarLeading) {
                Button("编辑") { labLog("Toolbar", "编辑") }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    count += 1
                } label: {
                    Image(systemName: "plus")
                }
            }
            ToolbarItemGroup(placement: .bottomBar) {
                Button {
                    labLog("Toolbar", "底部：左")
                } label: {
                    Label("左", systemImage: "arrow.left")
                }
                Spacer()
                Button {
                    labLog("Toolbar", "底部：中")
                } label: {
                    Label("中", systemImage: "circle")
                }
                Spacer()
                Button {
                    labLog("Toolbar", "底部：右")
                } label: {
                    Label("右", systemImage: "arrow.right")
                }
            }
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("完成") {
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                }
            }
        }
    }
}
