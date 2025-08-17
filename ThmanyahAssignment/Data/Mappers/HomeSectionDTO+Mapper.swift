//
//  HomeSectionDTO+Mapper.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import Foundation

extension HomeSectionsListDTO {
    func toDomain() -> HomeSectionsList {
        return HomeSectionsList(
            sections: sections.map { $0.toDomain() },
            pagination: pagination.toDomain()
        )
    }
}

extension HomeSectionDTO {
    func toDomain() -> HomeSection {
        return HomeSection(
            name: name,
            type: SectionType(rawValue: type.replacingOccurrences(of: " ", with: "_")) ?? .square,
            contentType: ContentType(rawValue: contentType) ?? .podcast,
            order: order,
            content: content.map { $0.toDomain(contentType: contentType) }
        )
    }
}

extension ContentItemDTO {
    func toDomain(contentType: String) -> ContentItem {
        let name = self.name
        let description = self.description
        let avatarUrl = URL(string: self.avatarUrl)
        let language = self.language
        let score = self.score

        // Initialize content type specific data based on content type
        let podcastData: PodcastData?
        let episodeData: EpisodeData?
        let audiobookData: AudiobookData?
        let articleData: ArticleData?
        
        switch contentType {
        case "podcast":
            podcastData = PodcastData(from: self)
            episodeData = nil
            audiobookData = nil
            articleData = nil
        case "episode":
            podcastData = nil
            episodeData = EpisodeData(from: self)
            audiobookData = nil
            articleData = nil
        case "audio_book":
            podcastData = nil
            episodeData = nil
            audiobookData = AudiobookData(from: self)
            articleData = nil
        case "audio_article":
            podcastData = nil
            episodeData = nil
            audiobookData = nil
            articleData = ArticleData(from: self)
        default:
            podcastData = nil
            episodeData = nil
            audiobookData = nil
            articleData = nil
        }
        
        let duration = Utilities.formatDuration(self.duration)
        let releaseDate = Utilities.convertStringToDate(self.releaseDate ?? "", withFormat: Utilities.defaultDateFormat)?.timeAgoDisplay() ?? ""
        
        return ContentItem(
            name: name,
            description: description,
            avatarUrl: avatarUrl?.absoluteString ?? "",
            duration: duration,
            language: language,
            score: score,
            podcastData: podcastData,
            episodeData: episodeData,
            audiobookData: audiobookData,
            articleData: articleData,
            releaseDate: releaseDate
        )
    }
}

extension PodcastData {
    init(from dto: ContentItemDTO) {
        podcastId = dto.podcastId ?? ""
        episodeCount = dto.episodeCount ?? 0
        priority = dto.priority ?? 0
        popularityScore = dto.popularityScore ?? 0
    }
}

extension EpisodeData {
    init(from dto: ContentItemDTO) {
        episodeId = dto.episodeId ?? ""
        seasonNumber = dto.seasonNumber
        episodeType = dto.episodeType ?? ""
        podcastName = dto.podcastName ?? ""
        authorName = dto.authorName ?? ""
        number = dto.number
        separatedAudioUrl = dto.separatedAudioUrl
        audioUrl = dto.audioUrl
        releaseDate = dto.releaseDate ?? ""
        podcastId = dto.podcastId ?? ""
        chapters = dto.chapters ?? []
        paidIsEarlyAccess = dto.paidIsEarlyAccess ?? false
        paidIsNowEarlyAccess = dto.paidIsNowEarlyAccess ?? false
        paidIsExclusive = dto.paidIsExclusive ?? false
        paidTranscriptUrl = dto.paidTranscriptUrl
        freeTranscriptUrl = dto.freeTranscriptUrl
        paidIsExclusivePartially = dto.paidIsExclusivePartially ?? false
        paidExclusiveStartTime = dto.paidExclusiveStartTime ?? 0
        paidEarlyAccessDate = dto.paidEarlyAccessDate
        paidEarlyAccessAudioUrl = dto.paidEarlyAccessAudioUrl
        paidExclusivityType = dto.paidExclusivityType
        podcastPopularityScore = dto.podcastPopularityScore ?? 0
        podcastPriority = dto.podcastPriority ?? 0
    }
}

extension AudiobookData {
    init(from dto: ContentItemDTO) {
        audiobookId = dto.audiobookId ?? ""
        authorName = dto.authorName ?? ""
        releaseDate = dto.releaseDate ?? ""
    }
}

extension ArticleData {
    init(from dto: ContentItemDTO) {
        articleId = dto.articleId ?? ""
        authorName = dto.authorName ?? ""
        releaseDate = dto.releaseDate ?? ""
    }
}

extension PaginationDTO {
    func toDomain() -> HomePaginationInfo {
        return HomePaginationInfo(
            nextPage: nextPage,
            totalPages: totalPages ?? 1
        )
    }
}
