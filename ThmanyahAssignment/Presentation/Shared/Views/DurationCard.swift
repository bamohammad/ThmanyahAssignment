//
//  DurationCard.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//


import SwiftUI

// MARK: - DurationCard
struct DurationCard: View {
    let duration: String
    let style: DurationCardStyle
    @Environment(\.theme) private var theme
    
    enum DurationCardStyle {
        case compact
        case standard
        case prominent
        
        var fontSize: CGFloat {
            switch self {
            case .compact: return 10
            case .standard: return 12
            case .prominent: return 14
            }
        }
        
        var padding: EdgeInsets {
            switch self {
            case .compact: 
                return EdgeInsets(top: 4, leading: 8, bottom: 4, trailing: 8)
            case .standard:
                return EdgeInsets(top: 6, leading: 12, bottom: 6, trailing: 12)
            case .prominent:
                return EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16)
            }
        }
        
        var iconSize: CGFloat {
            switch self {
            case .compact: return 8
            case .standard: return 10
            case .prominent: return 12
            }
        }
    }
    
    init(duration: String, style: DurationCardStyle = .standard) {
        self.duration = duration
        self.style = style
    }
    
    var body: some View {
        HStack(spacing: UIConstants.Spacing.extraSmall) {
            Image(systemName: "play.fill")
                .font(theme.typography.durationIcon.swiftUI)
            
            Text(duration)
                .font(theme.typography.durationText.swiftUI)
                .lineLimit(1)
                .layoutPriority(1)
                .fixedSize(horizontal: true, vertical: true)
            
        }
        .foregroundColor(theme.colors.text)
        .padding(style.padding)
        .background(theme.colors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: UIConstants.CornerRadius.medium, style: .continuous))
    }
}
