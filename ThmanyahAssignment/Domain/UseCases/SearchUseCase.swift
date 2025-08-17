//
//  SearchUseCase.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import Foundation

protocol SearchUseCase {
    func execute(query: String) async throws -> SearchResult
}

final class DefaultSearchUseCase: SearchUseCase {
    private let repository: SearchRepository
    
    init(repository: SearchRepository) {
        self.repository = repository
    }
    
    func execute(query: String) async throws -> SearchResult {
        return try await repository.search(query: query)
    }
}
