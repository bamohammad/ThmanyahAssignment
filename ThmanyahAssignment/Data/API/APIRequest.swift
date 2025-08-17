//
//  APIRequest.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//


import Foundation

struct APIRequest {
    var path: String
    var baseURL: URL?
    var method: HTTPMethod
    var headers: [String: String] = ["Content-Type": "application/json"]
    var queryItems: [URLQueryItem] = []
    var body: Data? = nil
}

enum HTTPMethod: String {
    case GET, POST, PATCH, PUT, DELETE
}
