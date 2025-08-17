//
//  SearchAPI.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import Foundation

protocol SearchAPI {
    func search(query: String) async throws -> SearchResultDTO
}

final class DefaultSearchAPI: SearchAPI {
    private let client: APIClient

    init(client: APIClient) {
        self.client = client
    }

    func search(query: String) async throws -> SearchResultDTO {
        let request = APIRequest(
            path: "search",
            baseURL: URL(string: "https://mock.apidog.com/m1/735111-711675-default")!,
            method: .GET,
            queryItems: [
                URLQueryItem(name: "q", value: query)
            ]
        )
        return try await client.request(request)
    }
}
