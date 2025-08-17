//
//  SearchViewWrapper.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 16/08/2025.
//

import SwiftUI
import UIKit

struct SearchViewWrapper: UIViewControllerRepresentable {
    let viewModel: SearchViewModel
    let dismissAction: () -> Void
    
    func makeUIViewController(context: Context) -> UINavigationController {
        let searchVC = SearchVC.create(viewModel: viewModel)
        searchVC.dismissAction = dismissAction
        let navController = UINavigationController(rootViewController: searchVC)
        return navController
    }
    
    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {
        // Update if needed
    }
}

struct SearchScreenView: View {
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        SearchViewWrapper(
            viewModel: SearchViewModel(
                useCase: DIContainer.shared.resolve(SearchUseCase.self)
            ),
            dismissAction: { presentationMode.wrappedValue.dismiss() }
        )
        .ignoresSafeArea(.all)
        .navigationBarHidden(true)
    }
}
