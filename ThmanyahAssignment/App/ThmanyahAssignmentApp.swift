//
//  ThmanyahAssignmentApp.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import SwiftUI

@main
struct ThmanyahAssignmentApp: App {
    @StateObject private var themeManager = ThemeManager.shared
    
    init() {
        setupDependencies()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.theme, themeManager.currentTheme)
                .environmentObject(themeManager)
        }
    }
    
    private func setupDependencies() {
        let container = DIContainer.shared
        container.registerAPIs()
        container.registerRepositories()
        container.registerUseCases()
    }
}
