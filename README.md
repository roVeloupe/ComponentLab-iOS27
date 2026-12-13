# ComponentLab · iOS 27 组件实验室

把 iPhone 上能用的 UI 组件挨个跑一遍：SwiftUI 全量控件与容器、UIKit 控件与手势、Swift Charts（含 3D）、MapKit、AVKit、PhotosUI、WebKit、Core Graphics、WidgetKit，以及 iOS 26 / iOS 27 的新组件。每个页面都可交互，任何操作都会写进「事件日志」（导航栏右上角），用来证明控件在当前系统上真的响应了。

**22 个章节 / 141 个组件页面**，其中 8 页是 iOS 27 专属（需 Xcode 27 打开开关后编译）。完整清单见 [COVERAGE.md](COVERAGE.md)。

## 章节

| 章节 | 页数 | 关键内容 |
| --- | --- | --- |
| 输入与控件 | 14 | 玻璃按钮（iOS 26）/ Toggle / Slider / Stepper / Picker / DatePicker / ColorPicker / Menu / Link / ProgressView / Gauge / Label… |
| 布局与容器 | 8 | Stack / Grid / LazyGrid / ViewThatFits / GeometryReader / safeArea / ScrollView 行为 |
| 列表与导航 | 9 | List / Form / DisclosureGroup / TabView / NavigationStack / NavigationSplitView / searchable / ScrollViewReader |
| 绘制与图形 | 6 | Shape / Path / Gradient / MeshGradient / Canvas / TimelineView / 滤镜 / SF Symbols |
| 排版与文本 | 4 | Font / Text / AttributedString / Markdown / 格式化 |
| 模态与呈现 | 8 | Sheet / fullScreenCover / Popover / Alert / confirmationDialog / contextMenu / Inspector / Toolbar |
| 动画 | 6 | 基础 / 弹簧 / PhaseAnimator / KeyframeAnimator / matchedGeometryEffect / contentTransition |
| 手势 | 6 | Tap / LongPress / Drag / Magnify / Rotate / 组合 / Hover |
| 媒体与系统 | 5 | VideoPlayer / Map / PhotosPicker / WKWebView / AVSpeechSynthesizer |
| 图表 | 5 | Bar / Line / Area / Point / Rule / Sector / 交互 |
| **现代 SwiftUI（16–18）** | 14 | Tab(18) / zoom 转场 / scrollTransition / visualEffect / TextRenderer / geometryGroup / AnyLayout / 自定义 Layout / TipKit / ImageRenderer / PasteButton / Table / Symbol 动效 |
| 系统能力 | 6 | 触感 / 无障碍 / 脱敏 / 外观 / fileImporter / 剪贴板 |
| **灵动岛与小组件** | 9 | Live Activity 启停、三态模拟、锁屏卡片、区域解剖、10 种系统场景、交互按钮（LiveActivityIntent）、能力边界、小组件、ControlWidget |
| UIKit 控件 / 容器 / 绘制 | 10 | UIControl 桥接、UITableView、UICollectionView、UIScrollView、UIImageView、UIGraphicsImageRenderer |
| **UIKit 补充** | 7 | UIAlertController、UIActivityViewController、UIPickerView、UIRefreshControl、8 种手势识别器、CALayer 动画、UIViewPropertyAnimator |
| **iOS 26 专属** | 8 | ConcentricRectangle / backgroundExtensionEffect / scrollEdgeEffectStyle / tabBarMinimizeBehavior / ToolbarSpacer / SwiftUI WebView / 富文本 TextEditor / Chart3D |
| **iOS 27 清单** | 3 | 版本矩阵、iOS 27 变更清单、Liquid Glass 26→27 对比 |
| 前沿 · Liquid Glass | 5 | glassEffect / GlassEffectContainer / 玻璃按钮 / tabViewBottomAccessory / searchToolbarBehavior / glassEffectTransition |
| **iOS 27 专属（默认关闭）** | 8 | reorderable / swipeActionsContainer / crossFade / alert(item:) / ArrangementView / TabSection / 工具栏优先级 / AsyncImage 缓存 |

## 工程信息

| 项 | 值 |
| --- | --- |
| Bundle ID | `com.componentlab.ios27`（扩展 `com.componentlab.ios27.widgets`） |
| 部署目标 | iOS 18.0 |
| 设备 | iPhone + iPad |
| 依赖 | 无第三方库 |
| Targets | `ComponentLab` + `ComponentLabWidgets`（Widget Extension，含 Live Activity / 小组件 / 控制中心控件） |
| 签名 | CI 产出未签名 IPA |

## 本地构建

```bash
open ComponentLab.xcodeproj
# 选自己的 Team 跑真机，或直接选模拟器 ⌘R
```

命令行出未签名 IPA：

```bash
xcodebuild -project ComponentLab.xcodeproj -scheme ComponentLab \
  -configuration Release -sdk iphoneos -destination 'generic/platform=iOS' \
  -archivePath build/ComponentLab.xcarchive \
  CODE_SIGN_IDENTITY="" CODE_SIGNING_REQUIRED=NO CODE_SIGNING_ALLOWED=NO archive

mkdir -p build/Payload
cp -R build/ComponentLab.xcarchive/Products/Applications/ComponentLab.app build/Payload/
cd build && zip -qry ComponentLab-unsigned.ipa Payload
```

## GitHub Actions 出 IPA

推送到 `main` 或手动 `workflow_dispatch`，两条流水线并行：

| 工作流 | Runner | SDK | 说明 |
| --- | --- | --- | --- |
| `build-ipa.yml` | `macos-15` | Xcode 16.4 | 保守版，`#if compiler(>=6.2)` 的 iOS 26 章节自动跳过 |
| `build-ipa-xcode26.yml` | `macos-26` | Xcode 26.6 / iOS 26 SDK | **推荐**，含 Liquid Glass、iOS 26 全章节与 Widget Extension |

两条都会把 `.app` 装进 `Payload/` 打成 `ComponentLab-unsigned.ipa`，连同 `build-log` 一起上传 artifact。

未签名 IPA 不能直接安装：用 Sideloadly / AltStore / TrollStore 自签，或用自己的证书重签，或直接 Xcode 跑真机。

## iOS 27 章节怎么打开

1. 用 Xcode 27 打开工程；
2. Target → Build Settings → `SWIFT_ACTIVE_COMPILATION_CONDITIONS` 追加 `IOS27_SDK`（Debug 与 Release 都加）；
3. 重新编译，侧边栏出现「iOS 27 专属」章节。

仓库 CI 只有 Xcode 26.6，没有 iOS 27 SDK，因此这部分代码**未在本仓库编译验证**，只是按官方文档写好并隔离；即使不开开关，App 里的「iOS 27 清单」章节也能查到全部变更点。

## 覆盖边界

- **必须有独立 target / 真实环境**：Widget、Live Activity、App Intent、通知与键盘扩展、ARKit、StoreKit 商品页、相机、麦克风、定位、蓝牙、iCloud、推送、Metal、CoreML、AV 编辑。其中 Widget / Live Activity / ControlWidget / App Intent 已作为扩展内置。
- **Table**：iPad 才有完整表格形态，iPhone 上系统不呈现。
- **真机专属**：触感反馈、灵动岛真实形态、Live Activity 锁屏卡片需要真机（或支持 Live Activity 的模拟器）；App 内提供了等比模拟页便于对照。

## 验证状态

| 项 | 状态 |
| --- | --- |
| 编译（Xcode 16.4） | 通过 GitHub Actions |
| 编译（Xcode 26.6 / iOS 26 SDK） | 通过 GitHub Actions |
| Widget Extension 嵌入 | 已编译进 `.app/PlugIns/ComponentLabWidgets.appex` |
| 真机运行 | **未执行**（无设备与签名证书） |
