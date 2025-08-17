//
//  ThemeColors.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import SwiftUI

// MARK: - ThemeColors
/// Comprehensive color system for the app
/// Organized by semantic meaning and usage
struct ThemeColors {
    
    // MARK: - Core Colors
    /// Primary brand and essential colors
    let primary: Color           // Main brand color (Warm Orange)
    let background: Color        // Main app background
    let text: Color             // Primary text color
    let secondaryText: Color    // Secondary/supporting text
    let error: Color            // Error states and warnings
    
    // MARK: - Background Colors
    /// Background variations for different UI layers
    let backgroundLight: Color      // Light background for cards
    let secondaryBackground: Color  // Secondary background areas
    let cardBackground: Color       // Card and component backgrounds
    let tabBarBackground: Color     // Tab bar background
    let navigationBackground: Color // Navigation bar background
    
    // MARK: - Accent Colors
    /// Brand accent colors for highlights and actions
    let warmOrange: Color   // Main orange accent
    let tealAccent: Color   // Teal accent for success/positive
    let redAccent: Color    // Red accent for actions/alerts
    
    // MARK: - Gradients
    /// Predefined gradients for visual appeal
    let gradientTealSeafoam: LinearGradient  // Teal gradient
    let gradientMintGold: LinearGradient     // Mint to gold gradient
    let gradientOrangeWarm: LinearGradient   // Orange gradient
    let gradientRedAccent: LinearGradient    // Red gradient

    // MARK: - Light Theme Colors
    static let light = ThemeColors(
        // Core Colors
        primary: Color(hex: "#FF6B35"),      // Warm orange primary
        background: Color(hex: "#F8F9FA"),   // Light gray background
        text: Color(hex: "#1A1A1A"),         // Dark text
        secondaryText: Color(hex: "#6B7280"), // Medium gray
        error: Color(hex: "#DC2626"),        // Red error
        
        // Background Colors
        backgroundLight: Color(hex: "#FFFFFF"),     // Pure white
        secondaryBackground: Color(hex: "#F3F4F6"), // Light secondary bg
        cardBackground: Color(hex: "#1D1E2B"),      // White cards
        tabBarBackground: Color(hex: "#FFFFFF"),    // White tab bar
        navigationBackground: Color(hex: "#FFFFFF"), // White navigation
        
        // Accent Colors
        warmOrange: Color(hex: "#FFB600"),   // Main orange accent
        tealAccent: Color(hex: "#14B8A6"),   // Teal accent
        redAccent: Color(hex: "#FF2E1E"),    // Red accent
        
        // Gradients
        gradientTealSeafoam: LinearGradient(
            colors: [Color(hex: "#14B8A6"), Color(hex: "#0D9488")],
            startPoint: .leading,
            endPoint: .trailing
        ),
        gradientMintGold: LinearGradient(
            colors: [Color(hex: "#84CC16"), Color(hex: "#EAB308")],
            startPoint: .leading,
            endPoint: .trailing
        ),
        gradientOrangeWarm: LinearGradient(
            colors: [Color(hex: "#FF6B35"), Color(hex: "#F97316")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        ),
        gradientRedAccent: LinearGradient(
            colors: [Color(hex: "#EF4444"), Color(hex: "#DC2626")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    )

    // MARK: - Dark Theme Colors
    static let dark = ThemeColors(
        // Core Colors
        primary: Color(hex: "#FF6B35"),      // Same warm orange
        background: Color(hex: "#0F0F0F"),   // Very dark background
        text: Color(hex: "#FFFFFF"),         // White text
        secondaryText: Color(hex: "#A1A1AA"), // Light gray
        error: Color(hex: "#F87171"),        // Lighter red for dark mode
        
        // Background Colors
        backgroundLight: Color(hex: "#1A1A1A"),     // Dark gray
        secondaryBackground: Color(hex: "#171717"), // Darker secondary bg
        cardBackground: Color(hex: "#1D1E2B"),      // Dark cards
        tabBarBackground: Color(hex: "#0F0F0F"),    // Very dark tab bar
        navigationBackground: Color(hex: "#171717"), // Dark navigation
        
        // Accent Colors
        warmOrange: Color(hex: "#FFB600"),   // Same orange accent
        tealAccent: Color(hex: "#2DD4BF"),   // Brighter teal for dark mode
        redAccent: Color(hex: "#FF2E1E"),    // Lighter red for visibility
        
        // Gradients (with opacity for dark mode)
        gradientTealSeafoam: LinearGradient(
            colors: [
                Color(hex: "#2DD4BF").opacity(0.8),
                Color(hex: "#14B8A6").opacity(0.8)
            ],
            startPoint: .leading,
            endPoint: .trailing
        ),
        gradientMintGold: LinearGradient(
            colors: [
                Color(hex: "#A3E635").opacity(0.8),
                Color(hex: "#FDE047").opacity(0.8)
            ],
            startPoint: .leading,
            endPoint: .trailing
        ),
        gradientOrangeWarm: LinearGradient(
            colors: [
                Color(hex: "#FF6B35").opacity(0.9),
                Color(hex: "#FB923C").opacity(0.9)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        ),
        gradientRedAccent: LinearGradient(
            colors: [
                Color(hex: "#F87171").opacity(0.9),
                Color(hex: "#EF4444").opacity(0.9)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    )
}

// MARK: - Color Usage Guide
/*
 COLOR USAGE GUIDE:
 
 Core Colors:
 - primary: Main brand color, primary buttons, highlights
 - background: Main app background
 - text: Primary text, headings, important content
 - secondaryText: Supporting text, descriptions, metadata
 - error: Error messages, warnings, destructive actions
 
 Background Colors:
 - backgroundLight: Card backgrounds, elevated surfaces
 - secondaryBackground: Secondary areas, side panels
 - cardBackground: Card and component backgrounds
 - tabBarBackground: Tab bar and bottom navigation
 - navigationBackground: Navigation bars and headers
 
 Accent Colors:
 - warmOrange: Brand accent, call-to-action buttons
 - tealAccent: Success states, positive actions
 - redAccent: Destructive actions, alerts, important highlights
 
 Gradients:
 - gradientTealSeafoam: Success states, positive feedback
 - gradientMintGold: Premium features, special content
 - gradientOrangeWarm: Brand elements, primary actions
 - gradientRedAccent: Destructive actions, warnings
 */

// MARK: - Color Extension for Hex Support
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
