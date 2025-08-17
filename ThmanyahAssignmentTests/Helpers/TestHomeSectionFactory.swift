//
//  TestHomeSectionFactory.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 18/06/2025.
//

@testable import ThmanyahAssignment
import Foundation

enum TestHomeSectionFactory {
    static func makeHomeSection(
        name: String = "Mock Section",
        type: SectionType = .square,
        contentType: ContentType = .podcast,
        order: Int = 1,
        content: [ContentItem] = [makeContentItem()]
    ) -> HomeSection {
        HomeSection(
            name: name,
            type: type,
            contentType: contentType,
            order: order,
            content: content
        )
    }
    
    static func makeContentItem(
        name: String = "Mock Content",
        description: String = "Mock description",
        avatarUrl: String = "https://example.com/avatar.jpg",
        duration: String = "1800",
        language: String? = "en",
        score: Double = 4.5,
        podcastData: PodcastData? = makePodcastData(),
        episodeData: EpisodeData? = nil,
        audiobookData: AudiobookData? = nil,
        articleData: ArticleData? = nil
    ) -> ContentItem {
        ContentItem(
            name: name,
            description: description,
            avatarUrl: avatarUrl,
            duration: duration,
            language: language,
            score: score,
            podcastData: podcastData,
            episodeData: episodeData,
            audiobookData: audiobookData,
            articleData: articleData,
            releaseDate: "2025-01-15"
        )
    }
    
    static func makePodcastData(
        podcastId: String = "podcast-123",
        episodeCount: Int = 50,
        priority: Int = 1,
        popularityScore: Int = 95
    ) -> PodcastData {
        PodcastData(
            podcastId: podcastId,
            episodeCount: episodeCount,
            priority: priority,
            popularityScore: popularityScore
        )
    }
    
    static func makeEpisodeData(
        episodeId: String = "episode-456",
        seasonNumber: Int? = 1,
        episodeType: String = "regular",
        podcastName: String = "Test Podcast",
        authorName: String = "Test Author",
        number: Int? = 15,
        separatedAudioUrl: String? = nil,
        audioUrl: String? = "https://example.com/audio.mp3",
        releaseDate: String = "2025-01-15",
        podcastId: String = "podcast-123",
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
    ) -> EpisodeData {
        EpisodeData(
            episodeId: episodeId,
            seasonNumber: seasonNumber,
            episodeType: episodeType,
            podcastName: podcastName,
            authorName: authorName,
            number: number,
            separatedAudioUrl: separatedAudioUrl,
            audioUrl: audioUrl,
            releaseDate: releaseDate,
            podcastId: podcastId,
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
            podcastPriority: podcastPriority
        )
    }
    
    static func makeAudiobookData(
        audiobookId: String = "audiobook-789",
        authorName: String = "Test Author",
        releaseDate: String = "2025-01-15"
    ) -> AudiobookData {
        AudiobookData(
            audiobookId: audiobookId,
            authorName: authorName,
            releaseDate: releaseDate
        )
    }
    
    static func makeArticleData(
        articleId: String = "article-101",
        authorName: String = "Test Author",
        releaseDate: String = "2025-01-15"
    ) -> ArticleData {
        ArticleData(
            articleId: articleId,
            authorName: authorName,
            releaseDate: releaseDate
        )
    }
    
    static func makePaginationInfo(
        nextPage: String? = "2",
        totalPages: Int = 5
    ) -> HomePaginationInfo {
        HomePaginationInfo(
            nextPage: nextPage,
            totalPages: totalPages
        )
    }
    
    // Convenience method to maintain backward compatibility
    static func makeLegacy(
        name: String = "Mock",
        score: Double = 4.5,
        avatarUrl: String = ""
    ) -> ContentItem {
        return makeContentItem(
            name: name,
            avatarUrl: avatarUrl.isEmpty ? "https://example.com/default.jpg" : avatarUrl, score: score
        )
    }
    
    // Create multiple content items for testing
    static func makeMultipleContentItems(count: Int) -> [ContentItem] {
        return (1...count).map { index in
            makeContentItem(
                name: "Test Content \(index)",
                description: "Description for content \(index)",
                avatarUrl: "https://example.com/avatar\(index).jpg",
                duration: "\(1200 + (index * 300))",
                score: 3.0 + Double(index) * 0.3,
                podcastData: makePodcastData(
                    podcastId: "podcast-\(index)",
                    episodeCount: 20 + (index * 10)
                )
            )
        }
    }
    
    // Create content item with minimal data
    static func makeMinimalContentItem() -> ContentItem {
        makeContentItem(
            language: nil,
            podcastData: nil,
            episodeData: nil,
            audiobookData: nil,
            articleData: nil
        )
    }
    
    // Create content item with all optional fields populated
    static func makeCompleteContentItem() -> ContentItem {
        makeContentItem(
            podcastData: makePodcastData(
                podcastId: "complete-podcast-123",
                episodeCount: 100,
                priority: 1,
                popularityScore: 98
            ),
            episodeData: nil,
            audiobookData: nil,
            articleData: nil
        )
    }
    
    // Specific content types for testing different scenarios
    static func makePodcastContent() -> ContentItem {
        makeContentItem(
            name: "Tech Talk Today",
            description: "Latest technology insights and discussions",
            avatarUrl: "https://example.com/tech-podcast.jpg",
            duration: "2400",
            language: "en",
            score: 4.8,
            podcastData: makePodcastData(
                podcastId: "tech-podcast-123",
                episodeCount: 75,
                priority: 1,
                popularityScore: 95
            ),
            episodeData: nil,
            audiobookData: nil,
            articleData: nil
        )
    }
    
    static func makeEpisodeContent() -> ContentItem {
        makeContentItem(
            name: "AI Revolution",
            description: "Understanding artificial intelligence",
            avatarUrl: "https://example.com/ai-episode.jpg",
            duration: "1800",
            language: "en",
            score: 4.6,
            podcastData: nil,
            episodeData: makeEpisodeData(
                episodeId: "episode-789",
                seasonNumber: 1,
                episodeType: "regular",
                podcastName: "Tech Talk Today",
                authorName: "AI Specialist",
                number: 15,
                audioUrl: "https://example.com/ai-episode.mp3",
                releaseDate: "2025-01-15"
            ),
            audiobookData: nil,
            articleData: nil
        )
    }
    
    static func makeArticleContent() -> ContentItem {
        makeContentItem(
            name: "The Future of Technology",
            description: "Exploring upcoming tech trends",
            avatarUrl: "https://example.com/article.jpg",
            duration: "600",
            language: "en",
            score: 4.2,
            podcastData: nil,
            episodeData: nil,
            audiobookData: nil,
            articleData: makeArticleData(
                articleId: "article-456",
                authorName: "Tech Writer",
                releaseDate: "2025-01-15"
            )
        )
    }
    
    static func makeAudiobookContent() -> ContentItem {
        makeContentItem(
            name: "The Great Novel",
            description: "A compelling audiobook experience",
            avatarUrl: "https://example.com/audiobook.jpg",
            duration: "7200",
            language: "en",
            score: 4.7,
            podcastData: nil,
            episodeData: nil,
            audiobookData: makeAudiobookData(
                audiobookId: "audiobook-789",
                authorName: "Famous Author",
                releaseDate: "2025-01-15"
            ),
            articleData: nil
        )
    }
}

// MARK: - Test Response Factories

enum TestHomeSectionsListFactory {
    static func make(
        sections: [HomeSection] = [TestHomeSectionFactory.makeHomeSection()],
        nextPage: String? = "2",
        totalPages: Int = 5
    ) -> HomeSectionsList {
        HomeSectionsList(
            sections: sections,
            pagination: TestHomeSectionFactory.makePaginationInfo(
                nextPage: nextPage,
                totalPages: totalPages
            )
        )
    }
    
    static func makeFirstPage(sections: [HomeSection], totalPages: Int = 3) -> HomeSectionsList {
        make(
            sections: sections,
            nextPage: "2",
            totalPages: totalPages
        )
    }
    
    static func makeLastPage(sections: [HomeSection], totalPages: Int = 3) -> HomeSectionsList {
        make(
            sections: sections,
            nextPage: nil,
            totalPages: totalPages
        )
    }
    
    static func makeEmpty() -> HomeSectionsList {
        make(
            sections: [],
            nextPage: nil,
            totalPages: 0
        )
    }
    
    static func makeWithMultipleSections() -> HomeSectionsList {
        let podcastSection = TestHomeSectionFactory.makeHomeSection(
            name: "Featured Podcasts",
            type: .square,
            contentType: .podcast,
            order: 1,
            content: [
                TestHomeSectionFactory.makePodcastContent(),
                TestHomeSectionFactory.makeContentItem(
                    name: "Science Weekly",
                    description: "Weekly science discoveries",
                    avatarUrl: "https://example.com/science.jpg",
                    podcastData: TestHomeSectionFactory.makePodcastData(
                        podcastId: "science-podcast-456"
                    )
                )
            ]
        )
        
        let episodeSection = TestHomeSectionFactory.makeHomeSection(
            name: "Latest Episodes",
            type: .twoLinesGrid,
            contentType: .episode,
            order: 2,
            content: [
                TestHomeSectionFactory.makeEpisodeContent(),
                TestHomeSectionFactory.makeContentItem(
                    name: "Machine Learning Basics",
                    description: "Introduction to ML concepts",
                    avatarUrl: "https://example.com/ml-episode.jpg",
                    episodeData: TestHomeSectionFactory.makeEpisodeData(
                        episodeId: "episode-101",
                        podcastName: "AI Learning Series"
                    )
                )
            ]
        )
        
        return make(sections: [podcastSection, episodeSection])
    }
}

extension TestHomeSectionFactory {
    // Special handling for tests that expect specific score values based on content type
    static func makeWithContentTypeScoreLogic(
        name: String = "Mock",
        type: ContentType = .podcast,
        avatarUrl: String = ""
    ) -> ContentItem {
        // Maintain logic based on content type
        let score: Double
        switch type {
        case .podcast:
            score = 4.5
        case .episode:
            score = 4.3
        case .audioArticle:
            score = 4.0
        case .audioBook:
            score = 4.7
        }
        
        return makeContentItem(
            name: name,
            avatarUrl: avatarUrl.isEmpty ? "https://example.com/default.jpg" : avatarUrl, score: score
        )
    }
}
