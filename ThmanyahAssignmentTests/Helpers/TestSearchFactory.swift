//
//  TestSearchFactory.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

@testable import ThmanyahAssignment
import Foundation

enum TestSearchFactory {
    static func makeSearchResult(
        sections: [SearchSection] = [makeSearchSection()]
    ) -> SearchResult {
        SearchResult(sections: sections)
    }
    
    static func makeSearchSection(
        name: String = "Search Results",
        type: String = "square",
        contentType: String = "podcast",
        order: String = "1",
        content: [SearchContentItem] = [makeSearchContentItem()]
    ) -> SearchSection {
        SearchSection(
            name: name,
            type: type,
            contentType: contentType,
            order: order,
            content: content
        )
    }
    
    static func makeSearchContentItem(
        podcastId: String = "podcast-123",
        name: String = "Test Podcast",
        description: String = "Test description",
        avatarUrl: String = "https://example.com/avatar.jpg",
        episodeCount: Int = 50,
        duration: String = "30د",
        language: String = "en",
        priority: String = "1",
        popularityScore: String = "95",
        score: String = "4.5",
        releaseDate: String = ""
    ) -> SearchContentItem {
        SearchContentItem(
            podcastId: podcastId,
            name: name,
            description: description,
            avatarUrl: avatarUrl,
            episodeCount: episodeCount,
            duration: duration,
            language: language,
            priority: priority,
            popularityScore: popularityScore,
            score: score,
            releaseDate: releaseDate
        )
    }
    
    static func makeMultipleSearchSections() -> [SearchSection] {
        let podcastSection = makeSearchSection(
            name: "Podcasts",
            type: "square",
            contentType: "podcast",
            order: "1",
            content: [
                makeSearchContentItem(
                    podcastId: "podcast-1",
                    name: "Tech Talk Today",
                    description: "Latest technology insights",
                    avatarUrl: "https://example.com/tech.jpg",
                    episodeCount: 100,
                    duration: "30د",
                    language: "en",
                    priority: "1",
                    popularityScore: "90",
                    score: "4.2"
                ),
                makeSearchContentItem(
                    podcastId: "podcast-2",
                    name: "Science Weekly",
                    description: "Weekly science discoveries",
                    avatarUrl: "https://example.com/science.jpg",
                    episodeCount: 75,
                    duration: "40د",
                    language: "en",
                    priority: "2",
                    popularityScore: "85",
                    score: "4.0"
                )
            ]
        )
        
        let episodeSection = makeSearchSection(
            name: "Episodes",
            type: "2_lines_grid",
            contentType: "episode",
            order: "2",
            content: [
                makeSearchContentItem(
                    podcastId: "podcast-3",
                    name: "AI Revolution",
                    description: "Understanding AI trends",
                    avatarUrl: "https://example.com/ai.jpg",
                    episodeCount: 50,
                    duration: "20د",
                    language: "en",
                    priority: "3",
                    popularityScore: "80",
                    score: "3.8"
                )
            ]
        )
        
        return [podcastSection, episodeSection]
    }
    
    static func makeMultipleSearchContentItems(count: Int = 3) -> [SearchContentItem] {
        (1...count).map { index in
            makeSearchContentItem(
                podcastId: "podcast-\(index)",
                name: "Test Podcast \(index)",
                description: "Test description \(index)",
                avatarUrl: "https://example.com/avatar\(index).jpg",
                episodeCount: 50 + index * 10,
                duration: "\(30 + index * 5)د",
                language: "en",
                priority: "\(index)",
                popularityScore: "\(90 + index)",
                score: "\(4.0 + Double(index) * 0.1)"
            )
        }
    }
    
    static func makeEmptySearchResult() -> SearchResult {
        makeSearchResult(sections: [])
    }
    
    static func makeLargeSearchResult() -> SearchResult {
        let sections = (1...5).map { index in
            makeSearchSection(
                name: "Search Section \(index)",
                type: ["square", "2_lines_grid", "big_square", "queue"][index % 4],
                contentType: ["podcast", "episode", "audio_book", "audio_article"][index % 4],
                order: "\(index)",
                content: makeMultipleSearchContentItems(count: 10)
            )
        }
        
        return makeSearchResult(sections: sections)
    }
}
