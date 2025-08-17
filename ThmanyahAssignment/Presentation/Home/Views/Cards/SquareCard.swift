//
//  SquareCard.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//


import SwiftUI

// MARK: - SquareCard
struct SquareCard: View {
    let item: ContentItem
    @Environment(\.theme) private var theme

    var body: some View {
        VStack(alignment: .leading, spacing: UIConstants.Spacing.medium) {
            ContentAsyncImage(
                url: item.avatarUrl,
                size: UIConstants.ImageSize.large,
                cornerRadius: UIConstants.CornerRadius.medium
            )
            
            ContentDetails()
        }
        .frame(width: UIConstants.ImageSize.large.width)
        .accessibilityIdentifier("square_card")
        .accessibilityLabel("Square content card")
    }
    
    @ViewBuilder
    private func ContentDetails() -> some View {
        VStack(alignment: .leading, spacing: UIConstants.Spacing.small) {
            Text(item.name)
                .font(theme.typography.body.swiftUI)
                .foregroundColor(theme.colors.text)
                .lineLimit(1)
                .multilineTextAlignment(.leading)
            
            HStack{
                DurationCard(duration: item.duration, style: .standard)
                
                if !item.releaseDate.isEmpty {
                    Text(item.releaseDate)
                        .font(theme.typography.caption.swiftUI)
                        .foregroundColor(theme.colors.secondaryText)
                        .lineLimit(1)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
