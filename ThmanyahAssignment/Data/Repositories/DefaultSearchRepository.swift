//
//  DefaultSearchRepository.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import Foundation

final class DefaultSearchRepository: SearchRepository {
    private let api: SearchAPI
    
    init(api: SearchAPI) {
        self.api = api
    }
    
    func search(query: String) async throws -> SearchResult {
        let dto = try await api.search(query: query)
        return dto.toDomain()
    }
}
