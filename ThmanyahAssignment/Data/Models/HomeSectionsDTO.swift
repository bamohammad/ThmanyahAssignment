//
//  HomeSectionsDTO.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//


import Foundation

// MARK: - Home Sections DTOs

struct HomeSectionsListDTO: Codable {
    let sections: [HomeSectionDTO]
    let pagination: PaginationDTO
}

struct HomeSectionDTO: Codable {
    let name: String
    let type: String
    let contentType: String
    let order: Int
    let content: [ContentItemDTO]
    
    enum CodingKeys: String, CodingKey {
        case name
        case type
        case contentType = "content_type"
        case order
        case content
    }
}

struct ContentItemDTO: Codable {
    // Common fields
    let name: String
    let description: String
    let avatarUrl: String
    let duration: Int
    let language: String?
    let score: Double
    
    // All possible fields from different content types
    let podcastId: String?
    let episodeCount: Int?
    let priority: Int?
    let popularityScore: Int?
    let episodeId: String?
    let seasonNumber: Int?
    let episodeType: String?
    let podcastName: String?
    let authorName: String?
    let number: Int?
    let separatedAudioUrl: String?
    let audioUrl: String?
    let releaseDate: String?
    let chapters: [String]?
    let paidIsEarlyAccess: Bool?
    let paidIsNowEarlyAccess: Bool?
    let paidIsExclusive: Bool?
    let paidTranscriptUrl: String?
    let freeTranscriptUrl: String?
    let paidIsExclusivePartially: Bool?
    let paidExclusiveStartTime: Int?
    let paidEarlyAccessDate: String?
    let paidEarlyAccessAudioUrl: String?
    let paidExclusivityType: String?
    let podcastPopularityScore: Int?
    let podcastPriority: Int?
    let audiobookId: String?
    let articleId: String?
    
    enum CodingKeys: String, CodingKey {
        case name, description, duration, language, score
        case avatarUrl = "avatar_url"
        case podcastId = "podcast_id"
        case episodeCount = "episode_count"
        case priority, popularityScore
        case episodeId = "episode_id"
        case seasonNumber = "season_number"
        case episodeType = "episode_type"
        case podcastName = "podcast_name"
        case authorName = "author_name"
        case number
        case separatedAudioUrl = "separated_audio_url"
        case audioUrl = "audio_url"
        case releaseDate = "release_date"
        case chapters
        case paidIsEarlyAccess = "paid_is_early_access"
        case paidIsNowEarlyAccess = "paid_is_now_early_access"
        case paidIsExclusive = "paid_is_exclusive"
        case paidTranscriptUrl = "paid_transcript_url"
        case freeTranscriptUrl = "free_transcript_url"
        case paidIsExclusivePartially = "paid_is_exclusive_partially"
        case paidExclusiveStartTime = "paid_exclusive_start_time"
        case paidEarlyAccessDate = "paid_early_access_date"
        case paidEarlyAccessAudioUrl = "paid_early_access_audio_url"
        case paidExclusivityType = "paid_exclusivity_type"
        case podcastPopularityScore = "podcastPopularityScore"
        case podcastPriority = "podcastPriority"
        case audiobookId = "audiobook_id"
        case articleId = "article_id"
    }
}

struct PaginationDTO: Codable {
    let nextPage: String?
    let totalPages: Int?
    
    enum CodingKeys: String, CodingKey {
        case nextPage = "next_page"
        case totalPages = "total_pages"
    }
}
