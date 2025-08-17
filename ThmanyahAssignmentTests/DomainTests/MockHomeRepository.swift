//
//  MockHomeRepository.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 18/06/2025.
//
@testable import ThmanyahAssignment
import Foundation

final class MockHomeRepository: HomeRepository {
    
    // MARK: - Config
    var valuesToEmit: [HomeSection] = []
    var errorPages: Set<Int> = []
    var errorToThrow: Error?
    var artificialDelay: UInt64 = 0
    var customPaginationInfo: HomePaginationInfo?

    // MARK: - Spy
    private(set) var recordedRequests: [Int] = []

    func fetchHomeSections(page: Int) async throws -> HomeSectionsList {
        recordedRequests.append(page)
        if artificialDelay > 0 {
            try await Task.sleep(nanoseconds: artificialDelay)
        }

        if let error = errorToThrow {
            throw error
        }
        
        if errorPages.contains(page) {
            throw NSError(
                domain: "MockError",
                code: page,
                userInfo: [NSLocalizedDescriptionKey: "Failed to load page \(page)"]
            )
        }

        let start = (page - 1) * 10 // Default page size
        let end = min(start + 10, valuesToEmit.count)
        let items = (start < end) ? Array(valuesToEmit[start..<end]) : []

        let totalPages = valuesToEmit.isEmpty ? 0 : Int(ceil(Double(valuesToEmit.count) / 10.0))
        
        let paginationInfo = customPaginationInfo ?? HomePaginationInfo(
            nextPage: page < totalPages ? "\(page + 1)" : nil,
            totalPages: totalPages
        )
        
        return HomeSectionsList(
            sections: items,
            pagination: paginationInfo
        )
    }

    func reset() {
        valuesToEmit = []
        errorPages = []
        errorToThrow = nil
        recordedRequests = []
        artificialDelay = 0
        customPaginationInfo = nil
    }
    
    // MARK: - Test Helpers
    
    func setCustomPagination(
        nextPage: String?,
        totalPages: Int
    ) {
        customPaginationInfo = HomePaginationInfo(
            nextPage: nextPage,
            totalPages: totalPages
        )
    }
    
    func simulateEmptyResponse() {
        valuesToEmit = []
        customPaginationInfo = HomePaginationInfo(
            nextPage: nil,
            totalPages: 0
        )
    }
    
    func simulatePagedResponse(totalSections: Int, pageSize: Int = 10) {
        valuesToEmit = (1...totalSections).map { index in
            let contentType: ContentType
            let contentItem: ContentItem
            
            switch index % 3 {
            case 0:
                contentType = .podcast
                contentItem = TestHomeSectionFactory.makeContentItem(
                    name: "Content \(index)",
                    description: "Description for content \(index)",
                    avatarUrl: "https://example.com/avatar\(index).jpg",
                    duration: "\(1200 + (index * 300))",
                    language: "en",
                    score: 3.0 + Double(index % 20) * 0.1,
                    podcastData: TestHomeSectionFactory.makePodcastData(
                        podcastId: "podcast-\(index)",
                        episodeCount: 20 + index,
                        priority: index % 5 + 1,
                        popularityScore: 80 + index
                    )
                )
            case 1:
                contentType = .episode
                contentItem = TestHomeSectionFactory.makeContentItem(
                    name: "Content \(index)",
                    description: "Description for content \(index)",
                    avatarUrl: "https://example.com/avatar\(index).jpg",
                    duration: "\(1200 + (index * 300))",
                    language: "en",
                    score: 3.0 + Double(index % 20) * 0.1,
                    episodeData: TestHomeSectionFactory.makeEpisodeData(
                        episodeId: "episode-\(index)",
                        seasonNumber: index % 5 + 1,
                        episodeType: "regular",
                        podcastName: "Podcast \(index)",
                        authorName: "Author \(index)",
                        number: index,
                        audioUrl: "https://example.com/audio\(index).mp3",
                        releaseDate: "2025-01-\(index % 28 + 1)"
                    )
                )
            default:
                contentType = .audioArticle
                contentItem = TestHomeSectionFactory.makeContentItem(
                    name: "Content \(index)",
                    description: "Description for content \(index)",
                    avatarUrl: "https://example.com/avatar\(index).jpg",
                    duration: "\(1200 + (index * 300))",
                    language: "en",
                    score: 3.0 + Double(index % 20) * 0.1,
                    articleData: TestHomeSectionFactory.makeArticleData(
                        articleId: "article-\(index)",
                        authorName: "Author \(index)",
                        releaseDate: "2025-01-\(index % 28 + 1)"
                    )
                )
            }
            
            return TestHomeSectionFactory.makeHomeSection(
                name: "Section \(index)",
                type: index % 2 == 0 ? .twoLinesGrid : .square,
                contentType: contentType,
                order: index,
                content: [contentItem]
            )
        }
    }
}
