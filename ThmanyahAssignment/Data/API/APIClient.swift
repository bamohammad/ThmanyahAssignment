//
//  APIClient.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import Foundation

protocol APIClient {
    func request<T: Decodable>(_ request: APIRequest) async throws -> T
}

final class DefaultAPIClient: APIClient {
    private let session: URLSession = .shared

    func request<T: Decodable>(_ request: APIRequest) async throws -> T {
        guard let baseURL = request.baseURL else {
            throw URLError(.badURL)
        }

        var urlComponents = URLComponents(url: baseURL.appendingPathComponent(request.path),
                                          resolvingAgainstBaseURL: false)
        urlComponents?.queryItems = request.queryItems

        guard let url = urlComponents?.url else {
            throw URLError(.badURL)
        }

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method.rawValue
        urlRequest.allHTTPHeaderFields = request.headers
        urlRequest.httpBody = request.body

        let (data, response) = try await session.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse,
              200 ..< 300 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(T.self, from: data)
    }
}
