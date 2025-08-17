//
//  TwoLinesCard.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//


import SwiftUI

// MARK: - TwoLinesCard
struct TwoLinesCard: View {
    let item: ContentItem
    @Environment(\.theme) private var theme

    var body: some View {
        HStack(spacing: UIConstants.Spacing.medium) {
            ContentAsyncImage(
                url: item.avatarUrl,
                size: UIConstants.ImageSize.small,
                cornerRadius: UIConstants.CornerRadius.medium
            )

            ContentDetails()
        }
        .padding(UIConstants.Spacing.large)
        .clipShape(RoundedRectangle(cornerRadius: UIConstants.CornerRadius.medium, style: .continuous))
        .accessibilityIdentifier("two_lines_card")
        .accessibilityLabel("Two lines content card")
    }
    
    @ViewBuilder
    private func ContentDetails() -> some View {
        VStack(alignment: .leading, spacing: UIConstants.Spacing.small) {
            if !item.releaseDate.isEmpty {
                Text(item.releaseDate)
                    .font(theme.typography.caption.swiftUI)
                    .foregroundColor(theme.colors.secondaryText)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            Text(item.name)
                .font(theme.typography.subheadline.swiftUI)
                .foregroundColor(theme.colors.text)
                .lineLimit(2)
                .frame(maxWidth: .infinity, alignment: .leading)

            ActionRow()
        }
    }
    
    @ViewBuilder
    private func ActionRow() -> some View {
        HStack(spacing: UIConstants.Spacing.large) {
            DurationCard(duration: item.duration, style: .standard)

            Spacer()
            
            ActionButtons()
        }
    }
    
    @ViewBuilder
    private func ActionButtons() -> some View {
        HStack(spacing: UIConstants.Spacing.medium) {
            Button(action: { /* add to playlist */ }) {
                Image(systemName: "text.badge.plus")
                    .font(theme.typography.actionButton.swiftUI)
                    .foregroundColor(theme.colors.secondaryText)
            }
            
            Button(action: { /* more options */ }) {
                Image(systemName: "ellipsis")
                    .font(theme.typography.actionButton.swiftUI)
                    .foregroundColor(theme.colors.secondaryText)
            }
        }
    }
}
