//
//  SearchAPITests.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

@testable import ThmanyahAssignment
import XCTest

@MainActor
final class SearchAPITests: XCTestCase {
    // MARK: – Stored mocks

    private var mockClient: MockAPIClient!

    // MARK: – Test bootstrap

    override func setUp() {
        super.setUp()

        DIContainer.shared.reset()

        // Use the unified MockAPIClient with default success behavior
        mockClient = MockAPIClient.searchSuccessMock()
        DIContainer.shared.register(APIClient.self) { [unowned self] in mockClient }

        DIContainer.shared.register(SearchAPI.self) {
            DefaultSearchAPI(client: DIContainer.shared.resolve())
        }
    }

    override func tearDown() {
        mockClient = nil
        super.tearDown()
    }

    /// Convenience
    private func makeSUT() -> SearchAPI {
        DIContainer.shared.resolve(SearchAPI.self)
    }

    // MARK: – Tests

    func test_whenSearchSucceeds_thenParsesDTOsCorrectly() async throws {
        // Arrange
        mockClient.testResult = .success(MockData.searchAPIResponseData)
        let sut = makeSUT()

        // Act
        let result = try await sut.search(query: "tech")

        // Assert
        XCTAssertEqual(result.sections.count, 2)
        
        // First section (Search Results)
        let firstSection = result.sections.first
        XCTAssertEqual(firstSection?.name, "Search Results")
        XCTAssertEqual(firstSection?.type, "square")
        XCTAssertEqual(firstSection?.contentType, "podcast")
        XCTAssertEqual(firstSection?.order, "1")
        XCTAssertEqual(firstSection?.content.count, 3)
        
        let firstContent = firstSection?.content.first
        XCTAssertEqual(firstContent?.podcastId, "1612459752")
        XCTAssertEqual(firstContent?.name, "Tech Talk Today")
        XCTAssertEqual(firstContent?.description, "Latest technology insights and discussions")
        XCTAssertEqual(firstContent?.avatarUrl, "https://example.com/tech-podcast.jpg")
        XCTAssertEqual(firstContent?.episodeCount, "150")
        XCTAssertEqual(firstContent?.duration, "3600")
        XCTAssertEqual(firstContent?.language, "en")
        XCTAssertEqual(firstContent?.priority, "1")
        XCTAssertEqual(firstContent?.popularityScore, "95")
        XCTAssertEqual(firstContent?.score, "4.5")
        
        // Second section (Related Episodes)
        let secondSection = result.sections.last
        XCTAssertEqual(secondSection?.name, "Related Episodes")
        XCTAssertEqual(secondSection?.type, "2_lines_grid")
        XCTAssertEqual(secondSection?.contentType, "episode")
        XCTAssertEqual(secondSection?.order, "2")
        XCTAssertEqual(secondSection?.content.count, 2)
        
        let firstEpisode = secondSection?.content.first
        XCTAssertEqual(firstEpisode?.podcastId, "1612459755")
        XCTAssertEqual(firstEpisode?.name, "AI Revolution")
        XCTAssertEqual(firstEpisode?.description, "Understanding AI trends and their impact")
        XCTAssertEqual(firstEpisode?.avatarUrl, "https://example.com/ai-episode.jpg")
        XCTAssertEqual(firstEpisode?.episodeCount, "50")
        XCTAssertEqual(firstEpisode?.duration, "1200")
        XCTAssertEqual(firstEpisode?.language, "en")
        XCTAssertEqual(firstEpisode?.priority, "4")
        XCTAssertEqual(firstEpisode?.popularityScore, "80")
        XCTAssertEqual(firstEpisode?.score, "3.8")
    }

    func test_whenSearchWithMultipleResults_thenParsesAllSections() async throws {
        // Arrange
        mockClient.testResult = .success(MockData.searchAPIResponseData)
        let sut = makeSUT()

        // Act
        let result = try await sut.search(query: "technology")

        // Assert
        XCTAssertEqual(result.sections.count, 2)
        
        // First section (Search Results)
        let podcastSection = result.sections.first
        XCTAssertEqual(podcastSection?.name, "Search Results")
        XCTAssertEqual(podcastSection?.type, "square")
        XCTAssertEqual(podcastSection?.contentType, "podcast")
        XCTAssertEqual(podcastSection?.order, "1")
        XCTAssertEqual(podcastSection?.content.count, 3)
        
        // Second section (Related Episodes)
        let episodeSection = result.sections.last
        XCTAssertEqual(episodeSection?.name, "Related Episodes")
        XCTAssertEqual(episodeSection?.type, "2_lines_grid")
        XCTAssertEqual(episodeSection?.contentType, "episode")
        XCTAssertEqual(episodeSection?.order, "2")
        XCTAssertEqual(episodeSection?.content.count, 2)
    }

    func test_whenSearchFails_thenThrowsError() async {
        // Arrange
        mockClient.testResult = .failure(NSError(domain: "Test", code: -1009))
        let sut = makeSUT()

        // Act & Assert
        do {
            _ = try await sut.search(query: "test")
            XCTFail("Expected error to be thrown")
        } catch {
            XCTAssertEqual((error as NSError).code, -1009)
        }
    }

    func test_apiRequestParameters_areSetCorrectly() async throws {
        let spy = SpyAPIClient()
        DIContainer.shared.register(APIClient.self) { spy }
        let sut = DefaultSearchAPI(client: DIContainer.shared.resolve())

        // Act
        _ = try? await sut.search(query: "test query")

        // Assert
        XCTAssertEqual(spy.capturedRequest?.path, "search")
        XCTAssertEqual(spy.capturedRequest?.method, .GET)
        XCTAssertEqual(spy.capturedRequest?.headers["Content-Type"], "application/json")
        XCTAssertEqual(spy.capturedRequest?.baseURL?.absoluteString, "https://mock.apidog.com/m1/735111-711675-default")

        let qi = spy.capturedRequest?.queryItems ?? []
        XCTAssertTrue(qi.contains(URLQueryItem(name: "q", value: "test query")))
    }

    func test_whenSearchWithEmptyQuery_thenMakesCorrectRequest() async throws {
        let spy = SpyAPIClient()
        DIContainer.shared.register(APIClient.self) { spy }
        let sut = DefaultSearchAPI(client: DIContainer.shared.resolve())

        // Act
        _ = try? await sut.search(query: "")

        // Assert
        XCTAssertEqual(spy.capturedRequest?.path, "search")
        XCTAssertEqual(spy.capturedRequest?.method, .GET)
        XCTAssertEqual(spy.capturedRequest?.queryItems.first?.name, "q")
        XCTAssertEqual(spy.capturedRequest?.queryItems.first?.value, "")
    }

    func test_whenSearchWithSpecialCharacters_thenEncodesQueryCorrectly() async throws {
        let spy = SpyAPIClient()
        DIContainer.shared.register(APIClient.self) { spy }
        let sut = DefaultSearchAPI(client: DIContainer.shared.resolve())
        let queryWithSpecialChars = "tech & science"

        // Act
        _ = try? await sut.search(query: queryWithSpecialChars)

        // Assert
        XCTAssertEqual(spy.capturedRequest?.queryItems.first?.value, queryWithSpecialChars)
    }

    func test_whenSearchWithLongQuery_thenHandlesCorrectly() async throws {
        let spy = SpyAPIClient()
        DIContainer.shared.register(APIClient.self) { spy }
        let sut = DefaultSearchAPI(client: DIContainer.shared.resolve())
        let longQuery = String(repeating: "a", count: 1000)

        // Act
        _ = try? await sut.search(query: longQuery)

        // Assert
        XCTAssertEqual(spy.capturedRequest?.queryItems.first?.value, longQuery)
    }
}
