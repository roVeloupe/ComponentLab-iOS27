# 组件覆盖清单

共 **22 个章节 / 135 个组件页**。清单由源码中的 `LabItem` 自动提取。

## 输入与控件 

<sub>`controls` · 14 页 · ControlsSection.swift</sub>

全部 SwiftUI 输入控件：按钮、开关、滑块、步进、选择器、日期、颜色、文本输入、菜单、分享、进度与仪表。

- **Button** — 5 种样式 · 3 种形状 · 5 档尺寸 · role
- **Toggle** — switch / button 两种样式 + tint
- **Slider** — 连续 / 步进 / 自定义标签 / 编辑回调
- **Stepper** — 范围 / 步长 / 自定义标签
- **Picker** — segmented / menu / wheel / palette / navigationLink
- **DatePicker & MultiDatePicker** — compact / graphical / wheel + 多选日期
- **ColorPicker** — 取色 + 透明度 + 色板预览
- **TextField / SecureField / TextEditor** — 样式 / 焦点 / 键盘 / 格式 / 多行
- **Menu** — 子菜单 / primaryAction / menuStyle
- **Link & ShareLink** — URL 打开 / 分享面板 / 拦截 openURL
- **ProgressView** — 线性 / 圆形 / 不确定态 / 自定义标签
- **Gauge** — accessoryCircular / accessoryLinear / capacity
- **Label & LabeledContent** — labelStyle / iconOnly / 值对齐
- **ControlGroup** — 控件组 / 样式 / 分组排列

## 布局与容器 

<sub>`layout` · 8 页 · LayoutSection.swift</sub>

排布类容器与尺寸测量：VStack/HStack/ZStack、Grid、LazyVGrid、ViewThatFits、GeometryReader、安全区、滚动吸附。

- **VStack / HStack / ZStack** — 对齐 / 间距 / Spacer / layoutPriority
- **Grid & GridRow** — 二维网格 / 跨列 / 单元对齐
- **LazyVGrid / LazyHGrid** — adaptive / fixed / flexible 三种列
- **ViewThatFits** — 按可用宽度自动选布局
- **GeometryReader & containerRelativeFrame** — 尺寸测量 / 相对容器布局
- **safeAreaInset / safeAreaPadding** — 底部栏 / 顶部栏 / 内边距
- **ScrollView 行为** — scrollTargetBehavior / scrollPosition / contentMargins
- **overlay / background / zIndex** — 层级 / 对齐参考线 / offset / position

## 列表与导航 

<sub>`containers` · 9 页 · ContainersSection.swift</sub>

List、Form、折叠面板、TabView、NavigationStack、NavigationSplitView、搜索与滚动定位。

- **List** — 分组 / 滑动操作 / 排序删除 / 多选 / 样式
- **Form** — 设置页表单 / Section / 混合控件
- **DisclosureGroup & OutlineGroup** — 折叠面板 / 树形展开
- **TabView** — 标签栏 / 分页样式 / 角标
- **NavigationStack** — value 驱动跳转 / navigationDestination
- **NavigationSplitView** — 双栏 / 三栏（全屏呈现）
- **searchable** — 搜索栏 / 作用域 / 搜索建议
- **ScrollViewReader** — scrollTo 定位到指定元素
- **GroupBox & Group** — 分组卡片 / groupBoxStyle

## 绘制与图形 

<sub>`graphics` · 6 页 · GraphicsSection.swift</sub>

形状、路径、五种渐变、Canvas 即时绘制、滤镜与混合模式、SF Symbols 动画、图片加载。

- **Shape & Path** — 内置形状 / 自定义 Shape / Path 曲线
- **Gradient & MeshGradient** — 线性 / 径向 / 角度 / 椭圆 / 网格渐变
- **Canvas & TimelineView** — 逐帧绘制 / GraphicsContext
- **滤镜与混合** — blur / shadow / blendMode / mask / material
- **SF Symbols** — 渲染模式 / symbolEffect / 变量色
- **Image & AsyncImage** — 系统图 / 网络图 / 占位 / 缩放

## 排版与文本 

<sub>`typography` · 4 页 · TypographySection.swift</sub>

Dynamic Type 全部文本样式、字体设计、文本修饰、富文本与格式化输出。

- **Font 文本样式** — 11 种文本样式 / 权重 / design / width
- **Text 修饰符** — 行数 / 截断 / 字距 / 下划线 / 缩放
- **AttributedString & Markdown** — 富文本属性 / 内联 Markdown
- **日期 / 数字 / 度量格式化** — Text(date:) / FormatStyle / Duration

## 模态与呈现 

<sub>`presentation` · 8 页 · PresentationSection.swift</sub>

所有弹出式呈现方式：半屏 sheet、全屏、气泡、警告、确认框、长按菜单、检查器、工具栏。

- **Sheet** — detents / 拖拽指示 / 圆角 / 背景
- **fullScreenCover** — 全屏模态 / 关闭按钮
- **Popover** — 气泡定位 / 箭头方向
- **Alert** — 按钮角色 / 输入框 / 消息
- **confirmationDialog** — 操作表 / destructive / 取消
- **contextMenu** — 长按菜单 / 预览
- **Inspector** — 侧边检查器 / 列宽
- **Toolbar** — 位置 / 分组 / 底部栏 / 键盘栏

## 动画 

<sub>`animation` · 6 页 · AnimationSection.swift</sub>

从 withAnimation 到分段动画与关键帧动画的完整谱系。

- **基础动画** — withAnimation / animation(_:value:) / transition
- **弹簧与曲线** — spring / easeInOut / repeatForever / delay
- **PhaseAnimator** — 分段循环 / 触发器
- **KeyframeAnimator** — 关键帧轨道 / 弹跳
- **matchedGeometryEffect** — 共享元素转场 / 布局切换
- **contentTransition** — 数字滚动 / 符号替换 / 文本过渡

## 手势 

<sub>`gestures` · 6 页 · GesturesSection.swift</sub>

从单击、长按到多手势组合与指针悬停的全部交互方式。

- **Tap / SpatialTap** — 单击 / 双击 / 点击坐标
- **LongPress** — 长按触发 / 按住进度
- **Drag** — GestureState / 实时位移 / 回弹
- **Magnify & Rotate** — 捏合缩放 / 旋转 / 同时进行
- **手势组合** — simultaneous / sequenced / exclusive
- **Hover & hoverEffect** — 指针悬停 / 高亮效果（iPad/触控板）

## 媒体与系统 

<sub>`media` · 5 页 · MediaSection.swift</sub>

视频播放、地图、相册选择、网页容器与语音合成，均使用公开 API。

- **VideoPlayer** — AVKit 播放器 / 播放暂停 / HLS 流
- **Map** — Marker / Annotation / 相机位置 / 地图样式
- **PhotosPicker** — 相册选择 / 异步加载图片
- **WKWebView** — 网页容器 / 加载进度 / JS 开关
- **AVSpeechSynthesizer** — 文本转语音 / 语言与语速

## 图表 

<sub>`charts` · 5 页 · ChartsSection.swift</sub>

Swift Charts 的全部标记类型与交互：柱、线、面、点、参考线、扇区、选择与滚动。

- **BarMark** — 分组 / 堆叠 / 横向 / 圆角
- **LineMark & AreaMark** — 折线 / 面积 / 插值 / 渐变填充
- **PointMark & RuleMark** — 散点 / 参考线 / 矩形标注
- **SectorMark** — 环形图 / 角度选择
- **图表交互** — chartXSelection / 滚动 / 可见区间

## 现代 SwiftUI · iOS 16–18 

<sub>`modern` · 14 页 · ModernSection.swift</sub>

按引入版本组织的现代组件：Tab(18)、zoom(18)、scrollTransition(17)、TextRenderer(18)、自定义 Layout(16)、TipKit(17) 等。

- **Tab · 新标签 API** — iOS 18 Tab / sidebarAdaptable
- **zoom 转场** — iOS 18 matchedTransitionSource + navigationTransition
- **scrollTransition** — iOS 17 滚动过程中的逐项变换
- **visualEffect** — iOS 17 基于几何信息的实时效果
- **TextRenderer** — iOS 18 自定义逐行/逐段文本绘制
- **geometryGroup** — iOS 17 隔离几何变化，避免整页重算
- **AnyLayout** — iOS 16 运行期切换布局容器
- **自定义 Layout** — iOS 16 Layout 协议 + FlowLayout
- **ContainerRelativeShape** — iOS 14 随容器圆角自适应
- **TipKit** — iOS 17 Tip / popoverTip / TipView
- **ImageRenderer & PasteButton** — iOS 16 视图转图片 / 系统粘贴按钮
- **Canvas & GraphicsContext** — Already covered
- **Table（iPad）** — iOS 16 多列表格，iPhone 上不呈现
- **Symbol 动效扩展** — iOS 18 wiggle / rotate / breathe

## 系统能力 

<sub>`system` · 6 页 · SystemSection.swift</sub>

触感、无障碍、隐私脱敏、外观切换、动态字体、文件选择与剪贴板。

- **触感反馈** — sensoryFeedback / UIFeedbackGenerator
- **无障碍 Accessibility** — label / value / hint / adjustable / 合并元素
- **脱敏与占位** — redacted / privacySensitive / unredacted
- **外观与动态字体** — colorScheme / dynamicTypeSize / tint
- **fileImporter** — 系统文件选择器 / 统一类型标识
- **剪贴板** — UIPasteboard 读写

## 灵动岛与小组件 

<sub>`widgets` · 3 页 · WidgetSection.swift</sub>

Live Activity 三态（展开 / 紧凑 / 极简）、锁屏卡片、主屏幕小组件、控制中心控件。

- **灵动岛 Live Activity** — start / update / end，三态布局
- **小组件与控件** — WidgetKit 主屏幕 / ControlWidget 控制中心
- **App Intents** — AppIntent / AppShortcuts 接入

## 灵动岛 & 锁屏实时活动 

<sub>`island` · 3 页 · DynamicIslandSection.swift</sub>

按官方尺寸模拟 compact / minimal / expanded 三态与锁屏卡片；真实形态由 ActivityKit 在系统层绘制。

- **灵动岛三态模拟** — compact 126×37 / minimal / expanded 371×160
- **锁屏实时活动卡片** — LockScreenLiveView 布局与配色
- **区域解剖** — leading / trailing / center / bottom

## UIKit 控件 

<sub>`uikit.controls` · 4 页 · UIKitControlsSection.swift</sub>

用 UIViewRepresentable 把 UIKit 控件搬进 SwiftUI，验证混编与双向绑定。

- **基础控件（一）** — UISwitch / UISlider / UIStepper / UISegmentedControl / UIPageControl
- **基础控件（二）** — UIDatePicker / UIColorWell / UISearchBar / 指示器 / 进度条
- **按钮与文本控件** — UIButton.Configuration / UILabel / UITextField
- **视觉效果视图** — UIVisualEffectView 毛玻璃

## UIKit 容器 

<sub>`uikit.containers` · 4 页 · UIKitContainersSection.swift</sub>

表格、集合视图、滚动视图与图片视图的桥接方式，含 UIHostingConfiguration 反向嵌入 SwiftUI。

- **UITableView** — dataSource / insetGrouped / 单元格配置
- **UICollectionView** — 组合布局 / UIHostingConfiguration
- **UIScrollView & UIStackView** — UIKit 滚动容器 / 自动布局堆栈
- **UIImageView** — SF Symbol 着色 / contentMode

## UIKit 绘制 

<sub>`uikit.drawing` · 2 页 · UIKitDrawingSection.swift</sub>

Core Graphics 位图绘制与 UIKit 弹簧动画，验证两条渲染管线的互操作。

- **UIGraphicsImageRenderer** — 渐变 + 文字合成位图
- **UIView.animate** — 弹簧动画 / transform 变化

## UIKit 补充组件 

<sub>`uikit.extras` · 7 页 · UIKitExtrasSection.swift</sub>

系统弹窗、分享面板、选择器、下拉刷新、UIGestureRecognizer、CALayer 动画与 UIViewPropertyAnimator。

- **UIAlertController** — 系统弹窗与动作表（含 iPad 适配）
- **UIActivityViewController** — 系统分享面板
- **UIPickerView** — 滚轮选择器
- **UIRefreshControl** — UITableView 下拉刷新
- **UIGestureRecognizer 全家桶** — 点按/长按/拖拽/捏合/旋转/轻扫/边缘
- **CALayer 动画** — CAGradientLayer / CAEmitterLayer / CAKeyframeAnimation
- **UIViewPropertyAnimator** — 可暂停、可反向的 UIView 动画

## iOS 27 清单 · 版本矩阵 

<sub>`ios27.inventory` · 3 页 · iOS27InventorySection.swift</sub>

按系统版本整理组件来源；iOS 27 变更逐条列出，并标注哪些需要 Xcode 27 才能编译运行。

- **组件版本矩阵** — iOS 13 → iOS 27 的组件来源对照
- **iOS 27 变更清单** — 2027 releases 的 SwiftUI 新增面
- **Liquid Glass 26 / 27** — 两代材质的差异与选用

## 前沿 · iOS 26/27 （Xcode 26+）

<sub>`frontier` · 2 页 · FrontierSection.swift</sub>

Liquid Glass 玻璃材质、GlassEffectContainer 与玻璃按钮样式；运行期再按 iOS 26 做 #available 判断。

- **Liquid Glass** — glassEffect / GlassEffectContainer / glassEffectID
- **玻璃按钮** — buttonStyle(.glass) / .glassProminent

## iOS 26 专属 （Xcode 26+）

<sub>`ios26` · 8 页 · iOS26Section.swift</sub>

随 Liquid Glass 一起到来的新组件：同心圆角、背景延伸、滚动边缘效果、工具栏最小化、SwiftUI WebView、富文本编辑器、3D 图表。

- **ConcentricRectangle** — 同心圆角形状，随容器自动对齐
- **backgroundExtensionEffect** — 内容延伸到安全区外并模糊
- **scrollEdgeEffectStyle** — 滚动边缘的硬/软过渡
- **tabBarMinimizeBehavior** — 滚动时收起标签栏
- **ToolbarSpacer** — 工具栏弹性/固定间隔
- **WebView（SwiftUI）** — WebKit 的原生 SwiftUI 网页视图
- **富文本 TextEditor** — iOS 26 的 TextEditor 支持 AttributedString
- **Chart3D** — 三维图表

## iOS 27 专属（需 Xcode 27） （需 Xcode 27）

<sub>`ios27` · 8 页 · iOS27Section.swift</sub>

reorderable、swipeActionsContainer、crossFade 转场、alert(item:)、ArrangementView、TabSection、工具栏优先级等。

- **可重排容器 reorderable()** — List / LazyVGrid / 自定义容器通用拖拽排序
- **swipeActionsContainer** — 任意滚动容器加滑动操作
- **crossFade 转场** — CrossFadeNavigationTransition / AnyNavigationTransition
- **alert(item:) / alert(error:)** — 用可选值直接驱动弹窗
- **ArrangementView** — 主次内容自适应排列（split 样式）
- **TabSection & 自定义** — TabSection 层级 + tabViewCustomization
- **工具栏优先级** — visibilityPriority / ToolbarOverflowMenu / topBarPinnedTrailing
- **AsyncImage 缓存** — asyncImageURLSession / URLRequest

## 需要独立 Target 或真实环境的能力

| 能力 | 现状 | 说明 |
| --- | --- | --- |
| 灵动岛 / Live Activity | 已内置 | Widget Extension + ActivityKit；App 内提供三态等比模拟与锁屏卡片预览 |
| 主屏幕小组件 | 已内置 | WidgetKit `StaticConfiguration`（systemSmall / systemMedium） |
| 控制中心控件 | 已内置 | iOS 18 `ControlWidget`，点击拉起 App |
| App Intents / 快捷指令 | 已内置 | `OpenLabIntent` 随扩展编译 |
| 推送通知 / 键盘扩展 / ARKit / StoreKit 商品页 / 相机 / 麦克风 / 定位 / 蓝牙 / iCloud / Metal / CoreML / AV 编辑 | 未演示 | 需要 entitlement、独立 target 或真机硬件 |
| Table | iPad 专属 | iPhone 上系统不呈现表格形态 |

## 构建

- `main` 每次 push 触发两条流水线：`macos-15`（Xcode 16.4）与 `macos-26`（Xcode 26.6 / iOS 26 SDK）。
- 两条都会产出未签名 `ComponentLab-unsigned.ipa`；iOS 26 专属章节只在 Xcode 26 下参与编译。
- iOS 27 章节默认关闭，需 Xcode 27 + `SWIFT_ACTIVE_COMPILATION_CONDITIONS=IOS27_SDK`。
