//
//  ContentView.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        HomeView(
            viewModel: HomeViewModel(
                useCase: DIContainer.shared.resolve(GetHomeSectionsUseCase.self)
            )
        )
    }
}

#Preview {
    ContentView()
}
