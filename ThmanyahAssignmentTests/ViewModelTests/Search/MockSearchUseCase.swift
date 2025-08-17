//
//  MockSearchUseCase.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

@testable import ThmanyahAssignment
import Foundation

final class MockSearchUseCase: SearchUseCase {
    var stubbedQueries: [String: SearchResult] = [:]
    var stubbedError: Error?
    var executeCallCount = 0
    var lastExecuteQuery: String?
    
    func execute(query: String) async throws -> SearchResult {
        executeCallCount += 1
        lastExecuteQuery = query
        
        if let error = stubbedError {
            throw error
        }
        
        return stubbedQueries[query] ?? TestSearchFactory.makeSearchResult()
    }
    
    func stubExecute(query: String, result: SearchResult) {
        stubbedQueries[query] = result
    }
    
    func stubError(_ error: Error) {
        stubbedError = error
    }
    
    func reset() {
        stubbedQueries.removeAll()
        stubbedError = nil
        executeCallCount = 0
        lastExecuteQuery = nil
    }
}
