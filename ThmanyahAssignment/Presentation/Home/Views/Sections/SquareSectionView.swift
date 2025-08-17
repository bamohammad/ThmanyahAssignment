//
//  SquareSectionView.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//


import SwiftUI

// MARK: - SquareSectionView
struct SquareSectionView: View {
    let content: [ContentItem]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: UIConstants.Spacing.large) {
                ForEach(content.prefix(10)) { item in
                    SquareCard(item: item)
                }
            }
            .padding(.horizontal, UIConstants.Spacing.large)
        }
        .accessibilityIdentifier("square_section")
    }
}
