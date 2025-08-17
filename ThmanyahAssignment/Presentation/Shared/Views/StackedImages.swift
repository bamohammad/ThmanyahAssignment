//
//  StackedImages.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//


import SwiftUI

// MARK: - StackedImages
struct StackedImages: View {
    @Environment(\.theme) private var theme

    let imageUrls: [URL?]
    let stackOffset: CGFloat
    let imageSize: CGSize
    let maxVisibleImages: Int
    let imageCornerRadius: CGFloat
    let imageContainerPadding: CGFloat
    let imageContainerRadius: CGFloat

    init(
        imageUrls: [URL?],
        stackOffset: CGFloat = 12,
        imageSize: CGSize = UIConstants.ImageSize.medium,
        maxVisibleImages: Int = 4,
        imageCornerRadius: CGFloat = UIConstants.CornerRadius.medium,
        imageContainerPadding: CGFloat = 4,
        imageContainerRadius: CGFloat = UIConstants.CornerRadius.large
    ) {
        self.imageUrls = imageUrls
        self.stackOffset = stackOffset
        self.imageSize = imageSize
        self.maxVisibleImages = maxVisibleImages
        self.imageCornerRadius = imageCornerRadius
        self.imageContainerPadding = imageContainerPadding
        self.imageContainerRadius = imageContainerRadius
    }

    var body: some View {
        let visibleImages = Array(imageUrls.prefix(maxVisibleImages))
        let imageCount = visibleImages.count
        let totalWidth = imageSize.width + max(0, CGFloat(imageCount - 1)) * stackOffset

        ZStack(alignment: .trailing) {
            ForEach(Array(visibleImages.enumerated()), id: \.offset) { index, url in
                ImageContainer(url: url)
                    .frame(width: imageSize.width, height: imageSize.height)
                    .offset(x: -CGFloat(index) * stackOffset)
                    .zIndex(Double(maxVisibleImages - index))
            }
        }
        .frame(width: totalWidth, height: imageSize.height, alignment: .trailing)
        .padding(UIConstants.Spacing.small)
    }

    @ViewBuilder
    private func ImageContainer(url: URL?) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: imageContainerRadius, style: .continuous)
                .fill(.clear)

            ContentAsyncImage(
                url: url,
                size: imageSize,
                cornerRadius: imageCornerRadius
            )
            .padding(imageContainerPadding)
        }
    }
}
