//
//  HomeRepositoryTests.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 18/06/2025.
//

@testable import ThmanyahAssignment
import XCTest

@MainActor
final class HomeRepositoryTests: XCTestCase {

    private var mockAPI: MockHomeAPI!

    override func setUp() {
        super.setUp()

        DIContainer.shared.reset()

        mockAPI = MockHomeAPI()
        DIContainer.shared.register(HomeAPI.self) { [unowned self] in
            mockAPI
        }

        DIContainer.shared.register(HomeRepository.self) {
            DefaultHomeRepository(api: DIContainer.shared.resolve(HomeAPI.self))
        }
    }

    override func tearDown() {
        mockAPI = nil
        super.tearDown()
    }

    private func makeSUT() -> HomeRepository {
        DIContainer.shared.resolve(HomeRepository.self)
    }

    func test_whenAPISucceeds_thenReturnsMappedHomeSections() async throws {
        // Arrange
        let contentItem = TestHomeSectionsDTOFactory.makeContentItemDTO(
            name: "Test Podcast",
            description: "Test description",
            avatarUrl: "https://example.com/avatar.jpg",
            duration: 1800,
            language: "en",
            score: 4.5,
            podcastId: "podcast-123",
            episodeCount: 50,
            priority: 1,
            popularityScore: 95,
            podcastName: "Test Podcast",
            authorName: "Test Author"
        )
        
        let section = TestHomeSectionsDTOFactory.makeHomeSectionDTO(
            name: "Featured Podcasts",
            type: "square",
            contentType: "podcast",
            order: 1,
            content: [contentItem]
        )

        mockAPI.result = .success(TestHomeSectionsDTOFactory.makeHomeSectionsListDTO(
            sections: [section],
            nextPage: "2",
            totalPages: 3
        ))

        let sut = makeSUT()

        // Act
        let result = try await sut.fetchHomeSections(page: 1)

        // Assert
        XCTAssertEqual(result.sections.count, 1)
        let firstSection = result.sections.first
        XCTAssertEqual(firstSection?.name, "Featured Podcasts")
        XCTAssertEqual(firstSection?.type, .square)
        XCTAssertEqual(firstSection?.contentType, .podcast)
        XCTAssertEqual(firstSection?.order, 1)
        XCTAssertEqual(firstSection?.content.count, 1)
        
        let firstContent = firstSection?.content.first
        XCTAssertEqual(firstContent?.name, "Test Podcast")
        XCTAssertEqual(firstContent?.description, "Test description")
        XCTAssertEqual(firstContent?.avatarUrl?.absoluteString, "https://example.com/avatar.jpg")
        XCTAssertEqual(firstContent?.duration, "30د")
        XCTAssertEqual(firstContent?.language, "en")
        XCTAssertEqual(firstContent?.score, 4.5)
        XCTAssertNotNil(firstContent?.podcastData)
        XCTAssertEqual(firstContent?.podcastData?.podcastId, "podcast-123")
        XCTAssertEqual(firstContent?.podcastData?.episodeCount, 50)

        // Pagination checks
        XCTAssertEqual(result.pagination.nextPage, "2")
        XCTAssertEqual(result.pagination.totalPages, 3)
    }

    func test_whenAPIFails_thenThrows() async {
        // Arrange
        mockAPI.result = .failure(NSError(domain: "API", code: 500))
        let sut = makeSUT()

        // Act & Assert
        await XCTAssertThrowsErrorAsync(try await sut.fetchHomeSections(page: 1)) { error in
            let nsError = error as NSError
            XCTAssertEqual(nsError.domain, "API")
            XCTAssertEqual(nsError.code, 500)
        }
    }

    func test_whenRequestingSecondPage_thenParsesPaginationCorrectly() async throws {
        // Arrange
        let contentItem = TestHomeSectionsDTOFactory.makeEpisodeContentItemDTO(
            name: "Second Page Content",
            description: "Content from second page",
            avatarUrl: "https://example.com/second-page.jpg",
            duration: 2400,
            score: 4.2,
            episodeId: "episode-456",
            podcastName: "Test Podcast"
        )
        
        let section = TestHomeSectionsDTOFactory.makeHomeSectionDTO(
            name: "Latest Episodes",
            type: "2_lines_grid",
            contentType: "episode",
            order: 2,
            content: [contentItem]
        )

        mockAPI.result = .success(TestHomeSectionsDTOFactory.makeHomeSectionsListDTO(
            sections: [section],
            nextPage: "3",
            totalPages: 5
        ))

        let sut = makeSUT()

        // Act
        let result = try await sut.fetchHomeSections(page: 2)

        // Assert
        XCTAssertEqual(result.pagination.nextPage, "3")
        XCTAssertEqual(result.pagination.totalPages, 5)

        XCTAssertEqual(result.sections.first?.name, "Latest Episodes")
        XCTAssertEqual(result.sections.first?.contentType, .episode)
        XCTAssertEqual(result.sections.first?.content.first?.name, "Second Page Content")
        XCTAssertEqual(result.sections.first?.content.first?.score, 4.2)
        XCTAssertEqual(result.sections.first?.content.first?.avatarUrl?.absoluteString, "https://example.com/second-page.jpg")
        XCTAssertNotNil(result.sections.first?.content.first?.episodeData)
        XCTAssertEqual(result.sections.first?.content.first?.episodeData?.episodeId, "episode-456")
        XCTAssertEqual(result.sections.first?.content.first?.episodeData?.podcastName, "Test Podcast")
    }

    func test_whenMultipleSections_thenMapsAllCorrectly() async throws {
        // Arrange
        let podcastContent = TestHomeSectionsDTOFactory.makePodcastContentItemDTO()
        let episodeContent = TestHomeSectionsDTOFactory.makeEpisodeContentItemDTO()
        let articleContent = TestHomeSectionsDTOFactory.makeArticleContentItemDTO()
        
        let podcastSection = TestHomeSectionsDTOFactory.makeHomeSectionDTO(
            name: "Featured Podcasts",
            type: "square",
            contentType: "podcast",
            order: 1,
            content: [podcastContent]
        )
        
        let episodeSection = TestHomeSectionsDTOFactory.makeHomeSectionDTO(
            name: "Latest Episodes",
            type: "2_lines_grid",
            contentType: "episode",
            order: 2,
            content: [episodeContent]
        )
        
        let articleSection = TestHomeSectionsDTOFactory.makeHomeSectionDTO(
            name: "Articles",
            type: "queue",
            contentType: "audio_article",
            order: 3,
            content: [articleContent]
        )

        mockAPI.result = .success(TestHomeSectionsDTOFactory.makeHomeSectionsListDTO(
            sections: [podcastSection, episodeSection, articleSection],
            nextPage: nil,
            totalPages: 1
        ))

        let sut = makeSUT()

        // Act
        let result = try await sut.fetchHomeSections(page: 1)

        // Assert
        XCTAssertEqual(result.sections.count, 3)
        XCTAssertEqual(result.sections[0].name, "Featured Podcasts")
        XCTAssertEqual(result.sections[1].name, "Latest Episodes")
        XCTAssertEqual(result.sections[2].name, "Articles")

        // Check content types are mapped correctly
        XCTAssertEqual(result.sections[0].contentType, .podcast)
        XCTAssertEqual(result.sections[1].contentType, .episode)
        XCTAssertEqual(result.sections[2].contentType, .audioArticle)

        // Check content data is mapped correctly
        XCTAssertNotNil(result.sections[0].content.first?.podcastData)
        XCTAssertNotNil(result.sections[1].content.first?.episodeData)
        XCTAssertNotNil(result.sections[2].content.first?.articleData)

        for section in result.sections {
            XCTAssertFalse(section.name.isEmpty)
            XCTAssertGreaterThan(section.order, 0)
            XCTAssertFalse(section.content.isEmpty)
            
            for content in section.content {
                XCTAssertFalse(content.name.isEmpty)
                XCTAssertFalse(content.description.isEmpty)
                XCTAssertNotNil(content.avatarUrl)
                XCTAssertGreaterThan(content.duration, "0")
                XCTAssertGreaterThan(content.score, 0.0)
            }
        }
    }

    func test_whenEmptyResponse_thenReturnsEmptySections() async throws {
        // Arrange
        mockAPI.result = .success(TestDataFactory.makeTestScenarioDTO(scenario: .empty))

        let sut = makeSUT()

        // Act
        let result = try await sut.fetchHomeSections(page: 1)

        // Assert
        XCTAssertEqual(result.sections.count, 0)
        XCTAssertNil(result.pagination.nextPage)
        XCTAssertEqual(result.pagination.totalPages, 0)
    }

    func test_whenContentTypeIsUnknown_thenUsesDefaultValues() async throws {
        // Arrange
        let contentItem = TestHomeSectionsDTOFactory.makeContentItemDTO(
            name: "Unknown Type Content",
            description: "Content with unknown type",
            avatarUrl: "https://example.com/unknown.jpg",
            duration: 1200,
            score: 3.5
        )
        
        let section = TestHomeSectionsDTOFactory.makeHomeSectionDTO(
            name: "Unknown Section",
            type: "unknown_type",
            contentType: "unknown_content_type",
            order: 1,
            content: [contentItem]
        )

        mockAPI.result = .success(TestHomeSectionsDTOFactory.makeHomeSectionsListDTO(
            sections: [section],
            nextPage: nil,
            totalPages: 1
        ))

        let sut = makeSUT()

        // Act
        let result = try await sut.fetchHomeSections(page: 1)

        // Assert
        XCTAssertEqual(result.sections.count, 1)
        let firstSection = result.sections.first
        XCTAssertEqual(firstSection?.type, .square) // Default type
        XCTAssertEqual(firstSection?.contentType, .podcast) // Default content type
        XCTAssertEqual(firstSection?.content.first?.name, "Unknown Type Content")
        
        // All content type specific data should be nil for unknown types
        XCTAssertNil(firstSection?.content.first?.podcastData)
        XCTAssertNil(firstSection?.content.first?.episodeData)
        XCTAssertNil(firstSection?.content.first?.audiobookData)
        XCTAssertNil(firstSection?.content.first?.articleData)
    }

    func test_whenLastPage_thenPaginationIsCorrect() async throws {
        // Arrange
        let contentItem = TestHomeSectionsDTOFactory.makeContentItemDTO(
            name: "Last Page Content",
            description: "Content from last page",
            avatarUrl: "https://example.com/last-page.jpg",
            duration: 1800,
            score: 4.0
        )
        
        let section = TestHomeSectionsDTOFactory.makeHomeSectionDTO(
            name: "Final Section",
            type: "square",
            contentType: "podcast",
            order: 1,
            content: [contentItem]
        )

        mockAPI.result = .success(TestHomeSectionsDTOFactory.makeHomeSectionsListDTO(
            sections: [section],
            nextPage: nil,
            totalPages: 3
        ))

        let sut = makeSUT()

        // Act
        let result = try await sut.fetchHomeSections(page: 3)

        // Assert
        XCTAssertNil(result.pagination.nextPage)
        XCTAssertEqual(result.pagination.totalPages, 3)
        XCTAssertEqual(result.sections.first?.name, "Final Section")
    }
    
    func test_whenMixedContentTypes_thenMapsCorrectly() async throws {
        // Arrange
        mockAPI.result = .success(TestDataFactory.makeTestScenarioDTO(scenario: .mixedContentTypes))
        
        let sut = makeSUT()
        
        // Act
        let result = try await sut.fetchHomeSections(page: 1)
        
        // Assert
        XCTAssertEqual(result.sections.count, 4)
        
        // Check section names
        let sectionNames = result.sections.map { $0.name }
        XCTAssertTrue(sectionNames.contains("Podcasts"))
        XCTAssertTrue(sectionNames.contains("Episodes"))
        XCTAssertTrue(sectionNames.contains("Audiobooks"))
        XCTAssertTrue(sectionNames.contains("Articles"))
        
        // Check content types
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
    }
    
    func test_whenLargeDataset_thenHandlesCorrectly() async throws {
        // Arrange
        mockAPI.result = .success(TestDataFactory.makeTestScenarioDTO(scenario: .largeDataset))
        
        let sut = makeSUT()
        
        // Act
        let result = try await sut.fetchHomeSections(page: 1)
        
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
    }
}
