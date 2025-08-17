//
//  HomeViewModel.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import Foundation

@MainActor
final class HomeViewModel: ObservableObject {
    @Published private(set) var state: Loadable<[HomeSection]> = .idle
    @Published private(set) var isLoadingMore: Bool = false
    
    private let useCase: GetHomeSectionsUseCase
    private var fetchTask: Task<Void, Never>?
    var isRefreshing = false
    
    // MARK: - Pagination
    private let pageSize = 10
    private var currentPage = 1
    private var totalPages = 1
    
    init(useCase: GetHomeSectionsUseCase) {
        self.useCase = useCase
    }
    
    func loadData() {
        cancelCurrentTask()
        resetPagination()
        setLoadingState()
        fetchHomeSections(page: 1, isRefresh: false)
    }
    
    func refresh() async {
        guard !state.isLoading, !isRefreshing else {
            return
        }
        cancelCurrentTask()
        resetPagination()
        isRefreshing = true
        fetchHomeSections(page: 1, isRefresh: true)
    }
    
    func loadNextPageIfNeeded(currentItem: HomeSection?) {
        guard shouldLoadNextPage(currentItem: currentItem) else {
            return
        }
        currentPage += 1
        isLoadingMore = true
        fetchHomeSections(page: currentPage, isRefresh: false)
    }
    
    // MARK: - Private Helpers
    
    private func resetPagination() {
        currentPage = 1
        totalPages = 1
    }
    
    private func setLoadingState() {
        state = .loading
        isLoadingMore = false
    }
    
    private func shouldLoadNextPage(currentItem: HomeSection?) -> Bool {
        guard let currentItem else {
            return false
        }
        return currentItem.id == state.value?.last?.id &&
            currentPage < totalPages &&
            !state.isLoading &&
            !isLoadingMore
    }
    
    private func fetchHomeSections(page: Int, isRefresh: Bool) {
        let existingItems = state.value ?? []
        
        fetchTask = Task { [weak self] in
            guard let self else {
                return
            }
            do {
                let response = try await useCase.execute(page: page)
                
                let combined = page == 1
                    ? response.sections
                    : existingItems + response.sections
                
                state = .loaded(combined)
                totalPages = response.pagination.totalPages
                isLoadingMore = false
                isRefreshing = false
            } catch {
                state = isRefresh ? .loaded(existingItems) : .failed(error)
                isLoadingMore = false
                isRefreshing = false
            }
        }
    }
    
    private func cancelCurrentTask() {
        fetchTask?.cancel()
        fetchTask = nil
    }
}
