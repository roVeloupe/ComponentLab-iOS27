# ComponentLab · iOS 27 组件实验室

一个 App 把 iOS 上能用的 UI 组件挨个跑一遍：SwiftUI 全部控件与容器、UIKit 控件桥接、Swift Charts、MapKit、AVKit、PhotosUI、WebKit、Core Graphics，外加 iOS 26/27 的 Liquid Glass。

**15 个章节 / 89 个组件页面 / 每页多个样式变体**，全部可交互。任何点击、拖动、开关都会写进「事件日志」（导航栏右上角图标），用来确认这个控件在当前系统上真的工作。

完整清单见 [COVERAGE.md](COVERAGE.md)。

## 工程信息

| 项 | 值 |
|---|---|
| Bundle ID | `com.componentlab.ios27` |
| 部署目标 | iOS 18.0 |
| 设备 | iPhone + iPad |
| 依赖 | 无第三方库 |
| 签名 | 默认不签名（CI 产出未签名 IPA） |
| Xcode | Xcode 16 及以上（`#if compiler(>=6.2)` 自动启用 iOS 26 章节） |

## 本地构建

```bash
open ComponentLab.xcodeproj
# 选自己的 Team，真机运行；或直接选模拟器 ⌘R
```

命令行产出未签名 IPA：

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
|---|---|---|---|
| `build-ipa.yml` | `macos-15` | Xcode 16 / iOS 18 SDK | 保守版，`#if compiler(>=6.2)` 章节自动跳过 |
| `build-ipa-xcode26.yml` | `macos-26` | Xcode 26.6 / iOS 26 SDK | **推荐**，编译进 Liquid Glass 章节，产物 `ComponentLab-ipa-xcode26` |

流程：

1. `macos-15` runner 上 `xcodebuild archive`（关闭签名）；
2. 把 `.app` 装进 `Payload/` 打包成 `ComponentLab-unsigned.ipa`；
3. 产物上传为 artifact：`ComponentLab-unsigned-ipa`（另有 `build-log`）。

未签名 IPA 不能直接装，需要自签（Sideloadly / TrollStore / 自己的证书重签）或用 Xcode 直接跑真机。

## 目录结构

```
ComponentLab.xcodeproj/          手写 pbxproj，使用 Xcode 16 的同步文件夹（新增 .swift 免改工程）
ComponentLab/
  ComponentLabApp.swift          @main
  Assets.xcassets/               AppIcon / AccentColor
  Core/
    Catalog.swift                目录模型：LabSection / LabItem
    EventLog.swift               @Observable 事件日志 + 日志面板
    LabScaffold.swift            DemoPage / DemoCard / ValuePill
    RootView.swift               目录页 + 搜索 + 关于页
  Sections/
    ControlsSection.swift        14 页：Button…ControlGroup
    LayoutSection.swift           8 页：Stack/Grid/ViewThatFits/Geometry/safeArea/滚动
    ContainersSection.swift       9 页：List/Form/Disclosure/TabView/Navigation/Search
    GraphicsSection.swift         6 页：Shape/Gradient/Canvas/滤镜/Symbols/Image
    TypographySection.swift       4 页：Font/Text/AttributedString/格式化
    PresentationSection.swift     8 页：Sheet/全屏/Popover/Alert/确认框/contextMenu/Inspector/Toolbar
    AnimationSection.swift        6 页：基础/弹簧/Phase/Keyframe/matchedGeometry/contentTransition
    GesturesSection.swift         6 页：Tap/LongPress/Drag/捏合旋转/组合/Hover
    MediaSection.swift            5 页：VideoPlayer/Map/PhotosPicker/WKWebView/语音合成
    ChartsSection.swift           5 页：Bar/Line-Area/Point-Rule/Sector/交互
    SystemSection.swift           6 页：触感/无障碍/脱敏/外观/文件选择/剪贴板
    UIKitControlsSection.swift    UIKit 控件桥接
    UIKitContainersSection.swift  UITableView/UICollectionView/UIScrollView/UIImageView
    UIKitDrawingSection.swift     UIGraphicsImageRenderer / UIView.animate
    FrontierSection.swift         iOS 26+ Liquid Glass（编译期 + 运行期双重判断）
```

## 覆盖边界

- **单 target 内做不到的**：Widget、Live Activity、App Intent、通知/键盘扩展、ARKit 世界追踪、StoreKit 商品页（需 StoreKit 配置文件）。这些要独立 target 或系统授权，未塞进本工程，清单在 COVERAGE.md 末尾。
- **iOS 26/27 新 API**：`FrontierSection.swift` 用 `#if compiler(>=6.2)` 包裹，运行期再 `#available(iOS 26.0, *)`。旧 Xcode 编译时整段跳过，不影响工程。
- **WebKit 的 SwiftUI 原生 `WebView`、`RichTextEditor`、Foundation Models**：API 名称在不同 SDK 上仍有变动，未纳入默认编译（避免污染构建）。当前用 `WKWebView` 桥接覆盖网页容器能力。需要时新建一个文件，按下面形式接入：

```swift
#if compiler(>=6.2)
import SwiftUI
import WebKit

@available(iOS 26.0, *)
struct NativeWebViewDemo: View {
    var body: some View {
        WebView(url: URL(string: "https://www.apple.com")!)
    }
}
#endif
```

## 验证状态

| 项 | 状态 |
|---|---|
| 源码编写 / 括号结构检查 | 已完成（20 个 Swift 文件结构平衡检查通过） |
| 编译 | **已通过** GitHub Actions 两条流水线（Xcode 16.4 与 Xcode 26.6，`xcodebuild archive` 均无错误） |
| IPA 产物 | `ComponentLab-unsigned.ipa`，arm64，3.98 MB，含 1024 图标与 Liquid Glass 章节 |
| 真机运行 | **未执行**（没有设备与签名证书，未做安装验证） |

如果 CI 报编译错误，按日志修 `Sections/` 下对应文件即可；工程用同步文件夹，新增文件不用改 pbxproj。
