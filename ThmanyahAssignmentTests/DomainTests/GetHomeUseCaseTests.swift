//
//  GetHomeUseCaseTests.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 18/06/2025.
//

@testable import ThmanyahAssignment
import XCTest

@MainActor
final class GetHomeUseCaseTests: XCTestCase {

    private var mockRepository: MockHomeRepository!

    override func setUp() {
        super.setUp()

        // Reset and register fresh mock
        DIContainer.shared.reset()

        mockRepository = MockHomeRepository()
        DIContainer.shared.register(HomeRepository.self) { [unowned self] in
            mockRepository
        }

        DIContainer.shared.register(GetHomeSectionsUseCase.self) {
            DefaultGetHomeSectionsUseCase(
                repository: DIContainer.shared.resolve(HomeRepository.self)
            )
        }
    }

    override func tearDown() {
        mockRepository = nil
        super.tearDown()
    }

    private func makeSUT() -> GetHomeSectionsUseCase {
        DIContainer.shared.resolve(GetHomeSectionsUseCase.self)
    }

    func test_whenRepositorySucceeds_thenReturnsRequestedPage() async throws {
        // Arrange
        let sections = (1...25).map { index in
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
                name: index == 21 ? "Special Section" : "Section \(index)",
                type: index % 2 == 0 ? .twoLinesGrid : .square,
                contentType: contentType,
                order: index,
                content: [contentItem]
            )
        }
        
        mockRepository.valuesToEmit = sections
        let sut = makeSUT()
        let page = 3

        // Act
        let result = try await sut.execute(page: page)

        // Assert
        XCTAssertEqual(result.pagination.totalPages, 3)
        XCTAssertEqual(result.sections.first?.name, "Special Section")
        XCTAssertEqual(mockRepository.recordedRequests.first, page)
        XCTAssertEqual(result.sections.count, 5) // Page 3 should have 5 items (items 21-25)
    }

    func test_whenRepositoryFails_thenThrowsError() async {
        // Arrange
        mockRepository.errorPages = [1]
        let sut = makeSUT()

        // Act & Assert
        await XCTAssertThrowsErrorAsync(try await sut.execute(page: 1)) { error in
            let nsError = error as NSError
            XCTAssertEqual(nsError.domain, "MockError")
            XCTAssertEqual(nsError.code, 1)
        }
    }

    func test_whenFirstPage_thenReturnsCorrectPagination() async throws {
        // Arrange
        let sections = (1...10).map { index in
            TestHomeSectionFactory.makeHomeSection(
                name: "Section \(index)",
                type: .square,
                contentType: .podcast,
                order: index,
                content: [
                    TestHomeSectionFactory.makeContentItem(
                        name: "Content \(index)",
                        description: "Description for content \(index)",
                        avatarUrl: "https://example.com/avatar\(index).jpg",
                        duration: "1200",
                        language: "en",
                        score: 4.0,
                        podcastData: TestHomeSectionFactory.makePodcastData(
                            podcastId: "podcast-\(index)",
                            episodeCount: 20,
                            priority: 1,
                            popularityScore: 85
                        )
                    )
                ]
            )
        }
        
        mockRepository.valuesToEmit = sections
        let sut = makeSUT()

        // Act
        let result = try await sut.execute(page: 1)

        // Assert
        XCTAssertEqual(result.sections.count, 10)
        XCTAssertEqual(result.pagination.totalPages, 1)
        XCTAssertEqual(result.pagination.nextPage, nil) // No next page for single page
        XCTAssertEqual(mockRepository.recordedRequests.first, 1)
    }

    func test_whenMultiplePages_thenReturnsCorrectPagination() async throws {
        // Arrange
        let sections = (1...25).map { index in
            TestHomeSectionFactory.makeHomeSection(
                name: "Section \(index)",
                type: .square,
                contentType: .podcast,
                order: index,
                content: [
                    TestHomeSectionFactory.makeContentItem(
                        name: "Content \(index)",
                        description: "Description for content \(index)",
                        avatarUrl: "https://example.com/avatar\(index).jpg",
                        duration: "1200",
                        language: "en",
                        score: 4.0,
                        podcastData: TestHomeSectionFactory.makePodcastData(
                            podcastId: "podcast-\(index)",
                            episodeCount: 20,
                            priority: 1,
                            popularityScore: 85
                        )
                    )
                ]
            )
        }
        
        mockRepository.valuesToEmit = sections
        let sut = makeSUT()

        // Act
        let result = try await sut.execute(page: 2)

        // Assert
        XCTAssertEqual(result.sections.count, 10) // Page 2 should have 10 items
        XCTAssertEqual(result.pagination.totalPages, 3)
        XCTAssertEqual(result.pagination.nextPage, "3") // Should have next page
        XCTAssertEqual(mockRepository.recordedRequests.first, 2)
    }

    func test_whenEmptyResponse_thenReturnsEmptySections() async throws {
        // Arrange
        mockRepository.simulateEmptyResponse()
        let sut = makeSUT()

        // Act
        let result = try await sut.execute(page: 1)

        // Assert
        XCTAssertEqual(result.sections.count, 0)
        XCTAssertEqual(result.pagination.totalPages, 0)
        XCTAssertNil(result.pagination.nextPage)
        XCTAssertEqual(mockRepository.recordedRequests.first, 1)
    }

    func test_whenCustomPagination_thenUsesCustomValues() async throws {
        // Arrange
        let sections = (1...5).map { index in
            TestHomeSectionFactory.makeHomeSection(
                name: "Section \(index)",
                type: .square,
                contentType: .podcast,
                order: index,
                content: [
                    TestHomeSectionFactory.makeContentItem(
                        name: "Content \(index)",
                        description: "Description for content \(index)",
                        avatarUrl: "https://example.com/avatar\(index).jpg",
                        duration: "1200",
                        language: "en",
                        score: 4.0,
                        podcastData: TestHomeSectionFactory.makePodcastData(
                            podcastId: "podcast-\(index)",
                            episodeCount: 20,
                            priority: 1,
                            popularityScore: 85
                        )
                    )
                ]
            )
        }
        
        mockRepository.valuesToEmit = sections
        mockRepository.setCustomPagination(nextPage: "5", totalPages: 10)
        let sut = makeSUT()

        // Act
        let result = try await sut.execute(page: 1)

        // Assert
        XCTAssertEqual(result.sections.count, 5)
        XCTAssertEqual(result.pagination.totalPages, 10)
        XCTAssertEqual(result.pagination.nextPage, "5")
        XCTAssertEqual(mockRepository.recordedRequests.first, 1)
    }

    func test_whenRepositoryThrowsCustomError_thenPropagatesError() async {
        // Arrange
        let customError = NSError(domain: "CustomError", code: 999, userInfo: [NSLocalizedDescriptionKey: "Custom error message"])
        mockRepository.errorToThrow = customError
        let sut = makeSUT()

        // Act & Assert
        await XCTAssertThrowsErrorAsync(try await sut.execute(page: 1)) { error in
            let nsError = error as NSError
            XCTAssertEqual(nsError.domain, "CustomError")
            XCTAssertEqual(nsError.code, 999)
        }
    }
    
    func test_whenMixedContentTypes_thenHandlesCorrectly() async throws {
        // Arrange
        let mixedSections = TestDataFactory.makeTestScenario(scenario: .mixedContentTypes).sections
        mockRepository.valuesToEmit = mixedSections
        let sut = makeSUT()

        // Act
        let result = try await sut.execute(page: 1)

        // Assert
        XCTAssertEqual(result.sections.count, 4)
        
        // Check that all content types are present
        let contentTypes = result.sections.map { $0.contentType }
        XCTAssertTrue(contentTypes.contains(.podcast))
        XCTAssertTrue(contentTypes.contains(.episode))
        XCTAssertTrue(contentTypes.contains(.audioBook))
        XCTAssertTrue(contentTypes.contains(.audioArticle))
        
        // Check that each section has content
        for section in result.sections {
            XCTAssertFalse(section.content.isEmpty)
            XCTAssertGreaterThan(section.order, 0)
        }
        
        XCTAssertEqual(mockRepository.recordedRequests.first, 1)
    }
    
    func test_whenLargeDataset_thenHandlesCorrectly() async throws {
        // Arrange
        let largeDataset = TestDataFactory.makeTestScenario(scenario: .largeDataset)
        mockRepository.valuesToEmit = largeDataset.sections
        mockRepository.setCustomPagination(nextPage: "2", totalPages: 3)
        let sut = makeSUT()

        // Act
        let result = try await sut.execute(page: 1)

        // Assert
        XCTAssertEqual(result.sections.count, 5)
        
        // Check that each section has multiple content items
        for section in result.sections {
            XCTAssertEqual(section.content.count, 10)
            XCTAssertGreaterThan(section.order, 0)
            XCTAssertFalse(section.name.isEmpty)
        }
        
        // Check pagination
        XCTAssertNotNil(result.pagination.nextPage)
        XCTAssertGreaterThan(result.pagination.totalPages, 0)
        
        XCTAssertEqual(mockRepository.recordedRequests.first, 1)
    }
    
    func test_whenSingleSection_thenReturnsCorrectly() async throws {
        // Arrange
        let singleSection = TestDataFactory.makeTestScenario(scenario: .singleSection)
        mockRepository.valuesToEmit = singleSection.sections
        let sut = makeSUT()

        // Act
        let result = try await sut.execute(page: 1)

        // Assert
        XCTAssertEqual(result.sections.count, 1)
        XCTAssertEqual(result.sections.first?.name, "Mock Section")
        XCTAssertEqual(result.sections.first?.contentType, .podcast)
        XCTAssertEqual(result.sections.first?.type, .square)
        XCTAssertEqual(result.sections.first?.order, 1)
        XCTAssertEqual(result.sections.first?.content.count, 1)
        
        XCTAssertEqual(mockRepository.recordedRequests.first, 1)
    }
}
