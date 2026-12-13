# 覆盖清单 · ComponentLab (iOS 27)

自动从源码提取：**15 个章节 / 89 个组件页面**。每个页面内包含多种样式变体，全部可交互并把事件写入「事件日志」。

| # | 章节 | 组件页 | 文件 |
|---|---|---|---|
| 1 | 动画 | 6 | `Sections/AnimationSection.swift` |
| 2 | 图表 | 5 | `Sections/ChartsSection.swift` |
| 3 | 列表与导航 | 9 | `Sections/ContainersSection.swift` |
| 4 | 输入与控件 | 14 | `Sections/ControlsSection.swift` |
| 5 | 前沿 · iOS 26/27 | 2 | `Sections/FrontierSection.swift` |
| 6 | 手势 | 6 | `Sections/GesturesSection.swift` |
| 7 | 绘制与图形 | 6 | `Sections/GraphicsSection.swift` |
| 8 | 布局与容器 | 8 | `Sections/LayoutSection.swift` |
| 9 | 媒体与系统 | 5 | `Sections/MediaSection.swift` |
| 10 | 模态与呈现 | 8 | `Sections/PresentationSection.swift` |
| 11 | 系统能力 | 6 | `Sections/SystemSection.swift` |
| 12 | 排版与文本 | 4 | `Sections/TypographySection.swift` |
| 13 | UIKit 容器 | 4 | `Sections/UIKitContainersSection.swift` |
| 14 | UIKit 控件 | 4 | `Sections/UIKitControlsSection.swift` |
| 15 | UIKit 绘制 | 2 | `Sections/UIKitDrawingSection.swift` |

## 动画  <sub>`animation`</sub>

- **基础动画** — withAnimation / animation(_:value:) / transition  <sub>`animation.basic`</sub>
- **弹簧与曲线** — spring / easeInOut / repeatForever / delay  <sub>`animation.spring`</sub>
- **PhaseAnimator** — 分段循环 / 触发器  <sub>`animation.phase`</sub>
- **KeyframeAnimator** — 关键帧轨道 / 弹跳  <sub>`animation.keyframe`</sub>
- **matchedGeometryEffect** — 共享元素转场 / 布局切换  <sub>`animation.matched`</sub>
- **contentTransition** — 数字滚动 / 符号替换 / 文本过渡  <sub>`animation.content`</sub>

## 图表  <sub>`charts`</sub>

- **BarMark** — 分组 / 堆叠 / 横向 / 圆角  <sub>`charts.bar`</sub>
- **LineMark & AreaMark** — 折线 / 面积 / 插值 / 渐变填充  <sub>`charts.line`</sub>
- **PointMark & RuleMark** — 散点 / 参考线 / 矩形标注  <sub>`charts.point`</sub>
- **SectorMark** — 环形图 / 角度选择  <sub>`charts.sector`</sub>
- **图表交互** — chartXSelection / 滚动 / 可见区间  <sub>`charts.interaction`</sub>

## 列表与导航  <sub>`containers`</sub>

- **List** — 分组 / 滑动操作 / 排序删除 / 多选 / 样式  <sub>`containers.list`</sub>
- **Form** — 设置页表单 / Section / 混合控件  <sub>`containers.form`</sub>
- **DisclosureGroup & OutlineGroup** — 折叠面板 / 树形展开  <sub>`containers.disclosure`</sub>
- **TabView** — 标签栏 / 分页样式 / 角标  <sub>`containers.tabview`</sub>
- **NavigationStack** — value 驱动跳转 / navigationDestination  <sub>`containers.navigation`</sub>
- **NavigationSplitView** — 双栏 / 三栏（全屏呈现）  <sub>`containers.split`</sub>
- **searchable** — 搜索栏 / 作用域 / 搜索建议  <sub>`containers.search`</sub>
- **ScrollViewReader** — scrollTo 定位到指定元素  <sub>`containers.scrollreader`</sub>
- **GroupBox & Group** — 分组卡片 / groupBoxStyle  <sub>`containers.groupbox`</sub>

## 输入与控件  <sub>`controls`</sub>

- **Button** — 5 种样式 · 3 种形状 · 5 档尺寸 · role  <sub>`controls.button`</sub>
- **Toggle** — switch / button 两种样式 + tint  <sub>`controls.toggle`</sub>
- **Slider** — 连续 / 步进 / 自定义标签 / 编辑回调  <sub>`controls.slider`</sub>
- **Stepper** — 范围 / 步长 / 自定义标签  <sub>`controls.stepper`</sub>
- **Picker** — segmented / menu / wheel / palette / navigationLink  <sub>`controls.picker`</sub>
- **DatePicker & MultiDatePicker** — compact / graphical / wheel + 多选日期  <sub>`controls.date`</sub>
- **ColorPicker** — 取色 + 透明度 + 色板预览  <sub>`controls.color`</sub>
- **TextField / SecureField / TextEditor** — 样式 / 焦点 / 键盘 / 格式 / 多行  <sub>`controls.textfield`</sub>
- **Menu** — 子菜单 / primaryAction / menuStyle  <sub>`controls.menu`</sub>
- **Link & ShareLink** — URL 打开 / 分享面板 / 拦截 openURL  <sub>`controls.link`</sub>
- **ProgressView** — 线性 / 圆形 / 不确定态 / 自定义标签  <sub>`controls.progress`</sub>
- **Gauge** — accessoryCircular / accessoryLinear / capacity  <sub>`controls.gauge`</sub>
- **Label & LabeledContent** — labelStyle / iconOnly / 值对齐  <sub>`controls.label`</sub>
- **ControlGroup** — 控件组 / 样式 / 分组排列  <sub>`controls.controlgroup`</sub>

## 前沿 · iOS 26/27  <sub>`frontier`</sub>

- **Liquid Glass** — glassEffect / GlassEffectContainer / glassEffectID  <sub>`frontier.glass`</sub>
- **玻璃按钮** — buttonStyle(.glass) / .glassProminent  <sub>`frontier.glassbutton`</sub>

## 手势  <sub>`gestures`</sub>

- **Tap / SpatialTap** — 单击 / 双击 / 点击坐标  <sub>`gestures.tap`</sub>
- **LongPress** — 长按触发 / 按住进度  <sub>`gestures.longpress`</sub>
- **Drag** — GestureState / 实时位移 / 回弹  <sub>`gestures.drag`</sub>
- **Magnify & Rotate** — 捏合缩放 / 旋转 / 同时进行  <sub>`gestures.transform`</sub>
- **手势组合** — simultaneous / sequenced / exclusive  <sub>`gestures.composition`</sub>
- **Hover & hoverEffect** — 指针悬停 / 高亮效果（iPad/触控板）  <sub>`gestures.hover`</sub>

## 绘制与图形  <sub>`graphics`</sub>

- **Shape & Path** — 内置形状 / 自定义 Shape / Path 曲线  <sub>`graphics.shape`</sub>
- **Gradient & MeshGradient** — 线性 / 径向 / 角度 / 椭圆 / 网格渐变  <sub>`graphics.gradient`</sub>
- **Canvas & TimelineView** — 逐帧绘制 / GraphicsContext  <sub>`graphics.canvas`</sub>
- **滤镜与混合** — blur / shadow / blendMode / mask / material  <sub>`graphics.effects`</sub>
- **SF Symbols** — 渲染模式 / symbolEffect / 变量色  <sub>`graphics.symbols`</sub>
- **Image & AsyncImage** — 系统图 / 网络图 / 占位 / 缩放  <sub>`graphics.image`</sub>

## 布局与容器  <sub>`layout`</sub>

- **VStack / HStack / ZStack** — 对齐 / 间距 / Spacer / layoutPriority  <sub>`layout.stack`</sub>
- **Grid & GridRow** — 二维网格 / 跨列 / 单元对齐  <sub>`layout.grid`</sub>
- **LazyVGrid / LazyHGrid** — adaptive / fixed / flexible 三种列  <sub>`layout.lazygrid`</sub>
- **ViewThatFits** — 按可用宽度自动选布局  <sub>`layout.viewthatfits`</sub>
- **GeometryReader & containerRelativeFrame** — 尺寸测量 / 相对容器布局  <sub>`layout.geometry`</sub>
- **safeAreaInset / safeAreaPadding** — 底部栏 / 顶部栏 / 内边距  <sub>`layout.safearea`</sub>
- **ScrollView 行为** — scrollTargetBehavior / scrollPosition / contentMargins  <sub>`layout.scroll`</sub>
- **overlay / background / zIndex** — 层级 / 对齐参考线 / offset / position  <sub>`layout.overlay`</sub>

## 媒体与系统  <sub>`media`</sub>

- **VideoPlayer** — AVKit 播放器 / 播放暂停 / HLS 流  <sub>`media.video`</sub>
- **Map** — Marker / Annotation / 相机位置 / 地图样式  <sub>`media.map`</sub>
- **PhotosPicker** — 相册选择 / 异步加载图片  <sub>`media.photos`</sub>
- **WKWebView** — 网页容器 / 加载进度 / JS 开关  <sub>`media.web`</sub>
- **AVSpeechSynthesizer** — 文本转语音 / 语言与语速  <sub>`media.speech`</sub>

## 模态与呈现  <sub>`presentation`</sub>

- **Sheet** — detents / 拖拽指示 / 圆角 / 背景  <sub>`presentation.sheet`</sub>
- **fullScreenCover** — 全屏模态 / 关闭按钮  <sub>`presentation.fullscreen`</sub>
- **Popover** — 气泡定位 / 箭头方向  <sub>`presentation.popover`</sub>
- **Alert** — 按钮角色 / 输入框 / 消息  <sub>`presentation.alert`</sub>
- **confirmationDialog** — 操作表 / destructive / 取消  <sub>`presentation.confirmation`</sub>
- **contextMenu** — 长按菜单 / 预览  <sub>`presentation.contextmenu`</sub>
- **Inspector** — 侧边检查器 / 列宽  <sub>`presentation.inspector`</sub>
- **Toolbar** — 位置 / 分组 / 底部栏 / 键盘栏  <sub>`presentation.toolbar`</sub>

## 系统能力  <sub>`system`</sub>

- **触感反馈** — sensoryFeedback / UIFeedbackGenerator  <sub>`system.haptics`</sub>
- **无障碍 Accessibility** — label / value / hint / adjustable / 合并元素  <sub>`system.accessibility`</sub>
- **脱敏与占位** — redacted / privacySensitive / unredacted  <sub>`system.redaction`</sub>
- **外观与动态字体** — colorScheme / dynamicTypeSize / tint  <sub>`system.appearance`</sub>
- **fileImporter** — 系统文件选择器 / 统一类型标识  <sub>`system.files`</sub>
- **剪贴板** — UIPasteboard 读写  <sub>`system.pasteboard`</sub>

## 排版与文本  <sub>`typography`</sub>

- **Font 文本样式** — 11 种文本样式 / 权重 / design / width  <sub>`typography.font`</sub>
- **Text 修饰符** — 行数 / 截断 / 字距 / 下划线 / 缩放  <sub>`typography.text`</sub>
- **AttributedString & Markdown** — 富文本属性 / 内联 Markdown  <sub>`typography.attributed`</sub>
- **日期 / 数字 / 度量格式化** — Text(date:) / FormatStyle / Duration  <sub>`typography.format`</sub>

## UIKit 容器  <sub>`uikit.containers`</sub>

- **UITableView** — dataSource / insetGrouped / 单元格配置  <sub>`uikit.table`</sub>
- **UICollectionView** — 组合布局 / UIHostingConfiguration  <sub>`uikit.collection`</sub>
- **UIScrollView & UIStackView** — UIKit 滚动容器 / 自动布局堆栈  <sub>`uikit.scroll`</sub>
- **UIImageView** — SF Symbol 着色 / contentMode  <sub>`uikit.imageview`</sub>

## UIKit 控件  <sub>`uikit.controls`</sub>

- **基础控件（一）** — UISwitch / UISlider / UIStepper / UISegmentedControl / UIPageControl  <sub>`uikit.basic`</sub>
- **基础控件（二）** — UIDatePicker / UIColorWell / UISearchBar / 指示器 / 进度条  <sub>`uikit.basic2`</sub>
- **按钮与文本控件** — UIButton.Configuration / UILabel / UITextField  <sub>`uikit.text`</sub>
- **视觉效果视图** — UIVisualEffectView 毛玻璃  <sub>`uikit.effect`</sub>

## UIKit 绘制  <sub>`uikit.drawing`</sub>

- **UIGraphicsImageRenderer** — 渐变 + 文字合成位图  <sub>`uikit.renderer`</sub>
- **UIView.animate** — 弹簧动画 / transform 变化  <sub>`uikit.animate`</sub>
---

## 不在单 App target 内演示的部分

以下能力需要独立 target、系统授权或外部配置文件，删掉会让工程无法编译，因此**不塞进本工程**，仅在此登记：

| 能力 | 为什么不在本工程 | 正确接入方式 |
|---|---|---|
| WidgetKit 小组件 | 需要 Widget Extension target | File → New → Target → Widget Extension |
| Live Activity / 灵动岛 | 需要 Widget Extension + `ActivityKit` + Info.plist `NSSupportsLiveActivities` | 同上，另加 ActivityAttributes |
| App Intent / 快捷指令 | 需要 App Intents + 可选 Shortcuts 支持声明 | 新建 `AppIntent` 结构体 |
| 通知（本地/远程） | 需要 `UNUserNotificationCenter` 授权 | 首次运行请求权限 |
| 键盘扩展 | 需要 Keyboard Extension target | New Target → Custom Keyboard Extension |
| Share Extension / Action Extension | 需要对应 Extension target | New Target → Share Extension |
| ARKit 世界追踪 / 物体捕捉 | 需要相机权限 + 真机（模拟器无 AR） | Info.plist `NSCameraUsageDescription` |
| StoreKit 商品页 / 订阅页 | 需要 `.storekit` 测试配置 + App Store Connect 商品 | Scheme → StoreKit Configuration |
| 相机 / 麦克风采集 | 需要权限描述 + 真机 | `NSCameraUsageDescription` / `NSMicrophoneUsageDescription` |
| 定位 | 需要 `NSLocationWhenInUseUsageDescription` | CoreLocation 授权流程 |
| 蓝牙 / 健康 / 家庭 | 需要对应 entitlement 与权限 | 各自框架授权 |
| iCloud / CloudKit | 需要 iCloud capability 与容器 | Signing & Capabilities |
| 推送 | 需要 APNs 证书/密钥与 capability | Push Notifications capability |
| Metal 自定义渲染 | 需要 MTKView + shader 文件 | 新建 `.metal` 文件 |
| Vision / Core ML 模型 | 需要模型文件（体积大） | 拖入 `.mlmodel` |
| 视频编辑 / 音频 Unit | 需要 AVFoundation 深度集成与素材 | 单独示例工程 |

另：`Table`（多列排序表格）在 iPhone 上不可用，只在 iPadOS/macOS 呈现，故未放入 iPhone 主导的目录；iPad 上可直接用 `Table` 替换 `List` 试验。
