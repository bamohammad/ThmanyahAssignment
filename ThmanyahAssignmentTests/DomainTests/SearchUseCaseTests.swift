//
//  SearchUseCaseTests.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

@testable import ThmanyahAssignment
import XCTest

@MainActor
final class SearchUseCaseTests: XCTestCase {

    private var mockRepository: MockSearchRepository!

    override func setUp() {
        super.setUp()

        // Reset and register fresh mock
        DIContainer.shared.reset()

        mockRepository = MockSearchRepository()
        DIContainer.shared.register(SearchRepository.self) { [unowned self] in
            mockRepository
        }

        DIContainer.shared.register(SearchUseCase.self) {
            DefaultSearchUseCase(
                repository: DIContainer.shared.resolve(SearchRepository.self)
            )
        }
    }

    override func tearDown() {
        mockRepository = nil
        super.tearDown()
    }

    private func makeSUT() -> SearchUseCase {
        DIContainer.shared.resolve(SearchUseCase.self)
    }

    func test_whenRepositorySucceeds_thenReturnsSearchResult() async throws {
        // Arrange
        let searchResult = TestSearchFactory.makeSearchResult(
            sections: [
                TestSearchFactory.makeSearchSection(
                    name: "Search Results",
                    type: "square",
                    contentType: "podcast",
                    order: "1",
                    content: [
                        TestSearchFactory.makeSearchContentItem(
                            podcastId: "podcast-123",
                            name: "Tech Talk Today",
                            description: "Latest technology insights",
                            avatarUrl: "https://example.com/tech.jpg",
                            episodeCount: 100,
                            duration: "30د",
                            language: "en",
                            priority: "1",
                            popularityScore: "90",
                            score: "4.2"
                        )
                    ]
                )
            ]
        )
        
        mockRepository.stubSearch(query: "tech", result: searchResult)
        let sut = makeSUT()

        // Act
        let result = try await sut.execute(query: "tech")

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
        XCTAssertEqual(firstContent?.name, "Tech Talk Today")
        XCTAssertEqual(firstContent?.description, "Latest technology insights")
        XCTAssertEqual(firstContent?.episodeCount, 100)
        XCTAssertEqual(firstContent?.duration, "30د")
        XCTAssertEqual(firstContent?.language, "en")
        XCTAssertEqual(firstContent?.priority, "1")
        XCTAssertEqual(firstContent?.popularityScore, "90")
        XCTAssertEqual(firstContent?.score, "4.2")
    }

    func test_whenRepositoryReturnsMultipleSections_thenReturnsAllSections() async throws {
        // Arrange
        let searchResult = TestSearchFactory.makeSearchResult(
            sections: TestSearchFactory.makeMultipleSearchSections()
        )
        
        mockRepository.stubSearch(query: "technology", result: searchResult)
        let sut = makeSUT()

        // Act
        let result = try await sut.execute(query: "technology")

        // Assert
        XCTAssertEqual(result.sections.count, 2)
        
        // First section (Podcasts)
        let firstSection = result.sections.first
        XCTAssertEqual(firstSection?.name, "Podcasts")
        XCTAssertEqual(firstSection?.type, "square")
        XCTAssertEqual(firstSection?.contentType, "podcast")
        XCTAssertEqual(firstSection?.order, "1")
        XCTAssertEqual(firstSection?.content.count, 2)
        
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
        XCTAssertEqual(secondContent?.podcastId, "podcast-3")
        XCTAssertEqual(secondContent?.name, "AI Revolution")
        XCTAssertEqual(secondContent?.episodeCount, 50)
    }

    func test_whenRepositoryReturnsEmptyResults_thenReturnsEmptySections() async throws {
        // Arrange
        let emptyResult = TestSearchFactory.makeEmptySearchResult()
        mockRepository.stubSearch(query: "nonexistent", result: emptyResult)
        let sut = makeSUT()

        // Act
        let result = try await sut.execute(query: "nonexistent")

        // Assert
        XCTAssertEqual(result.sections.count, 0)
    }

    func test_whenRepositoryFails_thenPropagatesError() async {
        // Arrange
        mockRepository.stubError(NSError(domain: "Test", code: -1009))
        let sut = makeSUT()

        // Act & Assert
        do {
            _ = try await sut.execute(query: "test")
            XCTFail("Expected error to be thrown")
        } catch {
            XCTAssertEqual((error as NSError).code, -1009)
        }
    }

    func test_whenSearchWithEmptyQuery_thenCallsRepositoryWithEmptyQuery() async throws {
        // Arrange
        let searchResult = TestSearchFactory.makeSearchResult()
        mockRepository.stubSearch(query: "", result: searchResult)
        let sut = makeSUT()

        // Act
        _ = try await sut.execute(query: "")

        // Assert
        XCTAssertEqual(mockRepository.searchCallCount, 1)
        XCTAssertEqual(mockRepository.lastSearchQuery, "")
    }

    func test_whenSearchWithSpecialCharacters_thenCallsRepositoryWithSpecialCharacters() async throws {
        // Arrange
        let searchResult = TestSearchFactory.makeSearchResult()
        let queryWithSpecialChars = "tech & science"
        mockRepository.stubSearch(query: queryWithSpecialChars, result: searchResult)
        let sut = makeSUT()

        // Act
        _ = try await sut.execute(query: queryWithSpecialChars)

        // Assert
        XCTAssertEqual(mockRepository.searchCallCount, 1)
        XCTAssertEqual(mockRepository.lastSearchQuery, queryWithSpecialChars)
    }

    func test_whenSearchWithLongQuery_thenCallsRepositoryWithLongQuery() async throws {
        // Arrange
        let searchResult = TestSearchFactory.makeSearchResult()
        let longQuery = String(repeating: "a", count: 1000)
        mockRepository.stubSearch(query: longQuery, result: searchResult)
        let sut = makeSUT()

        // Act
        _ = try await sut.execute(query: longQuery)

        // Assert
        XCTAssertEqual(mockRepository.searchCallCount, 1)
        XCTAssertEqual(mockRepository.lastSearchQuery, longQuery)
    }

    func test_whenSearchMultipleTimes_thenCallsRepositoryMultipleTimes() async throws {
        // Arrange
        let searchResult1 = TestSearchFactory.makeSearchResult(
            sections: [TestSearchFactory.makeSearchSection(name: "Results 1")]
        )
        let searchResult2 = TestSearchFactory.makeSearchResult(
            sections: [TestSearchFactory.makeSearchSection(name: "Results 2")]
        )
        
        mockRepository.stubSearch(query: "query1", result: searchResult1)
        mockRepository.stubSearch(query: "query2", result: searchResult2)
        let sut = makeSUT()

        // Act
        let result1 = try await sut.execute(query: "query1")
        let result2 = try await sut.execute(query: "query2")

        // Assert
        XCTAssertEqual(mockRepository.searchCallCount, 2)
        XCTAssertEqual(result1.sections.first?.name, "Results 1")
        XCTAssertEqual(result2.sections.first?.name, "Results 2")
    }

    func test_whenRepositoryReturnsLargeDataset_thenHandlesCorrectly() async throws {
        // Arrange
        let largeResult = TestSearchFactory.makeLargeSearchResult()
        mockRepository.stubSearch(query: "large", result: largeResult)
        let sut = makeSUT()

        // Act
        let result = try await sut.execute(query: "large")

        // Assert
        XCTAssertEqual(result.sections.count, 5)
        XCTAssertEqual(result.sections.first?.content.count, 10)
        XCTAssertEqual(result.sections.last?.content.count, 10)
    }
}
