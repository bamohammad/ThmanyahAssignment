//
//  ThemeTypography.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import SwiftUI

// MARK: - Custom Font Extension
extension Font {
    /// IBM Plex Sans Arabic font family
    static func ibmPlexSansArabic(size: CGFloat, weight: Font.Weight = .regular) -> Font {
        let fontName = getIBMPlexSansArabicFontName(for: weight)
        return Font.custom(fontName, size: size)
    }
    
    private static func getIBMPlexSansArabicFontName(for weight: Font.Weight) -> String {
        switch weight {
        case .ultraLight, .thin:
            return "IBMPlexSansArabic-Thin"
        case .light:
            return "IBMPlexSansArabic-Light"
        case .regular:
            return "IBMPlexSansArabic"
        case .medium:
            return "IBMPlexSansArabic-Medium"
        case .semibold:
            return "IBMPlexSansArabic-SemiBold"
        case .bold, .heavy, .black:
            return "IBMPlexSansArabic-Bold"
        default:
            return "IBMPlexSansArabic"
        }
    }
}

extension UIFont {
    /// IBM Plex Sans Arabic font family for UIKit
    static func ibmPlexSansArabic(size: CGFloat, weight: UIFont.Weight = .regular) -> UIFont {
        let fontName = getIBMPlexSansArabicFontName(for: weight)
        return UIFont(name: fontName, size: size) ?? UIFont.systemFont(ofSize: size, weight: weight)
    }
    
    private static func getIBMPlexSansArabicFontName(for weight: UIFont.Weight) -> String {
        switch weight {
        case .ultraLight, .thin:
            return "IBMPlexSansArabic-Thin"
        case .light:
            return "IBMPlexSansArabic-Light"
        case .regular:
            return "IBMPlexSansArabic"
        case .medium:
            return "IBMPlexSansArabic-Medium"
        case .semibold:
            return "IBMPlexSansArabic-SemiBold"
        case .bold, .heavy, .black:
            return "IBMPlexSansArabic-Bold"
        default:
            return "IBMPlexSansArabic"
        }
    }
}

// MARK: - Universal Font Style
/// A font style that works with both SwiftUI and UIKit
struct UniversalFont {
    let size: CGFloat
    let swiftUIWeight: Font.Weight
    let uiKitWeight: UIFont.Weight
    
    /// SwiftUI Font
    var swiftUI: Font {
        return Font.ibmPlexSansArabic(size: size, weight: swiftUIWeight)
    }
    
    /// UIKit Font
    var uiKit: UIFont {
        return UIFont.ibmPlexSansArabic(size: size, weight: uiKitWeight)
    }
    
    init(size: CGFloat, weight: Font.Weight) {
        self.size = size
        self.swiftUIWeight = weight
        self.uiKitWeight = weight.uiKitEquivalent
    }
}

// MARK: - Font Weight Conversion
extension Font.Weight {
    /// Convert SwiftUI Font.Weight to UIFont.Weight
    var uiKitEquivalent: UIFont.Weight {
        switch self {
        case .ultraLight:
            return .ultraLight
        case .thin:
            return .thin
        case .light:
            return .light
        case .regular:
            return .regular
        case .medium:
            return .medium
        case .semibold:
            return .semibold
        case .bold:
            return .bold
        case .heavy:
            return .heavy
        case .black:
            return .black
        default:
            return .regular
        }
    }
}

// MARK: - ThemeTypography
/// Comprehensive typography system for the app
/// Each property works with both SwiftUI and UIKit
struct ThemeTypography {
    
    // MARK: - Text Hierarchy
    /// Main text styles for content hierarchy
    let largeTitle: UniversalFont    // 20pt, bold - Main page titles
    let title: UniversalFont         // 18pt, bold - Section headers
    let title2: UniversalFont        // 17pt, semibold - Subsection headers
    let headline: UniversalFont      // 16pt, semibold - Card titles
    let subheadline: UniversalFont   // 16pt, medium - Secondary titles
    let body: UniversalFont          // 14pt, medium - Main content text
    let caption: UniversalFont       // 12pt, regular - Supporting text
    let smallCaption: UniversalFont  // 10pt, regular - Metadata text
    
    // MARK: - Interactive Elements
    /// Fonts for interactive UI elements
    let playButton: UniversalFont    // 20pt, semibold - Play button icons
    let actionButton: UniversalFont  // 18pt, semibold - Action button icons
    let retryIcon: UniversalFont     // 14pt, medium - Retry button icons
    
    // MARK: - Specialized Elements
    /// Fonts for specific UI components
    let errorIcon: UniversalFont     // 48pt, light - Error state icons
    let durationIcon: UniversalFont  // 10pt, regular - Duration indicator icons
    let durationText: UniversalFont  // 12pt, medium - Duration text
    
    // MARK: - SwiftUI Typography Extensions
    struct SwiftUI {
        let typography: ThemeTypography
        
        var largeTitle: Font { typography.largeTitle.swiftUI }
        var title: Font { typography.title.swiftUI }
        var title2: Font { typography.title2.swiftUI }
        var headline: Font { typography.headline.swiftUI }
        var subheadline: Font { typography.subheadline.swiftUI }
        var body: Font { typography.body.swiftUI }
        var caption: Font { typography.caption.swiftUI }
        var smallCaption: Font { typography.smallCaption.swiftUI }
        var playButton: Font { typography.playButton.swiftUI }
        var actionButton: Font { typography.actionButton.swiftUI }
        var retryIcon: Font { typography.retryIcon.swiftUI }
        var errorIcon: Font { typography.errorIcon.swiftUI }
        var durationIcon: Font { typography.durationIcon.swiftUI }
        var durationText: Font { typography.durationText.swiftUI }
    }
    
    // MARK: - UIKit Typography Extensions
    struct UIKit {
        let typography: ThemeTypography
        
        var largeTitle: UIFont { typography.largeTitle.uiKit }
        var title: UIFont { typography.title.uiKit }
        var title2: UIFont { typography.title2.uiKit }
        var headline: UIFont { typography.headline.uiKit }
        var subheadline: UIFont { typography.subheadline.uiKit }
        var body: UIFont { typography.body.uiKit }
        var caption: UIFont { typography.caption.uiKit }
        var smallCaption: UIFont { typography.smallCaption.uiKit }
        var playButton: UIFont { typography.playButton.uiKit }
        var actionButton: UIFont { typography.actionButton.uiKit }
        var retryIcon: UIFont { typography.retryIcon.uiKit }
        var errorIcon: UIFont { typography.errorIcon.uiKit }
        var durationIcon: UIFont { typography.durationIcon.uiKit }
        var durationText: UIFont { typography.durationText.uiKit }
    }
    
    // MARK: - Computed Properties for Easy Access
    var swiftUI: SwiftUI { SwiftUI(typography: self) }
    var uiKit: UIKit { UIKit(typography: self) }
    
    // MARK: - Light Theme Typography
    static let light = ThemeTypography(
        // Text Hierarchy
        largeTitle: UniversalFont(size: 20, weight: .bold),
        title: UniversalFont(size: 18, weight: .bold),
        title2: UniversalFont(size: 17, weight: .semibold),
        headline: UniversalFont(size: 16, weight: .semibold),
        subheadline: UniversalFont(size: 16, weight: .medium),
        body: UniversalFont(size: 14, weight: .medium),
        caption: UniversalFont(size: 12, weight: .regular),
        smallCaption: UniversalFont(size: 10, weight: .regular),
        
        // Interactive Elements
        playButton: UniversalFont(size: 20, weight: .semibold),
        actionButton: UniversalFont(size: 18, weight: .semibold),
        retryIcon: UniversalFont(size: 14, weight: .medium),
        
        // Specialized Elements
        errorIcon: UniversalFont(size: 48, weight: .light),
        durationIcon: UniversalFont(size: 10, weight: .regular),
        durationText: UniversalFont(size: 12, weight: .medium)
    )
    
    // MARK: - Dark Theme Typography
    static let dark = ThemeTypography(
        // Text Hierarchy
        largeTitle: UniversalFont(size: 20, weight: .bold),
        title: UniversalFont(size: 18, weight: .bold),
        title2: UniversalFont(size: 17, weight: .semibold),
        headline: UniversalFont(size: 16, weight: .semibold),
        subheadline: UniversalFont(size: 16, weight: .medium),
        body: UniversalFont(size: 14, weight: .medium),
        caption: UniversalFont(size: 12, weight: .regular),
        smallCaption: UniversalFont(size: 10, weight: .regular),
        
        // Interactive Elements
        playButton: UniversalFont(size: 20, weight: .semibold),
        actionButton: UniversalFont(size: 18, weight: .semibold),
        retryIcon: UniversalFont(size: 14, weight: .medium),
        
        // Specialized Elements
        errorIcon: UniversalFont(size: 48, weight: .light),
        durationIcon: UniversalFont(size: 10, weight: .regular),
        durationText: UniversalFont(size: 12, weight: .medium)
    )
}

// MARK: - Usage Examples
/*
 
 // SwiftUI Usage:
 Text("Hello World")
     .font(theme.typography.largeTitle.swiftUI)
 // OR the new cleaner syntax:
 Text("Hello World")
     .font(theme.typography.swiftUI.largeTitle)
 
 // UIKit Usage:
 label.font = theme.typography.largeTitle.uiKit
 // OR the new cleaner syntax:
 label.font = theme.typography.uiKit.largeTitle
 
 */
