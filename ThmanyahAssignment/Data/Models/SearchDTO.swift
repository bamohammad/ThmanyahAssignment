//
//  SearchDTO.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import Foundation

// MARK: - Search DTOs

struct SearchResultDTO: Codable {
    let sections: [SearchSectionDTO]
}

struct SearchSectionDTO: Codable {
    let name: String
    let type: String
    let contentType: String
    let order: String
    let content: [SearchContentItemDTO]
    
    enum CodingKeys: String, CodingKey {
        case name
        case type
        case contentType = "content_type"
        case order
        case content
    }
}

struct SearchContentItemDTO: Codable {
    let podcastId: String
    let name: String
    let description: String
    let avatarUrl: String
    let episodeCount: String
    let duration: String
    let language: String
    let priority: String
    let popularityScore: String
    let score: String
    
    enum CodingKeys: String, CodingKey {
        case podcastId = "podcast_id"
        case name
        case description
        case avatarUrl = "avatar_url"
        case episodeCount = "episode_count"
        case duration
        case language
        case priority
        case popularityScore = "popularityScore"
        case score
    }
}