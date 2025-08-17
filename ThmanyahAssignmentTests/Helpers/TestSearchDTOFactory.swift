//
//  TestSearchDTOFactory.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

@testable import ThmanyahAssignment
import Foundation

enum TestSearchDTOFactory {
    static func makeSearchResultDTO(
        sections: [SearchSectionDTO] = [makeSearchSectionDTO()]
    ) -> SearchResultDTO {
        SearchResultDTO(sections: sections)
    }
    
    static func makeSearchSectionDTO(
        name: String = "Search Results",
        type: String = "square",
        contentType: String = "podcast",
        order: String = "1",
        content: [SearchContentItemDTO] = [makeSearchContentItemDTO()]
    ) -> SearchSectionDTO {
        SearchSectionDTO(
            name: name,
            type: type,
            contentType: contentType,
            order: order,
            content: content
        )
    }
    
    static func makeSearchContentItemDTO(
        podcastId: String = "podcast-123",
        name: String = "Test Podcast",
        description: String = "Test description",
        avatarUrl: String = "https://example.com/avatar.jpg",
        episodeCount: String = "50",
        duration: String = "1800",
        language: String = "en",
        priority: String = "1",
        popularityScore: String = "95",
        score: String = "4.5"
    ) -> SearchContentItemDTO {
        SearchContentItemDTO(
            podcastId: podcastId,
            name: name,
            description: description,
            avatarUrl: avatarUrl,
            episodeCount: episodeCount,
            duration: duration,
            language: language,
            priority: priority,
            popularityScore: popularityScore,
            score: score
        )
    }
    
    static func makeMultipleSearchSectionsDTO() -> [SearchSectionDTO] {
        let podcastSection = makeSearchSectionDTO(
            name: "Podcasts",
            type: "square",
            contentType: "podcast",
            order: "1",
            content: [
                makeSearchContentItemDTO(
                    podcastId: "podcast-1",
                    name: "Tech Talk Today",
                    description: "Latest technology insights",
                    avatarUrl: "https://example.com/tech.jpg",
                    episodeCount: "100",
                    duration: "1800",
                    language: "en",
                    priority: "1",
                    popularityScore: "90",
                    score: "4.2"
                ),
                makeSearchContentItemDTO(
                    podcastId: "podcast-2",
                    name: "Science Weekly",
                    description: "Weekly science discoveries",
                    avatarUrl: "https://example.com/science.jpg",
                    episodeCount: "75",
                    duration: "2400",
                    language: "en",
                    priority: "2",
                    popularityScore: "85",
                    score: "4.0"
                )
            ]
        )
        
        let episodeSection = makeSearchSectionDTO(
            name: "Episodes",
            type: "2_lines_grid",
            contentType: "episode",
            order: "2",
            content: [
                makeSearchContentItemDTO(
                    podcastId: "podcast-3",
                    name: "AI Revolution",
                    description: "Understanding AI trends",
                    avatarUrl: "https://example.com/ai.jpg",
                    episodeCount: "50",
                    duration: "1200",
                    language: "en",
                    priority: "3",
                    popularityScore: "80",
                    score: "3.8"
                )
            ]
        )
        
        return [podcastSection, episodeSection]
    }
    
    static func makeMultipleSearchContentItemsDTO(count: Int = 3) -> [SearchContentItemDTO] {
        (1...count).map { index in
            makeSearchContentItemDTO(
                podcastId: "podcast-\(index)",
                name: "Test Podcast \(index)",
                description: "Test description \(index)",
                avatarUrl: "https://example.com/avatar\(index).jpg",
                episodeCount: "\(50 + index * 10)",
                duration: "\(1800 + index * 300)",
                language: "en",
                priority: "\(index)",
                popularityScore: "\(90 + index)",
                score: "\(4.0 + Double(index) * 0.1)"
            )
        }
    }
    
    static func makeEmptySearchResultDTO() -> SearchResultDTO {
        makeSearchResultDTO(sections: [])
    }
    
    static func makeLargeSearchResultDTO() -> SearchResultDTO {
        let sections = (1...5).map { index in
            makeSearchSectionDTO(
                name: "Search Section \(index)",
                type: ["square", "2_lines_grid", "big_square", "queue"][index % 4],
                contentType: ["podcast", "episode", "audio_book", "audio_article"][index % 4],
                order: "\(index)",
                content: makeMultipleSearchContentItemsDTO(count: 10)
            )
        }
        
        return makeSearchResultDTO(sections: sections)
    }
}
