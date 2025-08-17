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
    @StateObject private var viewModel: SearchViewModel
    @Environment(\.presentationMode) var presentationMode
    
    init(viewModel: SearchViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        SearchViewWrapper(viewModel: viewModel, dismissAction: { presentationMode.wrappedValue.dismiss() })
            .ignoresSafeArea(.all)
            .navigationBarHidden(true)
    }
}
