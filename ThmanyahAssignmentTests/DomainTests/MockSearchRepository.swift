//
//  MockSearchRepository.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

@testable import ThmanyahAssignment
import Foundation

final class MockSearchRepository: SearchRepository {
    var stubbedQueries: [String: SearchResult] = [:]
    var stubbedError: Error?
    var searchCallCount = 0
    var lastSearchQuery: String?
    
    func search(query: String) async throws -> SearchResult {
        searchCallCount += 1
        lastSearchQuery = query
        
        if let error = stubbedError {
            throw error
        }
        
        return stubbedQueries[query] ?? TestSearchFactory.makeSearchResult()
    }
    
    func stubSearch(query: String, result: SearchResult) {
        stubbedQueries[query] = result
    }
    
    func stubError(_ error: Error) {
        stubbedError = error
    }
    
    func reset() {
        stubbedQueries.removeAll()
        stubbedError = nil
        searchCallCount = 0
        lastSearchQuery = nil
    }
}
