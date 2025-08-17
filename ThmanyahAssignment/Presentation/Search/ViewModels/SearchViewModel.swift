//
//  SearchViewModel.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import Foundation
import Combine

@MainActor
final class SearchViewModel: ObservableObject {
    @Published private(set) var state: Loadable<SearchResult> = .loading
    @Published var searchQuery: String = ""
    
    private let useCase: SearchUseCase
    private var searchTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()
    
    // For UIKit compatibility
    var searchResults: [SearchSectionCellVMProtocol] {
        switch state {
        case .loaded(let results):
            return results.sections.map { SearchSectionCellVM(data:$0) }
        default:
            return []
        }
    }
    
    init(useCase: SearchUseCase) {
        self.useCase = useCase
        setupSearchDebouncing()
    }
    
    func updateSearchQuery(_ query: String) {
        searchQuery = query
    }
    
    private func setupSearchDebouncing() {
        $searchQuery
            .debounce(for: .milliseconds(400), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] query in
                Task {
                    await self?.performSearch(query: query)
                }
            }
            .store(in: &cancellables)
    }
    
    private func performSearch(query: String) async {
        print("Performing search for query: \(query)")
        guard !query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            state = .idle
            return
        }
        
        cancelCurrentTask()
        state = .loading
        
        searchTask = Task { [weak self] in
            guard let self else { return }
            
            do {
                let result = try await useCase.execute(query: query)
                // Convert single SearchResult to array for UIKit compatibility
                state = .loaded(result)
            } catch {
                state = .failed(error)
            }
        }
    }
    
    func clearSearch() {
        searchQuery = ""
        state = .idle
        cancelCurrentTask()
    }
    
    
    private func cancelCurrentTask() {
        searchTask?.cancel()
        searchTask = nil
    }
}
