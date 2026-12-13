//
//  UIKitContainersSection.swift
//  ComponentLab
//
//  UIKit 容器桥接：UITableView / UICollectionView（组合布局 + UIHostingConfiguration）/
//  UIScrollView + UIStackView / UIImageView
//

import SwiftUI
import UIKit

extension Catalog {
    static let uikitContainers = LabSection(
        id: "uikit.containers",
        title: "UIKit 容器",
        symbol: "rectangle.grid.1x2",
        summary: "表格、集合视图、滚动视图与图片视图的桥接方式，含 UIHostingConfiguration 反向嵌入 SwiftUI。",
        items: [
            LabItem("uikit.table", "UITableView", "dataSource / insetGrouped / 单元格配置", keywords: ["uitableview", "表格"]) { UIKitTableLabView() },
            LabItem("uikit.collection", "UICollectionView", "组合布局 / UIHostingConfiguration", keywords: ["uicollectionview", "组合布局"]) { UIKitCollectionLabView() },
            LabItem("uikit.scroll", "UIScrollView & UIStackView", "UIKit 滚动容器 / 自动布局堆栈", keywords: ["uiscrollview", "uistackview"]) { UIKitScrollLabView() },
            LabItem("uikit.imageview", "UIImageView", "SF Symbol 着色 / contentMode", keywords: ["uiimageview", "图片视图"]) { UIKitImageLabView() }
        ]
    )
}

// MARK: - UITableView

private struct TableRepresentable: UIViewRepresentable {
    let rows: [String]

    func makeUIView(context: Context) -> UITableView {
        let table = UITableView(frame: .zero, style: .insetGrouped)
        table.dataSource = context.coordinator
        table.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        table.rowHeight = 44
        return table
    }

    func updateUIView(_ uiView: UITableView, context: Context) {
        context.coordinator.rows = rows
        uiView.reloadData()
    }

    func makeCoordinator() -> Coordinator { Coordinator(rows: rows) }

    final class Coordinator: NSObject, UITableViewDataSource {
        var rows: [String]

        init(rows: [String]) {
            self.rows = rows
        }

        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            rows.count
        }

        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
            var content = cell.defaultContentConfiguration()
            content.text = rows[indexPath.row]
            content.secondaryText = "第 \(indexPath.row + 1) 行"
            content.image = UIImage(systemName: "circle.fill")
            cell.contentConfiguration = content
            cell.accessoryType = .disclosureIndicator
            return cell
        }
    }
}

private struct UIKitTableLabView: View {
    private let rows = (1...12).map { "列表项 \($0)" }

    var body: some View {
        DemoPage("UITableView", caption: "UIKit 表格桥接，insetGrouped 样式与系统单元格配置。") {
            DemoCard("表格", note: "点按单元格会打印日志") {
                TableRepresentable(rows: rows)
                    .frame(height: 320)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
        }
    }
}

// MARK: - UICollectionView

private struct CollectionRepresentable: UIViewRepresentable {
    let items: [String]

    func makeUIView(context: Context) -> UICollectionView {
        let item = NSCollectionLayoutItem(
            layoutSize: NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.5), heightDimension: .absolute(64))
        )
        item.contentInsets = NSDirectionalEdgeInsets(top: 4, leading: 4, bottom: 4, trailing: 4)

        let group = NSCollectionLayoutGroup.horizontal(
            layoutSize: NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(64)),
            subitems: [item]
        )
        let section = NSCollectionLayoutSection(group: group)
        let layout = UICollectionViewCompositionalLayout(section: section)

        let collection = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collection.backgroundColor = .clear
        collection.dataSource = context.coordinator
        collection.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "cell")
        return collection
    }

    func updateUIView(_ uiView: UICollectionView, context: Context) {
        context.coordinator.items = items
        uiView.reloadData()
    }

    func makeCoordinator() -> Coordinator { Coordinator(items: items) }

    final class Coordinator: NSObject, UICollectionViewDataSource {
        var items: [String]

        init(items: [String]) {
            self.items = items
        }

        func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
            items.count
        }

        func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath)
            cell.contentConfiguration = UIHostingConfiguration {
                Text(items[indexPath.item])
                    .font(.footnote.weight(.medium))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.accentColor.opacity(0.12), in: RoundedRectangle(cornerRadius: 10, style: .continuous))
            }
            return cell
        }
    }
}

private struct UIKitCollectionLabView: View {
    private let items = (1...10).map { "格子 \($0)" }

    var body: some View {
        DemoPage("UICollectionView", caption: "组合布局两列网格，单元格内容用 UIHostingConfiguration 反向托管 SwiftUI。") {
            DemoCard("两列网格") {
                CollectionRepresentable(items: items)
                    .frame(height: 340)
            }
        }
    }
}

// MARK: - UIScrollView + UIStackView

private struct ScrollStackRepresentable: UIViewRepresentable {
    let lines: [String]

    func makeUIView(context: Context) -> UIScrollView {
        let scrollView = UIScrollView()
        scrollView.alwaysBounceVertical = true

        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            stack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            stack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            stack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])

        for line in lines {
            let label = UILabel()
            label.text = line
            label.font = .preferredFont(forTextStyle: .subheadline)
            label.backgroundColor = .secondarySystemBackground
            label.layer.cornerRadius = 8
            label.clipsToBounds = true
            label.textAlignment = .center
            label.heightAnchor.constraint(equalToConstant: 44).isActive = true
            stack.addArrangedSubview(label)
        }
        return scrollView
    }

    func updateUIView(_ uiView: UIScrollView, context: Context) {}
}

private struct UIKitScrollLabView: View {
    private let lines = (1...15).map { "UILabel 行 \($0)" }

    var body: some View {
        DemoPage("UIScrollView + UIStackView", caption: "纯 UIKit 的滚动容器与自动布局堆栈。") {
            DemoCard("滚动堆栈") {
                ScrollStackRepresentable(lines: lines)
                    .frame(height: 260)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
        }
    }
}

// MARK: - UIImageView

private struct ImageViewRepresentable: UIViewRepresentable {
    let systemName: String
    let tint: UIColor
    var contentMode: UIView.ContentMode = .scaleAspectFit

    func makeUIView(context: Context) -> UIImageView {
        let view = UIImageView()
        view.preferredSymbolConfiguration = UIImage.SymbolConfiguration(pointSize: 64, weight: .regular)
        return view
    }

    func updateUIView(_ uiView: UIImageView, context: Context) {
        uiView.image = UIImage(systemName: systemName)
        uiView.tintColor = tint
        uiView.contentMode = contentMode
    }
}

private struct UIKitImageLabView: View {
    var body: some View {
        DemoPage("UIImageView", caption: "UIImageView 渲染 SF Symbol，并通过 tintColor 着色。") {
            DemoCard("着色") {
                HStack(spacing: 20) {
                    ImageViewRepresentable(systemName: "swift", tint: .systemOrange)
                        .frame(width: 80, height: 80)
                    ImageViewRepresentable(systemName: "hare.fill", tint: .systemTeal)
                        .frame(width: 80, height: 80)
                    ImageViewRepresentable(systemName: "tortoise.fill", tint: .systemPurple)
                        .frame(width: 80, height: 80)
                }
                .frame(maxWidth: .infinity)
            }
        }
    }
}
