//
//  HomeAPI.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//


import Foundation

protocol HomeAPI {
    func fetchHomeSections(page: Int) async throws -> HomeSectionsListDTO
}

final class DefaultHomeAPI: HomeAPI {
    private let client: APIClient

    init(client: APIClient) {
        self.client = client
    }

    func fetchHomeSections(page: Int) async throws -> HomeSectionsListDTO {
        let request = APIRequest(
            path: "home_sections",
            baseURL: URL(string: "https://api-v2-b2sit6oh3a-uc.a.run.app")!,
            method: .GET,
            queryItems: [
                URLQueryItem(name: "page", value: "\(page)")
            ]
        )
        return try await client.request(request)
    }
}
