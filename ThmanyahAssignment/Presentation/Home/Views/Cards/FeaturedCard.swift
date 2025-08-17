//
//  FeaturedCard.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//


import SwiftUI

// MARK: - FeaturedCard
struct FeaturedCard: View {
    let items: [ContentItem]
    @Environment(\.theme) private var theme

    var body: some View {
        ZStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: UIConstants.CornerRadius.extraLarge)
                .fill(theme.colors.cardBackground)

            HStack {
                StackedImages(imageUrls: items.map { $0.avatarUrl })

                VStack(spacing: UIConstants.Spacing.large) {
                    if let firstItem = items.first {
                        ContentInfo(item: firstItem)
                    }

                    PlayButton()
                }
                .padding(.trailing, UIConstants.Spacing.small)
            }
            .padding(UIConstants.Spacing.medium)
        }
        .accessibilityIdentifier("featured_card")
        .accessibilityLabel("Featured content card")
    }
    
    @ViewBuilder
    private func ContentInfo(item: ContentItem) -> some View {
        VStack(alignment: .leading, spacing: UIConstants.Spacing.small) {
            Text(item.name)
                .font(theme.typography.subheadline.swiftUI)
                .foregroundColor(theme.colors.text)
                .lineLimit(2)
                .multilineTextAlignment(.leading)

            HStack(spacing: UIConstants.Spacing.small) {
                Text(item.releaseDate)
                    .font(theme.typography.caption.swiftUI)
                    .foregroundColor(theme.colors.error)

                Text(item.duration)
                    .font(theme.typography.caption.swiftUI)
                    .foregroundColor(theme.colors.text)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    @ViewBuilder
    private func PlayButton() -> some View {
        HStack {
            Spacer()
            Button(action: {
                // Play action
            }) {
                Image(systemName: "play.fill")
                    .font(theme.typography.playButton.swiftUI)
                    .foregroundColor(theme.colors.tabBarBackground)
                    .frame(width: 44, height: 44)
                    .background(theme.colors.backgroundLight)
                    .clipShape(Circle())
            }
        }
    }
}
