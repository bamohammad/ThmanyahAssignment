//
//  SearchResult.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import Foundation

// MARK: - Search Domain Entities

struct SearchResult: Equatable {
    let sections: [SearchSection]
}

struct SearchSection: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let type: String
    let contentType: String
    let order: String
    let content: [SearchContentItem]
}

struct SearchContentItem: Identifiable, Equatable {
    let id = UUID()
    let podcastId: String
    let name: String
    let description: String
    let avatarUrl: String
    let episodeCount: Int
    let duration: String
    let language: String
    let priority: String
    let popularityScore: String
    let score: String
    var releaseDate: String = ""
}
