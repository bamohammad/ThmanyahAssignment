//
//  SearchRepositoryTests.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

@testable import ThmanyahAssignment
import XCTest

@MainActor
final class SearchRepositoryTests: XCTestCase {

    private var mockAPI: MockSearchAPI!

    override func setUp() {
        super.setUp()

        DIContainer.shared.reset()

        mockAPI = MockSearchAPI()
        DIContainer.shared.register(SearchAPI.self) { [unowned self] in
            mockAPI
        }

        DIContainer.shared.register(SearchRepository.self) {
            DefaultSearchRepository(api: DIContainer.shared.resolve(SearchAPI.self))
        }
    }

    override func tearDown() {
        mockAPI = nil
        super.tearDown()
    }

    private func makeSUT() -> SearchRepository {
        DIContainer.shared.resolve(SearchRepository.self)
    }

    func test_whenAPISucceeds_thenReturnsMappedSearchResult() async throws {
        // Arrange
        let contentItem = TestSearchDTOFactory.makeSearchContentItemDTO(
            podcastId: "podcast-123",
            name: "Test Podcast",
            description: "Test description",
            avatarUrl: "https://example.com/avatar.jpg",
            episodeCount: "50",
            duration: "1800",
            language: "en",
            priority: "1",
            popularityScore: "95",
            score: "4.5"
        )
        
        let section = TestSearchDTOFactory.makeSearchSectionDTO(
            name: "Search Results",
            type: "square",
            contentType: "podcast",
            order: "1",
            content: [contentItem]
        )

        mockAPI.result = .success(TestSearchDTOFactory.makeSearchResultDTO(sections: [section]))

        let sut = makeSUT()

        // Act
        let result = try await sut.search(query: "test")

        // Assert
        XCTAssertEqual(result.sections.count, 1)
        let firstSection = result.sections.first
        XCTAssertEqual(firstSection?.name, "Search Results")
        XCTAssertEqual(firstSection?.type, "square")
        XCTAssertEqual(firstSection?.contentType, "podcast")
        XCTAssertEqual(firstSection?.order, "1")
        XCTAssertEqual(firstSection?.content.count, 1)
        
        let firstContent = firstSection?.content.first
        XCTAssertEqual(firstContent?.podcastId, "podcast-123")
        XCTAssertEqual(firstContent?.name, "Test Podcast")
        XCTAssertEqual(firstContent?.description, "Test description")
        XCTAssertEqual(firstContent?.avatarUrl, "https://example.com/avatar.jpg")
        XCTAssertEqual(firstContent?.episodeCount, 50)
        XCTAssertEqual(firstContent?.duration, "30د")
        XCTAssertEqual(firstContent?.language, "en")
        XCTAssertEqual(firstContent?.priority, "1")
        XCTAssertEqual(firstContent?.popularityScore, "95")
        XCTAssertEqual(firstContent?.score, "4.5")
    }

    func test_whenAPIReturnsMultipleSections_thenMapsAllSections() async throws {
        // Arrange
        let podcastContent = TestSearchDTOFactory.makeSearchContentItemDTO(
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
        )
        
        let episodeContent = TestSearchDTOFactory.makeSearchContentItemDTO(
            podcastId: "podcast-2",
            name: "AI Revolution",
            description: "Understanding AI trends",
            avatarUrl: "https://example.com/ai.jpg",
            episodeCount: "50",
            duration: "1200",
            language: "en",
            priority: "2",
            popularityScore: "85",
            score: "4.0"
        )
        
        let podcastSection = TestSearchDTOFactory.makeSearchSectionDTO(
            name: "Podcasts",
            type: "square",
            contentType: "podcast",
            order: "1",
            content: [podcastContent]
        )
        
        let episodeSection = TestSearchDTOFactory.makeSearchSectionDTO(
            name: "Episodes",
            type: "2_lines_grid",
            contentType: "episode",
            order: "2",
            content: [episodeContent]
        )

        mockAPI.result = .success(TestSearchDTOFactory.makeSearchResultDTO(sections: [podcastSection, episodeSection]))

        let sut = makeSUT()

        // Act
        let result = try await sut.search(query: "technology")

        // Assert
        XCTAssertEqual(result.sections.count, 2)
        
        // First section (Podcasts)
        let firstSection = result.sections.first
        XCTAssertEqual(firstSection?.name, "Podcasts")
        XCTAssertEqual(firstSection?.type, "square")
        XCTAssertEqual(firstSection?.contentType, "podcast")
        XCTAssertEqual(firstSection?.order, "1")
        XCTAssertEqual(firstSection?.content.count, 1)
        
        let firstContent = firstSection?.content.first
        XCTAssertEqual(firstContent?.podcastId, "podcast-1")
        XCTAssertEqual(firstContent?.name, "Tech Talk Today")
        XCTAssertEqual(firstContent?.episodeCount, 100)
        
        // Second section (Episodes)
        let secondSection = result.sections.last
        XCTAssertEqual(secondSection?.name, "Episodes")
        XCTAssertEqual(secondSection?.type, "2_lines_grid")
        XCTAssertEqual(secondSection?.contentType, "episode")
        XCTAssertEqual(secondSection?.order, "2")
        XCTAssertEqual(secondSection?.content.count, 1)
        
        let secondContent = secondSection?.content.first
        XCTAssertEqual(secondContent?.podcastId, "podcast-2")
        XCTAssertEqual(secondContent?.name, "AI Revolution")
        XCTAssertEqual(secondContent?.episodeCount, 50)
    }

    func test_whenAPIReturnsEmptyResults_thenReturnsEmptySections() async throws {
        // Arrange
        mockAPI.result = .success(TestSearchDTOFactory.makeSearchResultDTO(sections: []))

        let sut = makeSUT()

        // Act
        let result = try await sut.search(query: "nonexistent")

        // Assert
        XCTAssertEqual(result.sections.count, 0)
    }

    func test_whenAPIFails_thenPropagatesError() async {
        // Arrange
        mockAPI.result = .failure(NSError(domain: "Test", code: -1009))

        let sut = makeSUT()

        // Act & Assert
        do {
            _ = try await sut.search(query: "test")
            XCTFail("Expected error to be thrown")
        } catch {
            XCTAssertEqual((error as NSError).code, -1009)
        }
    }

    func test_whenAPIReturnsInvalidData_thenHandlesGracefully() async throws {
        // Arrange
        let contentItem = TestSearchDTOFactory.makeSearchContentItemDTO(
            podcastId: "podcast-123",
            name: "Test Podcast",
            description: "Test description",
            avatarUrl: "https://example.com/avatar.jpg",
            episodeCount: "invalid", // Invalid number
            duration: "invalid", // Invalid number
            language: "en",
            priority: "1",
            popularityScore: "95",
            score: "4.5"
        )
        
        let section = TestSearchDTOFactory.makeSearchSectionDTO(
            name: "Search Results",
            type: "square",
            contentType: "podcast",
            order: "1",
            content: [contentItem]
        )

        mockAPI.result = .success(TestSearchDTOFactory.makeSearchResultDTO(sections: [section]))

        let sut = makeSUT()

        // Act
        let result = try await sut.search(query: "test")

        // Assert
        XCTAssertEqual(result.sections.count, 1)
        let firstContent = result.sections.first?.content.first
        XCTAssertEqual(firstContent?.episodeCount, 0) // Should default to 0 for invalid string
        XCTAssertEqual(firstContent?.duration, "أقل من دقيقة") // Should default to 0 for invalid string
    }


    func test_whenSearchWithSpecialCharacters_thenHandlesCorrectly() async throws {
        // Arrange
        let contentItem = TestSearchDTOFactory.makeSearchContentItemDTO(
            podcastId: "podcast-123",
            name: "Tech & Science",
            description: "Technology and science discussions",
            avatarUrl: "https://example.com/tech-science.jpg",
            episodeCount: "75",
            duration: "2400",
            language: "en",
            priority: "1",
            popularityScore: "88",
            score: "4.3"
        )
        
        let section = TestSearchDTOFactory.makeSearchSectionDTO(
            name: "Search Results",
            type: "square",
            contentType: "podcast",
            order: "1",
            content: [contentItem]
        )

        mockAPI.result = .success(TestSearchDTOFactory.makeSearchResultDTO(sections: [section]))

        let sut = makeSUT()

        // Act
        let result = try await sut.search(query: "tech & science")

        // Assert
        XCTAssertEqual(result.sections.count, 1)
        let firstContent = result.sections.first?.content.first
        XCTAssertEqual(firstContent?.name, "Tech & Science")
        XCTAssertEqual(firstContent?.description, "Technology and science discussions")
    }
}
