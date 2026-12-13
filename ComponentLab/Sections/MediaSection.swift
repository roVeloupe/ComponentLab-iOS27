//
//  MediaSection.swift
//  ComponentLab
//
//  媒体与系统集成：VideoPlayer / Map / PhotosPicker / WKWebView / 语音合成
//

import SwiftUI
import AVKit
import AVFoundation
import MapKit
import PhotosUI
import WebKit

extension Catalog {
    static let media = LabSection(
        id: "media",
        title: "媒体与系统",
        symbol: "play.rectangle",
        summary: "视频播放、地图、相册选择、网页容器与语音合成，均使用公开 API。",
        items: [
            LabItem("media.video", "VideoPlayer", "AVKit 播放器 / 播放暂停 / HLS 流", keywords: ["视频", "videoplayer", "avkit"]) { VideoLabView() },
            LabItem("media.map", "Map", "Marker / Annotation / 相机位置 / 地图样式", keywords: ["地图", "mapkit", "marker"]) { MapLabView() },
            LabItem("media.photos", "PhotosPicker", "相册选择 / 异步加载图片", keywords: ["相册", "photospicker", "图片选择"]) { PhotosLabView() },
            LabItem("media.web", "WKWebView", "网页容器 / 加载进度 / JS 开关", keywords: ["网页", "wkwebview", "webkit"]) { WebLabView() },
            LabItem("media.speech", "AVSpeechSynthesizer", "文本转语音 / 语言与语速", keywords: ["语音", "朗读", "tts"]) { SpeechLabView() }
        ]
    )
}

// MARK: - Video

private struct VideoLabView: View {
    @State private var player = AVPlayer(url: URL(string: "https://devstreaming-cdn.apple.com/videos/streaming/examples/img_bipbop_adv_example_fmp4/master.m3u8")!)

    var body: some View {
        DemoPage("VideoPlayer", caption: "AVKit 的 SwiftUI 播放器，使用 Apple 官方示例 HLS 流。") {
            DemoCard("播放器") {
                VideoPlayer(player: player)
                    .frame(height: 210)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }

            DemoCard("控制") {
                HStack(spacing: 10) {
                    Button {
                        player.play()
                        labLog("VideoPlayer", "play")
                    } label: {
                        Label("播放", systemImage: "play.fill")
                    }
                    .buttonStyle(.borderedProminent)

                    Button {
                        player.pause()
                        labLog("VideoPlayer", "pause")
                    } label: {
                        Label("暂停", systemImage: "pause.fill")
                    }
                    .buttonStyle(.bordered)

                    Button {
                        player.seek(to: .zero)
                        labLog("VideoPlayer", "seek to 0")
                    } label: {
                        Label("回到开头", systemImage: "gobackward")
                    }
                    .buttonStyle(.bordered)
                }
            }

            DemoCard("说明") {
                Text("真机与模拟器都能播放；若网络受限，播放器会显示加载圈。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - Map

private struct MapLabView: View {
    @State private var camera: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 31.2304, longitude: 121.4737),
            span: MKCoordinateSpan(latitudeDelta: 0.08, longitudeDelta: 0.08)
        )
    )

    private let poi = CLLocationCoordinate2D(latitude: 31.2397, longitude: 121.4998)

    var body: some View {
        DemoPage("Map", caption: "MapKit 的 SwiftUI 地图，支持标记、自定义标注与相机控制。") {
            DemoCard("地图") {
                Map(position: $camera) {
                    Marker("人民广场", coordinate: poi)
                        .tint(.orange)
                    Annotation("自定义标注", coordinate: CLLocationCoordinate2D(latitude: 31.2243, longitude: 121.4768)) {
                        Image(systemName: "star.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.yellow, .orange)
                    }
                }
                .mapStyle(.standard(elevation: .realistic, pointsOfInterest: .including([.cafe, .restaurant])))
                .mapControls {
                    MapCompass()
                    MapScaleView()
                }
                .frame(height: 260)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            DemoCard("相机控制") {
                HStack(spacing: 10) {
                    Button("回到上海") {
                        withAnimation {
                            camera = .region(
                                MKCoordinateRegion(
                                    center: CLLocationCoordinate2D(latitude: 31.2304, longitude: 121.4737),
                                    span: MKCoordinateSpan(latitudeDelta: 0.08, longitudeDelta: 0.08)
                                )
                            )
                        }
                    }
                    .buttonStyle(.bordered)

                    Button("拉近") {
                        withAnimation {
                            camera = .camera(MapCamera(centerCoordinate: poi, distance: 1200))
                        }
                    }
                    .buttonStyle(.bordered)
                }
            }
        }
    }
}

// MARK: - Photos

private struct PhotosLabView: View {
    @State private var item: PhotosPickerItem?
    @State private var image: Image?
    @State private var isBusy = false

    var body: some View {
        DemoPage("PhotosPicker", caption: "系统相册选择器，选完异步读取图片数据。") {
            DemoCard("选择照片") {
                VStack(spacing: 12) {
                    PhotosPicker(selection: $item, matching: .images, photoLibrary: .shared()) {
                        Label("从相册选择", systemImage: "photo.on.rectangle")
                    }
                    .buttonStyle(.borderedProminent)

                    if isBusy {
                        ProgressView()
                    }

                    if let image {
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(height: 200)
                            .frame(maxWidth: .infinity)
                            .clipped()
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    } else {
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Color.secondary.opacity(0.12))
                            .frame(height: 140)
                            .overlay(
                                Label("还没有选择图片", systemImage: "photo")
                                    .foregroundStyle(.secondary)
                            )
                    }
                }
            }
        }
        .task(id: item) {
            guard let item else { return }
            isBusy = true
            defer { isBusy = false }
            if let data = try? await item.loadTransferable(type: Data.self), let uiImage = UIImage(data: data) {
                image = Image(uiImage: uiImage)
                labLog("PhotosPicker", "已加载 \(data.count) 字节")
            } else {
                labLog("PhotosPicker", "读取失败")
            }
        }
    }
}

// MARK: - Web

private struct WebViewBox: UIViewRepresentable {
    let url: URL
    @Binding var progress: Double
    @Binding var title: String

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.addObserver(context.coordinator, forKeyPath: #keyPath(WKWebView.estimatedProgress), options: [.new], context: nil)
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    static func dismantleUIView(_ uiView: WKWebView, coordinator: Coordinator) {
        uiView.removeObserver(coordinator, forKeyPath: #keyPath(WKWebView.estimatedProgress))
    }

    final class Coordinator: NSObject, WKNavigationDelegate {
        private let parent: WebViewBox

        init(_ parent: WebViewBox) {
            self.parent = parent
        }

        override func observeValue(
            forKeyPath keyPath: String?,
            of object: Any?,
            change: [NSKeyValueChangeKey: Any]?,
            context: UnsafeMutableRawPointer?
        ) {
            guard keyPath == #keyPath(WKWebView.estimatedProgress),
                  let webView = object as? WKWebView else { return }
            DispatchQueue.main.async {
                self.parent.progress = webView.estimatedProgress
            }
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            parent.title = webView.title ?? "无标题"
            labLog("WKWebView", "加载完成：\(parent.title)")
        }
    }
}

private struct WebLabView: View {
    @State private var progress: Double = 0
    @State private var pageTitle = "加载中"

    var body: some View {
        DemoPage("WKWebView", caption: "UIKit 网页容器桥接；SwiftUI 原生 WebView 见「前沿」章节。") {
            DemoCard("网页容器", note: "加载 apple.com 移动版") {
                VStack(spacing: 8) {
                    ProgressView(value: progress)
                        .tint(.blue)
                    WebViewBox(url: URL(string: "https://www.apple.com/cn/")!, progress: $progress, title: $pageTitle)
                        .frame(height: 260)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    LabInfoRow(title: "标题", value: pageTitle)
                }
            }
        }
    }
}

// MARK: - Speech

private struct SpeechLabView: View {
    @State private var synthesizer = AVSpeechSynthesizer()
    @State private var text = "你好，这里是 iOS 组件实验室。"
    @State private var rate: Double = 0.5

    var body: some View {
        DemoPage("AVSpeechSynthesizer", caption: "把文字读出来，可调语速。") {
            DemoCard("文本") {
                TextField("要朗读的文字", text: $text, axis: .vertical)
                    .lineLimit(2...4)
                    .textFieldStyle(.roundedBorder)
                HStack {
                    Text("语速")
                    Slider(value: $rate, in: 0.3...0.8)
                    ValuePill(text: String(format: "%.2f", rate))
                }
            }

            DemoCard("控制") {
                HStack(spacing: 10) {
                    Button {
                        speak()
                    } label: {
                        Label("朗读", systemImage: "speaker.wave.2.fill")
                    }
                    .buttonStyle(.borderedProminent)

                    Button {
                        synthesizer.stopSpeaking(at: .immediate)
                        labLog("Speech", "stop")
                    } label: {
                        Label("停止", systemImage: "stop.fill")
                    }
                    .buttonStyle(.bordered)
                }
            }
        }
    }

    private func speak() {
        synthesizer.stopSpeaking(at: .immediate)
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "zh-CN")
        utterance.rate = Float(rate)
        synthesizer.speak(utterance)
        labLog("Speech", "朗读：\(text)")
    }
}
