//
//  BigSquareSectionView.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//


import SwiftUI

// MARK: - BigSquareSectionView
struct BigSquareSectionView: View {
    let content: [ContentItem]

    var body: some View {
        GeometryReader { proxy in
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(content) { item in
                        BigSquareCard(item: item)
                            .frame(width: proxy.size.width * 0.7, height: UIConstants.ViewHeight.bigSquare)
                            .padding(UIConstants.Spacing.medium)
                    }
                }
                .padding(.horizontal, UIConstants.Spacing.large)
            }
        }
        .frame(height: UIConstants.ViewHeight.bigSquare)
        .accessibilityIdentifier("big_square_section")
    }
}

// MARK: - BigSquareCard
private struct BigSquareCard: View {
    let item: ContentItem
    @Environment(\.theme) private var theme

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            BackgroundImage()
            GradientOverlay()
            ContentOverlay()
        }
        .clipShape(RoundedRectangle(cornerRadius: UIConstants.CornerRadius.extraLarge, style: .continuous))
        .accessibilityIdentifier("big_square_card")
        .accessibilityLabel("Big square content card")
    }
    
    @ViewBuilder
    private func BackgroundImage() -> some View {
        ContentAsyncImage(
            url: item.avatarUrl,
            size: CGSize(width: 300, height: UIConstants.ViewHeight.bigSquare),
            cornerRadius: 0
        )
    }
    
    @ViewBuilder
    private func GradientOverlay() -> some View {
        LinearGradient(
            gradient: Gradient(colors: [
                theme.colors.background.opacity(0.8),
                theme.colors.background.opacity(0.4),
                Color.clear
            ]),
            startPoint: .bottom,
            endPoint: .top
        )
    }
    
    @ViewBuilder
    private func ContentOverlay() -> some View {
        VStack(alignment: .leading, spacing: UIConstants.Spacing.small) {
            Text(item.name)
                .font(theme.typography.title.swiftUI)
                .foregroundColor(theme.colors.text)
                .lineLimit(2)

            if let numberOfEpisodes = item.episodeData?.number {
                Text("\(numberOfEpisodes) حلقات")
                    .font(theme.typography.caption.swiftUI)
                    .foregroundColor(theme.colors.text)
            }
        }
        .padding(UIConstants.Spacing.large)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
