//
//  HomeAPITests.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 18/06/2025.
//

@testable import ThmanyahAssignment
import XCTest

@MainActor
final class HomeAPITests: XCTestCase {
    // MARK: – Stored mocks

    private var mockClient: MockAPIClient!

    // MARK: – Test bootstrap

    override func setUp() {
        super.setUp()

        DIContainer.shared.reset()

        // Use the unified MockAPIClient with default success behavior
        mockClient = MockAPIClient.successMock()
        DIContainer.shared.register(APIClient.self) { [unowned self] in mockClient }

        DIContainer.shared.register(HomeAPI.self) {
            DefaultHomeAPI(client: DIContainer.shared.resolve())
        }
    }

    override func tearDown() {
        mockClient = nil
        super.tearDown()
    }

    /// Convenience
    private func makeSUT() -> HomeAPI {
        DIContainer.shared.resolve(HomeAPI.self)
    }

    // MARK: – Tests

    func test_whenFetchSucceeds_thenParsesDTOsCorrectly() async throws {
        // Arrange
        mockClient.testResult = .success(MockData.realAPIResponseData)
        let sut = makeSUT()

        // Act
        let result = try await sut.fetchHomeSections(page: 1)

        // Assert
        XCTAssertEqual(result.sections.count, 4)
        let firstSection = result.sections.first
        XCTAssertEqual(firstSection?.name, "Top Podcasts")
        XCTAssertEqual(firstSection?.type, "square")
        XCTAssertEqual(firstSection?.contentType, "podcast")
        XCTAssertEqual(firstSection?.order, 1)
        XCTAssertEqual(firstSection?.content.count, 3)
        
        let firstContent = firstSection?.content.first
        XCTAssertEqual(firstContent?.name, "State of the World from NPR")
        XCTAssertEqual(firstContent?.podcastId, "1612459752")
        XCTAssertEqual(firstContent?.episodeCount, 805)
        XCTAssertEqual(firstContent?.duration, 314674)
        XCTAssertEqual(firstContent?.language, "en")
        XCTAssertEqual(firstContent?.score, 215.5864)
        XCTAssertEqual(firstContent?.priority, 4)
        XCTAssertEqual(firstContent?.popularityScore, 9)
        
        // Test episode section
        let episodeSection = result.sections.first { $0.contentType == "episode" }
        XCTAssertNotNil(episodeSection)
        XCTAssertEqual(episodeSection?.name, "Trending Episodes")
        XCTAssertEqual(episodeSection?.type, "2_lines_grid")
        
        let firstEpisode = episodeSection?.content.first
        XCTAssertEqual(firstEpisode?.name, "NPR Politics Live From Cleveland")
        XCTAssertEqual(firstEpisode?.episodeId, "580ad31b-2bba-5981-877c-213cbbea6a7d")
        XCTAssertEqual(firstEpisode?.podcastName, "The NPR Politics Podcast")
        XCTAssertEqual(firstEpisode?.episodeType, "full")
        
        // Test audiobook section
        let audiobookSection = result.sections.first { $0.contentType == "audio_book" }
        XCTAssertNotNil(audiobookSection)
        XCTAssertEqual(audiobookSection?.name, "Bestselling Audiobooks")
        XCTAssertEqual(audiobookSection?.type, "big_square")
        
        let firstAudiobook = audiobookSection?.content.first
        XCTAssertEqual(firstAudiobook?.name, "The Art of War")
        XCTAssertEqual(firstAudiobook?.audiobookId, "audiobook_001")
        XCTAssertEqual(firstAudiobook?.authorName, "Sun Tzu")
        
        // Test article section
        let articleSection = result.sections.first { $0.contentType == "audio_article" }
        XCTAssertNotNil(articleSection)
        XCTAssertEqual(articleSection?.name, "Must-Read Audio Articles")
        XCTAssertEqual(articleSection?.type, "square")
        
        let firstArticle = articleSection?.content.first
        XCTAssertEqual(firstArticle?.name, "The Future of AI")
        XCTAssertEqual(firstArticle?.articleId, "article_001")
        XCTAssertEqual(firstArticle?.authorName, "Tech World")
        
        XCTAssertEqual(result.pagination.nextPage, "/home_sections?page=2")
        XCTAssertEqual(result.pagination.totalPages, 10)
    }

    func test_whenResponseIsMalformedJSON_thenThrowsDecodingError() async {
        // Arrange
        mockClient.testResult = .success(Data("invalid json".utf8))
        let sut = makeSUT()

        // Act - Assert
        await XCTAssertThrowsErrorAsync(
            try await sut.fetchHomeSections(page: 1)
        ) { XCTAssertTrue($0 is DecodingError) }
    }

    func test_whenClientFails_thenThrowsError() async {
        // Arrange
        mockClient.testResult = .failure(NSError(domain: "Net", code: -1009))
        let sut = makeSUT()

        // Act - Assert
        await XCTAssertThrowsErrorAsync(
            try await sut.fetchHomeSections(page: 1)
        ) { err in
            let ns = err as NSError
            XCTAssertEqual(ns.domain, "Net")
            XCTAssertEqual(ns.code, -1009)
        }
    }

    func test_whenResponseHasIncompleteData_thenParsesAvailableFields() async throws {
        // Arrange
        mockClient.testResult = .success(minimalJSON)
        let sut = makeSUT()

        // Act
        let result = try await sut.fetchHomeSections(page: 1)

        // Assert
        XCTAssertEqual(result.sections.count, 1)
        let section = result.sections.first
        XCTAssertEqual(section?.name, "Minimal Section")
        XCTAssertEqual(section?.type, "square")
        XCTAssertEqual(section?.contentType, "podcast")
        XCTAssertEqual(section?.order, 1)
        XCTAssertEqual(section?.content.count, 1)
        
        let content = section?.content.first
        XCTAssertEqual(content?.name, "Minimal Podcast")
        XCTAssertEqual(content?.description, "A minimal podcast")
        XCTAssertEqual(content?.avatarUrl, "https://example.com/minimal.jpg")
        XCTAssertEqual(content?.duration, 300)
        XCTAssertNil(content?.language)
        XCTAssertEqual(content?.score, 3.0)
        XCTAssertEqual(content?.podcastId, "podcast-123")
        
        XCTAssertNil(result.pagination.nextPage)
        XCTAssertNil(result.pagination.totalPages)
    }

    func test_apiRequestParameters_areSetCorrectly() async throws {
        let spy = SpyAPIClient()
        DIContainer.shared.register(APIClient.self) { spy }
        let sut = DefaultHomeAPI(client: DIContainer.shared.resolve())

        // Act
        _ = try? await sut.fetchHomeSections(page: 3)

        // Assert
        XCTAssertEqual(spy.capturedRequest?.path, "home_sections")
        XCTAssertEqual(spy.capturedRequest?.method, .GET)
        XCTAssertEqual(spy.capturedRequest?.headers["Content-Type"], "application/json")
        XCTAssertEqual(spy.capturedRequest?.baseURL?.absoluteString, "https://api-v2-b2sit6oh3a-uc.a.run.app")

        let qi = spy.capturedRequest?.queryItems ?? []
        XCTAssertTrue(qi.contains(URLQueryItem(name: "page", value: "3")))
    }

    // MARK: – JSON fixtures

    private var minimalJSON: Data {
        """
        {
            "sections": [
                {
                    "name": "Minimal Section",
                    "type": "square",
                    "content_type": "podcast",
                    "order": 1,
                    "content": [
                        {
                            "name": "Minimal Podcast",
                            "description": "A minimal podcast",
                            "avatar_url": "https://example.com/minimal.jpg",
                            "duration": 300,
                            "language": null,
                            "score": 3.0,
                            "podcast_id": "podcast-123"
                        }
                    ]
                }
            ],
            "pagination": {
                "next_page": null,
                "total_pages": null
            }
        }
        """.data(using: .utf8)!
    }
}
