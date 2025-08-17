//
//  AppTheme.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//


import SwiftUI

struct AppTheme {
    let colors: ThemeColors
    let typography: ThemeTypography
    let colorScheme: ColorScheme

    static let light = AppTheme(
        colors: ThemeColors.light,
        typography: ThemeTypography.light,
        colorScheme: .light
    )

    static let dark = AppTheme(
        colors: ThemeColors.dark,
        typography: ThemeTypography.dark,
        colorScheme: .dark
    )
}


enum AppThemeMode: Equatable {
    case light
    case dark
}
