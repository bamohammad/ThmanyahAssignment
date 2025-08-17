//
//  ContentAsyncImage.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//


import SwiftUI

// MARK: - ContentAsyncImage
struct ContentAsyncImage: View {
    let url: URL?
    let size: CGSize
    let cornerRadius: CGFloat
    let contentMode: ContentMode
    
    @Environment(\.theme) private var theme
    
    init(
        url: URL?,
        size: CGSize,
        cornerRadius: CGFloat = UIConstants.CornerRadius.medium,
        contentMode: ContentMode = .fill
    ) {
        self.url = url
        self.size = size
        self.cornerRadius = cornerRadius
        self.contentMode = contentMode
    }
    
    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case let .success(image):
                image
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
            case .failure:
                PlaceholderView()
            case .empty:
                PlaceholderView()
            @unknown default:
                PlaceholderView()
            }
        }
        .frame(width: size.width, height: size.height)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
    }
    
    @ViewBuilder
    private func PlaceholderView() -> some View {
        Rectangle()
            .fill(theme.colors.secondaryBackground)
            .overlay(
                ProgressView()
                    .scaleEffect(0.8)
                    .foregroundColor(theme.colors.secondaryText)
            )
    }
}
