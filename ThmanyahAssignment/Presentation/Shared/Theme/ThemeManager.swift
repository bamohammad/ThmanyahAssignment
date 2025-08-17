//
//  ThemeManager.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//


import SwiftUI

final class ThemeManager: ObservableObject {
    static let shared = ThemeManager()
    
    @Published private(set) var currentThemeMode: AppThemeMode = .dark
    
    private init() {}

    var currentTheme: AppTheme {
        switch currentThemeMode {
        case .light: return .light
        case .dark: return .dark
        }
    }

    var isDarkMode: Bool {
        currentThemeMode == .dark
    }

    func toggleTheme() {
        currentThemeMode = (currentThemeMode == .light) ? .dark : .light
    }

    func setLight() {
        currentThemeMode = .light
    }

    func setDark() {
        currentThemeMode = .dark
    }
}
