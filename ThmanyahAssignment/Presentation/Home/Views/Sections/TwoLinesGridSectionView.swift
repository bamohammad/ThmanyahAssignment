//
//  TwoLinesGridSectionView.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//


import SwiftUI

// MARK: - TwoLinesGridSectionView
struct TwoLinesGridSectionView: View {
    let content: [ContentItem]
    
    private let gridRows = [
        GridItem(.fixed(UIConstants.ViewHeight.cardHeight), spacing: UIConstants.Spacing.medium, alignment: .center),
        GridItem(.fixed(UIConstants.ViewHeight.cardHeight), spacing: UIConstants.Spacing.medium, alignment: .center)
    ]

    var body: some View {
        GeometryReader { proxy in
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHGrid(rows: gridRows, alignment: .center, spacing: UIConstants.Spacing.medium) {
                    ForEach(content) { item in
                        TwoLinesCard(item: item)
                            .frame(width: proxy.size.width * 0.85)
                    }
                }
                .padding(.horizontal, UIConstants.Spacing.large)
            }
        }
        .frame(height: UIConstants.ViewHeight.twoLinesGrid)
        .accessibilityIdentifier("two_lines_grid_section")
    }
}
