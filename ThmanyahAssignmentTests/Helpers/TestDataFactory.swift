//
//  TestDataFactory.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 18/06/2025.
//

@testable import ThmanyahAssignment
import Foundation

enum TestDataFactory {
    // MARK: - Sample Data for Testing
    
    static let samplePodcastNames = [
        "Tech Talk Today",
        "Science Weekly",
        "AI Insights",
        "Future Forward",
        "Digital Trends"
    ]
    
    static let sampleAuthorNames = [
        "Tech Expert",
        "Science Specialist",
        "AI Researcher",
        "Future Analyst",
        "Digital Consultant"
    ]
    
    static let sampleDescriptions = [
        "Latest technology insights and discussions",
        "Weekly science discoveries and breakthroughs",
        "Understanding artificial intelligence trends",
        "Exploring the future of technology",
        "Digital transformation insights"
    ]
    
    static let sampleAvatarUrls = [
        "https://example.com/tech-podcast.jpg",
        "https://example.com/science.jpg",
        "https://example.com/ai-insights.jpg",
        "https://example.com/future-forward.jpg",
        "https://example.com/digital-trends.jpg"
    ]
    
    // MARK: - Random Data Generators
    
    static func randomPodcastName() -> String {
        samplePodcastNames.randomElement() ?? "Random Podcast"
    }
    
    static func randomAuthorName() -> String {
        sampleAuthorNames.randomElement() ?? "Random Author"
    }
    
    static func randomDescription() -> String {
        sampleDescriptions.randomElement() ?? "Random description"
    }
    
    static func randomAvatarUrl() -> String {
        sampleAvatarUrls.randomElement() ?? "https://example.com/random.jpg"
    }
    
    static func randomScore() -> Double {
        Double.random(in: 3.0...5.0)
    }
    
    static func randomDuration() -> Int {
        Int.random(in: 600...7200) // 10 minutes to 2 hours
    }
    
    static func randomEpisodeCount() -> Int {
        Int.random(in: 10...200)
    }
    
    static func randomPopularityScore() -> Int {
        Int.random(in: 50...100)
    }
    
    // MARK: - Test Scenarios
    
    static func makeTestScenario(scenario: TestScenario) -> HomeSectionsList {
        switch scenario {
        case .empty:
            return TestHomeSectionsListFactory.makeEmpty()
        case .singleSection:
            return TestHomeSectionsListFactory.make(
                sections: [TestHomeSectionFactory.makeHomeSection()]
            )
        case .multipleSections:
            return TestHomeSectionsListFactory.makeWithMultipleSections()
        case .largeDataset:
            return makeLargeDataset()
        case .mixedContentTypes:
            return makeMixedContentTypes()
        }
    }
    
    static func makeTestScenarioDTO(scenario: TestScenario) -> HomeSectionsListDTO {
        switch scenario {
        case .empty:
            return TestHomeSectionsDTOFactory.makeHomeSectionsListDTO(
                sections: [],
                nextPage: nil,
                totalPages: 0
            )
        case .singleSection:
            return TestHomeSectionsDTOFactory.makeHomeSectionsListDTO(
                sections: [TestHomeSectionsDTOFactory.makeHomeSectionDTO()]
            )
        case .multipleSections:
            return TestHomeSectionsDTOFactory.makeHomeSectionsListDTO(
                sections: TestHomeSectionsDTOFactory.makeMultipleSectionsDTO()
            )
        case .largeDataset:
            return makeLargeDatasetDTO()
        case .mixedContentTypes:
            return makeMixedContentTypesDTO()
        }
    }
    
    // MARK: - Private Helper Methods
    
    private static func makeLargeDataset() -> HomeSectionsList {
        let sections = (1...5).map { index in
            TestHomeSectionFactory.makeHomeSection(
                name: "Section \(index)",
                type: SectionType.allCases[index % SectionType.allCases.count],
                contentType: ContentType.allCases[index % ContentType.allCases.count],
                order: index,
                content: TestHomeSectionFactory.makeMultipleContentItems(count: 10)
            )
        }
        
        return TestHomeSectionsListFactory.make(
            sections: sections,
            nextPage: "2",
            totalPages: 3
        )
    }
    
    private static func makeMixedContentTypes() -> HomeSectionsList {
        let podcastSection = TestHomeSectionFactory.makeHomeSection(
            name: "Podcasts",
            type: .square,
            contentType: .podcast,
            order: 1,
            content: [
                TestHomeSectionFactory.makePodcastContent(),
                TestHomeSectionFactory.makeContentItem(
                    name: "Another Podcast",
                    description: "Another great podcast",
                    avatarUrl: "https://example.com/another.jpg",
                    podcastData: TestHomeSectionFactory.makePodcastData(podcastId: "another-123")
                )
            ]
        )
        
        let episodeSection = TestHomeSectionFactory.makeHomeSection(
            name: "Episodes",
            type: .twoLinesGrid,
            contentType: .episode,
            order: 2,
            content: [
                TestHomeSectionFactory.makeEpisodeContent(),
                TestHomeSectionFactory.makeContentItem(
                    name: "Another Episode",
                    description: "Another great episode",
                    avatarUrl: "https://example.com/another-episode.jpg",
                    episodeData: TestHomeSectionFactory.makeEpisodeData(episodeId: "another-episode-123")
                )
            ]
        )
        
        let audiobookSection = TestHomeSectionFactory.makeHomeSection(
            name: "Audiobooks",
            type: .bigSquare,
            contentType: .audioBook,
            order: 3,
            content: [
                TestHomeSectionFactory.makeAudiobookContent(),
                TestHomeSectionFactory.makeContentItem(
                    name: "Another Audiobook",
                    description: "Another great audiobook",
                    avatarUrl: "https://example.com/another-audiobook.jpg",
                    audiobookData: TestHomeSectionFactory.makeAudiobookData(audiobookId: "another-audiobook-123")
                )
            ]
        )
        
        let articleSection = TestHomeSectionFactory.makeHomeSection(
            name: "Articles",
            type: .queue,
            contentType: .audioArticle,
            order: 4,
            content: [
                TestHomeSectionFactory.makeArticleContent(),
                TestHomeSectionFactory.makeContentItem(
                    name: "Another Article",
                    description: "Another great article",
                    avatarUrl: "https://example.com/another-article.jpg",
                    articleData: TestHomeSectionFactory.makeArticleData(articleId: "another-article-123")
                )
            ]
        )
        
        return TestHomeSectionsListFactory.make(sections: [podcastSection, episodeSection, audiobookSection, articleSection])
    }
    
    private static func makeLargeDatasetDTO() -> HomeSectionsListDTO {
        let sections = (1...5).map { index in
            TestHomeSectionsDTOFactory.makeHomeSectionDTO(
                name: "Section \(index)",
                type: ["square", "2_lines_grid", "big_square", "queue"][index % 4],
                contentType: ["podcast", "episode", "audio_book", "audio_article"][index % 4],
                order: index,
                content: TestHomeSectionsDTOFactory.makeMultipleContentItemsDTO(count: 10)
            )
        }
        
        return TestHomeSectionsDTOFactory.makeHomeSectionsListDTO(
            sections: sections,
            nextPage: "2",
            totalPages: 3
        )
    }
    
    private static func makeMixedContentTypesDTO() -> HomeSectionsListDTO {
        let podcastSection = TestHomeSectionsDTOFactory.makeHomeSectionDTO(
            name: "Podcasts",
            type: "square",
            contentType: "podcast",
            order: 1,
            content: [
                TestHomeSectionsDTOFactory.makePodcastContentItemDTO(),
                TestHomeSectionsDTOFactory.makeContentItemDTO(
                    name: "Another Podcast",
                    description: "Another great podcast",
                    avatarUrl: "https://example.com/another.jpg",
                    podcastId: "another-123",
                    episodeCount: 25,
                    priority: 1,
                    popularityScore: 85,
                    podcastName: "Another Podcast",
                    authorName: "Another Author"
                )
            ]
        )
        
        let episodeSection = TestHomeSectionsDTOFactory.makeHomeSectionDTO(
            name: "Episodes",
            type: "2_lines_grid",
            contentType: "episode",
            order: 2,
            content: [
                TestHomeSectionsDTOFactory.makeEpisodeContentItemDTO(),
                TestHomeSectionsDTOFactory.makeContentItemDTO(
                    name: "Another Episode",
                    description: "Another great episode",
                    avatarUrl: "https://example.com/another-episode.jpg",
                    podcastId: "another-podcast-123", episodeId: "another-episode-123",
                    seasonNumber: 2,
                    episodeType: "regular",
                    podcastName: "Another Podcast",
                    authorName: "Another Author",
                    number: 10,
                    audioUrl: "https://example.com/another-episode.mp3",
                    releaseDate: "2025-01-20",
                    chapters: ["Chapter 1", "Chapter 2"],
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
                    podcastPopularityScore: 88,
                    podcastPriority: 1,
                    audiobookId: nil,
                    articleId: nil
                )
            ]
        )
        
        let audiobookSection = TestHomeSectionsDTOFactory.makeHomeSectionDTO(
            name: "Audiobooks",
            type: "big_square",
            contentType: "audio_book",
            order: 3,
            content: [
                TestHomeSectionsDTOFactory.makeAudiobookContentItemDTO(),
                TestHomeSectionsDTOFactory.makeContentItemDTO(
                    name: "Another Audiobook",
                    description: "Another great audiobook",
                    avatarUrl: "https://example.com/another-audiobook.jpg",
                    authorName: "Another Author", releaseDate: "2025-01-20", audiobookId: "another-audiobook-123"
                )
            ]
        )
        
        let articleSection = TestHomeSectionsDTOFactory.makeHomeSectionDTO(
            name: "Articles",
            type: "queue",
            contentType: "audio_article",
            order: 4,
            content: [
                TestHomeSectionsDTOFactory.makeArticleContentItemDTO(),
                TestHomeSectionsDTOFactory.makeContentItemDTO(
                    name: "Another Article",
                    description: "Another great article",
                    avatarUrl: "https://example.com/another-article.jpg",
                    authorName: "Another Author",
                    releaseDate: "2025-01-20",
                    articleId: "another-article-123"
                )
            ]
        )
        
        return TestHomeSectionsDTOFactory.makeHomeSectionsListDTO(sections: [podcastSection, episodeSection, audiobookSection, articleSection])
    }
}

// MARK: - Test Scenarios

enum TestScenario {
    case empty
    case singleSection
    case multipleSections
    case largeDataset
    case mixedContentTypes
}
