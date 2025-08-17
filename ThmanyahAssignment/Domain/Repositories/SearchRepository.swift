//
//  SearchRepository.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import Foundation

protocol SearchRepository {
    func search(query: String) async throws -> SearchResult
}
