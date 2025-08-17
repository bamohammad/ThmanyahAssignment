//
//  TestHomeSectionsDTOFactory.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 18/06/2025.
//

@testable import ThmanyahAssignment
import Foundation

enum TestHomeSectionsDTOFactory {
    static func makeHomeSectionsListDTO(
        sections: [HomeSectionDTO] = [makeHomeSectionDTO()],
        nextPage: String? = "2",
        totalPages: Int? = 5
    ) -> HomeSectionsListDTO {
        HomeSectionsListDTO(
            sections: sections,
            pagination: makePaginationDTO(nextPage: nextPage, totalPages: totalPages)
        )
    }
    
    static func makeHomeSectionDTO(
        name: String = "Mock Section",
        type: String = "square",
        contentType: String = "podcast",
        order: Int = 1,
        content: [ContentItemDTO] = [makeContentItemDTO()]
    ) -> HomeSectionDTO {
        HomeSectionDTO(
            name: name,
            type: type,
            contentType: contentType,
            order: order,
            content: content
        )
    }
    
    static func makeContentItemDTO(
        name: String = "Mock Content",
        description: String = "Mock description",
        avatarUrl: String = "https://example.com/avatar.jpg",
        duration: Int = 1800,
        language: String? = "en",
        score: Double = 4.5,
        podcastId: String? = "podcast-123",
        episodeCount: Int? = 50,
        priority: Int? = 1,
        popularityScore: Int? = 95,
        episodeId: String? = nil,
        seasonNumber: Int? = nil,
        episodeType: String? = nil,
        podcastName: String? = "Test Podcast",
        authorName: String? = "Test Author",
        number: Int? = nil,
        separatedAudioUrl: String? = nil,
        audioUrl: String? = nil,
        releaseDate: String? = "2025-01-15",
        chapters: [String]? = nil,
        paidIsEarlyAccess: Bool? = false,
        paidIsNowEarlyAccess: Bool? = false,
        paidIsExclusive: Bool? = false,
        paidTranscriptUrl: String? = nil,
        freeTranscriptUrl: String? = nil,
        paidIsExclusivePartially: Bool? = false,
        paidExclusiveStartTime: Int? = 0,
        paidEarlyAccessDate: String? = nil,
        paidEarlyAccessAudioUrl: String? = nil,
        paidExclusivityType: String? = nil,
        podcastPopularityScore: Int? = 95,
        podcastPriority: Int? = 1,
        audiobookId: String? = nil,
        articleId: String? = nil
    ) -> ContentItemDTO {
        ContentItemDTO(
            name: name,
            description: description,
            avatarUrl: avatarUrl,
            duration: duration,
            language: language,
            score: score,
            podcastId: podcastId,
            episodeCount: episodeCount,
            priority: priority,
            popularityScore: popularityScore,
            episodeId: episodeId,
            seasonNumber: seasonNumber,
            episodeType: episodeType,
            podcastName: podcastName,
            authorName: authorName,
            number: number,
            separatedAudioUrl: separatedAudioUrl,
            audioUrl: audioUrl,
            releaseDate: releaseDate,
            chapters: chapters,
            paidIsEarlyAccess: paidIsEarlyAccess,
            paidIsNowEarlyAccess: paidIsNowEarlyAccess,
            paidIsExclusive: paidIsExclusive,
            paidTranscriptUrl: paidTranscriptUrl,
            freeTranscriptUrl: freeTranscriptUrl,
            paidIsExclusivePartially: paidIsExclusivePartially,
            paidExclusiveStartTime: paidExclusiveStartTime,
            paidEarlyAccessDate: paidEarlyAccessDate,
            paidEarlyAccessAudioUrl: paidEarlyAccessAudioUrl,
            paidExclusivityType: paidExclusivityType,
            podcastPopularityScore: podcastPopularityScore,
            podcastPriority: podcastPriority,
            audiobookId: audiobookId,
            articleId: articleId
        )
    }
    
    static func makePaginationDTO(
        nextPage: String? = "2",
        totalPages: Int? = 5
    ) -> PaginationDTO {
        PaginationDTO(
            nextPage: nextPage,
            totalPages: totalPages
        )
    }
    
    // Convenience methods for different content types
    static func makePodcastContentItemDTO(
        name: String = "Tech Talk Today",
        description: String = "Latest technology insights and discussions",
        avatarUrl: String = "https://example.com/tech-podcast.jpg",
        duration: Int = 2400,
        language: String? = "en",
        score: Double = 4.8,
        podcastId: String = "tech-podcast-123",
        episodeCount: Int = 75,
        priority: Int = 1,
        popularityScore: Int = 95,
        podcastName: String = "Tech Talk Today",
        authorName: String = "Tech Expert"
    ) -> ContentItemDTO {
        makeContentItemDTO(
            name: name,
            description: description,
            avatarUrl: avatarUrl,
            duration: duration,
            language: language,
            score: score,
            podcastId: podcastId,
            episodeCount: episodeCount,
            priority: priority,
            popularityScore: popularityScore,
            podcastName: podcastName,
            authorName: authorName
        )
    }
    
    static func makeEpisodeContentItemDTO(
        name: String = "AI Revolution",
        description: String = "Understanding artificial intelligence",
        avatarUrl: String = "https://example.com/ai-episode.jpg",
        duration: Int = 1800,
        language: String? = "en",
        score: Double = 4.6,
        episodeId: String = "episode-789",
        seasonNumber: Int = 1,
        episodeType: String = "regular",
        podcastName: String = "Tech Talk Today",
        authorName: String = "AI Specialist",
        number: Int = 15,
        audioUrl: String = "https://example.com/ai-episode.mp3",
        releaseDate: String = "2025-01-15",
        podcastId: String = "tech-podcast-123",
        chapters: [String] = ["Chapter 1", "Chapter 2"],
        paidIsEarlyAccess: Bool = false,
        paidIsNowEarlyAccess: Bool = false,
        paidIsExclusive: Bool = false,
        paidTranscriptUrl: String? = nil,
        freeTranscriptUrl: String? = nil,
        paidIsExclusivePartially: Bool = false,
        paidExclusiveStartTime: Int = 0,
        paidEarlyAccessDate: String? = nil,
        paidEarlyAccessAudioUrl: String? = nil,
        paidExclusivityType: String? = nil,
        podcastPopularityScore: Int = 95,
        podcastPriority: Int = 1
    ) -> ContentItemDTO {
        makeContentItemDTO(
            name: name,
            description: description,
            avatarUrl: avatarUrl,
            duration: duration,
            language: language,
            score: score,
            podcastId: nil,
            episodeCount: nil,
            priority: nil,
            popularityScore: nil,
            episodeId: episodeId,
            seasonNumber: seasonNumber,
            episodeType: episodeType,
            podcastName: podcastName,
            authorName: authorName,
            number: number,
            separatedAudioUrl: nil,
            audioUrl: audioUrl,
            releaseDate: releaseDate,
            chapters: chapters,
            paidIsEarlyAccess: paidIsEarlyAccess,
            paidIsNowEarlyAccess: paidIsNowEarlyAccess,
            paidIsExclusive: paidIsExclusive,
            paidTranscriptUrl: paidTranscriptUrl,
            freeTranscriptUrl: freeTranscriptUrl,
            paidIsExclusivePartially: paidIsExclusivePartially,
            paidExclusiveStartTime: paidExclusiveStartTime,
            paidEarlyAccessDate: paidEarlyAccessDate,
            paidEarlyAccessAudioUrl: paidEarlyAccessAudioUrl,
            paidExclusivityType: paidExclusivityType,
            podcastPopularityScore: podcastPopularityScore,
            podcastPriority: podcastPriority,
            audiobookId: nil,
            articleId: nil
        )
    }
    
    static func makeAudiobookContentItemDTO(
        name: String = "The Great Novel",
        description: String = "A compelling audiobook experience",
        avatarUrl: String = "https://example.com/audiobook.jpg",
        duration: Int = 7200,
        language: String? = "en",
        score: Double = 4.7,
        audiobookId: String = "audiobook-789",
        authorName: String = "Famous Author",
        releaseDate: String = "2025-01-15"
    ) -> ContentItemDTO {
        makeContentItemDTO(
            name: name,
            description: description,
            avatarUrl: avatarUrl,
            duration: duration,
            language: language,
            score: score,
            podcastId: nil,
            episodeCount: nil,
            priority: nil,
            popularityScore: nil,
            episodeId: nil,
            seasonNumber: nil,
            episodeType: nil,
            podcastName: nil,
            authorName: authorName,
            number: nil,
            separatedAudioUrl: nil,
            audioUrl: nil,
            releaseDate: releaseDate,
            chapters: nil,
            paidIsEarlyAccess: nil,
            paidIsNowEarlyAccess: nil,
            paidIsExclusive: nil,
            paidTranscriptUrl: nil,
            freeTranscriptUrl: nil,
            paidIsExclusivePartially: nil,
            paidExclusiveStartTime: nil,
            paidEarlyAccessDate: nil,
            paidEarlyAccessAudioUrl: nil,
            paidExclusivityType: nil,
            podcastPopularityScore: nil,
            podcastPriority: nil,
            audiobookId: audiobookId,
            articleId: nil
        )
    }
    
    static func makeArticleContentItemDTO(
        name: String = "The Future of Technology",
        description: String = "Exploring upcoming tech trends",
        avatarUrl: String = "https://example.com/article.jpg",
        duration: Int = 600,
        language: String? = "en",
        score: Double = 4.2,
        articleId: String = "article-456",
        authorName: String = "Tech Writer",
        releaseDate: String = "2025-01-15"
    ) -> ContentItemDTO {
        makeContentItemDTO(
            name: name,
            description: description,
            avatarUrl: avatarUrl,
            duration: duration,
            language: language,
            score: score,
            podcastId: nil,
            episodeCount: nil,
            priority: nil,
            popularityScore: nil,
            episodeId: nil,
            seasonNumber: nil,
            episodeType: nil,
            podcastName: nil,
            authorName: authorName,
            number: nil,
            separatedAudioUrl: nil,
            audioUrl: nil,
            releaseDate: releaseDate,
            chapters: nil,
            paidIsEarlyAccess: nil,
            paidIsNowEarlyAccess: nil,
            paidIsExclusive: nil,
            paidTranscriptUrl: nil,
            freeTranscriptUrl: nil,
            paidIsExclusivePartially: nil,
            paidExclusiveStartTime: nil,
            paidEarlyAccessDate: nil,
            paidEarlyAccessAudioUrl: nil,
            paidExclusivityType: nil,
            podcastPopularityScore: nil,
            podcastPriority: nil,
            audiobookId: nil,
            articleId: articleId
        )
    }
    
    // Create multiple content items for testing
    static func makeMultipleContentItemsDTO(count: Int) -> [ContentItemDTO] {
        var items: [ContentItemDTO] = []
        
        for index in 1...count {
            let item = makePodcastContentItemDTO(
                name: "Test Content \(index)",
                description: "Description for content \(index)",
                avatarUrl: "https://example.com/avatar\(index).jpg",
                duration: 1200 + (index * 300),
                score: 3.0 + Double(index) * 0.3,
                podcastId: "podcast-\(index)",
                episodeCount: 20 + (index * 10),
                priority: 1,
                popularityScore: 90 + index,
                podcastName: "Test Podcast \(index)",
                authorName: "Test Author \(index)"
            )
            items.append(item)
        }
        
        return items
    }
    
    // Create content item with minimal data
    static func makeMinimalContentItemDTO() -> ContentItemDTO {
        makeContentItemDTO(
            language: nil,
            podcastId: nil,
            episodeCount: nil,
            priority: nil,
            popularityScore: nil,
            episodeId: nil,
            seasonNumber: nil,
            episodeType: nil,
            podcastName: nil,
            authorName: nil,
            number: nil,
            separatedAudioUrl: nil,
            audioUrl: nil,
            releaseDate: nil,
            chapters: nil,
            paidIsEarlyAccess: nil,
            paidIsNowEarlyAccess: nil,
            paidIsExclusive: nil,
            paidTranscriptUrl: nil,
            freeTranscriptUrl: nil,
            paidIsExclusivePartially: nil,
            paidExclusiveStartTime: nil,
            paidEarlyAccessDate: nil,
            paidEarlyAccessAudioUrl: nil,
            paidExclusivityType: nil,
            podcastPopularityScore: nil,
            podcastPriority: nil,
            audiobookId: nil,
            articleId: nil
        )
    }
    
    // Create multiple sections for testing
    static func makeMultipleSectionsDTO() -> [HomeSectionDTO] {
        let podcastSection = makeHomeSectionDTO(
            name: "Featured Podcasts",
            type: "square",
            contentType: "podcast",
            order: 1,
            content: [
                makePodcastContentItemDTO(),
                makeContentItemDTO(
                    name: "Science Weekly",
                    description: "Weekly science discoveries",
                    avatarUrl: "https://example.com/science.jpg",
                    podcastId: "science-podcast-456",
                    episodeCount: 30,
                    priority: 1,
                    popularityScore: 88,
                    podcastName: "Science Weekly",
                    authorName: "Science Expert"
                )
            ]
        )
        
        let episodeSection = makeHomeSectionDTO(
            name: "Latest Episodes",
            type: "2_lines_grid",
            contentType: "episode",
            order: 2,
            content: [
                makeEpisodeContentItemDTO(),
                makeContentItemDTO(
                    name: "Machine Learning Basics",
                    description: "Introduction to ML concepts",
                    avatarUrl: "https://example.com/ml-episode.jpg",
                    podcastId: "ai-learning-series", episodeId: "episode-101",
                    seasonNumber: 1,
                    episodeType: "regular",
                    podcastName: "AI Learning Series",
                    authorName: "ML Specialist",
                    number: 5,
                    audioUrl: "https://example.com/ml-episode.mp3",
                    releaseDate: "2025-01-10",
                    chapters: ["Introduction", "Basic Concepts"],
                    paidIsEarlyAccess: false,
                    paidIsNowEarlyAccess: false,
                    paidIsExclusive: false,
                    paidTranscriptUrl: nil,
                    freeTranscriptUrl: nil,
                    paidIsExclusivePartially: false,
                    paidExclusiveStartTime: 0,
                    paidEarlyAccessDate: nil,
                    paidEarlyAccessAudioUrl: nil,
                    paidExclusivityType: nil,
                    podcastPopularityScore: 92,
                    podcastPriority: 1,
                    audiobookId: nil,
                    articleId: nil
                )
            ]
        )
        
        return [podcastSection, episodeSection]
    }
}
