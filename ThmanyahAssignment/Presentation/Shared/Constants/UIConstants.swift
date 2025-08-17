import SwiftUI

// MARK: - UIConstants
enum UIConstants {
    enum Spacing {
        static let extraSmall: CGFloat = 4
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let extraLarge: CGFloat = 24
        static let huge: CGFloat = 32
    }
    
    enum CornerRadius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let extraLarge: CGFloat = 20
    }
    
    enum ImageSize {
        static let thumbnail = CGSize(width: 60, height: 60)
        static let small = CGSize(width: 88, height: 88)
        static let medium = CGSize(width: 120, height: 120)
        static let large = CGSize(width: 140, height: 140)
        static let hero = CGSize(width: 300, height: 200)
    }
    
    enum ViewHeight {
        static let twoLinesGrid: CGFloat = 300
        static let bigSquare: CGFloat = 200
        static let cardHeight: CGFloat = 120
    }
    
    enum Animations {
        static let quick: Animation = .easeInOut(duration: 0.2)
        static let standard: Animation = .easeInOut(duration: 0.3)
        static let slow: Animation = .easeInOut(duration: 0.5)
    }
}
