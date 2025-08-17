//
//  QueueSectionView.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//


import SwiftUI

// MARK: - QueueSectionView
struct QueueSectionView: View {
    let content: [ContentItem]

    var body: some View {
        FeaturedCard(items: content)
            .padding(.horizontal, UIConstants.Spacing.large)
            .accessibilityIdentifier("queue_section")
    }
}
