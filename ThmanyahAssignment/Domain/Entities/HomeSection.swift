//
//  HomeSection.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import Foundation

// MARK: - Home Sections Domain Entities

struct HomeSectionsList: Equatable {
    let sections: [HomeSection]
    let pagination: HomePaginationInfo
}

struct HomeSection: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let type: SectionType
    let contentType: ContentType
    let order: Int
    let content: [ContentItem]
    let isFeatured = Bool.random() // Randomly set for demo purposes
}

enum SectionType: String, CaseIterable {
    case square
    case twoLinesGrid = "2_lines_grid"
    case bigSquare = "big_square"
    case queue

    var displayName: String {
        switch self {
        case .square:
            return "Square"
        case .twoLinesGrid:
            return "Two Lines Grid"
        case .bigSquare:
            return "Big Square"
        case .queue:
            return "Queue"
        }
    }
}

enum ContentType: String, CaseIterable {
    case podcast
    case episode
    case audioBook = "audio_book"
    case audioArticle = "audio_article"

    var displayName: String {
        switch self {
        case .podcast:
            return "Podcast"
        case .episode:
            return "Episode"
        case .audioBook:
            return "Audiobook"
        case .audioArticle:
            return "Audio Article"
        }
    }
}

struct ContentItem: Identifiable, Equatable {
    let id = UUID() // Generated ID for SwiftUI

    /// Common fields
    let name: String
    let description: String
    let avatarUrl: URL?
    let language: String?
    let score: Double
    let releaseDate: String
    let duration: String

    /// Content type specific data
    let podcastData: PodcastData?
    let episodeData: EpisodeData?
    let audiobookData: AudiobookData?
    let articleData: ArticleData?

    init(name: String,
         description: String,
         avatarUrl: String,
         duration: String,
         language: String?,
         score: Double,
         podcastData: PodcastData? = nil,
         episodeData: EpisodeData? = nil,
         audiobookData: AudiobookData? = nil,
         articleData: ArticleData? = nil,
         releaseDate: String) {
        self.name = name
        self.description = description
        self.avatarUrl = URL(string: avatarUrl)
        self.language = language
        self.score = score
        self.podcastData = podcastData
        self.episodeData = episodeData
        self.audiobookData = audiobookData
        self.articleData = articleData
        self.releaseDate = Utilities.convertStringToDate(releaseDate, withFormat: "")?.timeAgoDisplay() ?? ""
        self.duration = duration
    }
}

struct PodcastData: Equatable {
    let podcastId: String
    let episodeCount: Int
    let priority: Int
    let popularityScore: Int
}

struct EpisodeData: Equatable {
    let episodeId: String
    let seasonNumber: Int?
    let episodeType: String
    let podcastName: String
    let authorName: String
    let number: Int?
    let separatedAudioUrl: String?
    let audioUrl: String?
    let releaseDate: String
    let podcastId: String
    let chapters: [String]
    let paidIsEarlyAccess: Bool
    let paidIsNowEarlyAccess: Bool
    let paidIsExclusive: Bool
    let paidTranscriptUrl: String?
    let freeTranscriptUrl: String?
    let paidIsExclusivePartially: Bool
    let paidExclusiveStartTime: Int
    let paidEarlyAccessDate: String?
    let paidEarlyAccessAudioUrl: String?
    let paidExclusivityType: String?
    let podcastPopularityScore: Int
    let podcastPriority: Int
}

struct AudiobookData: Equatable {
    let audiobookId: String
    let authorName: String
    let releaseDate: String
}

struct ArticleData: Equatable {
    let articleId: String
    let authorName: String
    let releaseDate: String
}

struct HomePaginationInfo: Equatable {
    let nextPage: String?
    let totalPages: Int

    var hasNextPage: Bool {
        nextPage != nil
    }
}
