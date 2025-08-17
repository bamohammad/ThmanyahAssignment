//
//  MockSearchAPI.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

@testable import ThmanyahAssignment
import Foundation

final class MockSearchAPI: SearchAPI {
    var result: Result<SearchResultDTO, Error> = .failure(NSError(domain: "Test", code: -1009))
    
    func search(query: String) async throws -> SearchResultDTO {
        switch result {
        case .success(let dto):
            return dto
        case .failure(let error):
            throw error
        }
    }
}
