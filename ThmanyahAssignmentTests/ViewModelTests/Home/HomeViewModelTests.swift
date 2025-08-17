//
//  HomeViewModelTests.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 19/06/2025.
//

import Combine
@testable import ThmanyahAssignment
import XCTest

@MainActor
final class HomeViewModelTests: XCTestCase {

    private var mockUseCase: MockGetHomeUseCase!
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Bootstrap
    override func setUp() {
        super.setUp()

        DIContainer.shared.reset()

        mockUseCase = MockGetHomeUseCase()

        DIContainer.shared.register(GetHomeSectionsUseCase.self) { [unowned self] in
            mockUseCase
        }

        
        DIContainer.shared.register(HomeViewModel.self) {
            HomeViewModel(
                useCase: DIContainer.shared.resolve(GetHomeSectionsUseCase.self)
            )
        }
    }

    override func tearDown() {
        mockUseCase = nil
        cancellables.removeAll()
        super.tearDown()
    }

    private func makeSUT() -> HomeViewModel {
        DIContainer.shared.resolve(HomeViewModel.self)
    }

    // MARK: - 1. First-page success
    func test_loadData_success_setsLoadedState() async {
        // Arrange
        let section = TestHomeSectionFactory.makeHomeSection(
            name: "Test Section",
            type: .square,
            contentType: .podcast,
            order: 1,
            content: [TestHomeSectionFactory.makePodcastContent()]
        )
        
        mockUseCase.stubbedPages = [
            1: TestHomeSectionsListFactory.make(
                sections: [section],
                nextPage: nil,
                totalPages: 1
            )
        ]
        let sut = makeSUT()

        // Act
        let final = await expectFinalLoadableValue(sut.$state) { sut.loadData() }

        // Assert
        guard case .loaded(let sections) = final else { return XCTFail("Expected loaded") }
        XCTAssertEqual(sections.count, 1)
        XCTAssertEqual(sections.first?.name, "Test Section")
    }

    // MARK: - 2. Pagination appends
    func test_loadNextPageIfNeeded_appendsItems() async {
        // Arrange
        let section1 = TestHomeSectionFactory.makeHomeSection(
            name: "Section A",
            type: .square,
            contentType: .podcast,
            order: 1,
            content: [TestHomeSectionFactory.makePodcastContent()]
        )
        
        let section2 = TestHomeSectionFactory.makeHomeSection(
            name: "Section B",
            type: .twoLinesGrid,
            contentType: .episode,
            order: 2,
            content: [TestHomeSectionFactory.makeEpisodeContent()]
        )
        
        mockUseCase.stubbedPages = [
            1: TestHomeSectionsListFactory.make(
                sections: [section1],
                nextPage: "2",
                totalPages: 2
            ),
            2: TestHomeSectionsListFactory.make(
                sections: [section2],
                nextPage: nil,
                totalPages: 2
            )
        ]
        let sut = makeSUT()

        // Act
        await expectFinalLoadableValue(sut.$state) { sut.loadData() }
        let final = await expectFinalLoadableValue(sut.$state) {
            sut.loadNextPageIfNeeded(currentItem: section1)
        }

        // Assert
        guard case .loaded(let sections) = final else { return XCTFail("Expected loaded") }
        XCTAssertEqual(sections.count, 2)
        XCTAssertEqual(sections[0].name, "Section A")
        XCTAssertEqual(sections[1].name, "Section B")
    }

    // MARK: - 3. Duplicate-call guard
    func test_loadNextPageIfNeeded_whileLoading_ignoresSecondRequest() async throws {
        // Arrange
        let firstSection = TestHomeSectionFactory.makeHomeSection(
            name: "First Section",
            type: .square,
            contentType: .podcast,
            order: 1,
            content: [TestHomeSectionFactory.makePodcastContent()]
        )
        
        mockUseCase.stubbedPages = [
            1: TestHomeSectionsListFactory.make(
                sections: [firstSection],
                nextPage: "2",
                totalPages: 2
            ),
            2: TestHomeSectionsListFactory.make(
                sections: [],
                nextPage: nil,
                totalPages: 2
            )
        ]
        mockUseCase.delayPages.insert(2) // simulate slow page-2
        let sut = makeSUT()

        // Act
        await expectFinalLoadableValue(sut.$state) { sut.loadData() }
        sut.loadNextPageIfNeeded(currentItem: firstSection)
        sut.loadNextPageIfNeeded(currentItem: firstSection)
        try await Task.sleep(nanoseconds: 120_000_000)

        // Assert
        XCTAssertEqual(mockUseCase.recordedRequests.filter { $0 == 2 }.count, 1)
    }

    // MARK: - 4. Failure path
    func test_loadData_failure_setsFailedState() async {
        // Arrange
        mockUseCase.error = NSError(domain: "Test", code: -1)
        let sut = makeSUT()

        // Act
        let final = await expectFinalLoadableValue(sut.$state) { sut.loadData() }

        // Assert
        if case .failed = final { XCTAssertTrue(true) } else { XCTFail("Expected failed") }
    }

    // MARK: - 5. Refresh functionality
    func test_refresh_resetsAndReloadsData() async {
        // Arrange
        let section1 = TestHomeSectionFactory.makeHomeSection(
            name: "Original Section",
            type: .square,
            contentType: .podcast,
            order: 1,
            content: [TestHomeSectionFactory.makePodcastContent()]
        )
        
        let section2 = TestHomeSectionFactory.makeHomeSection(
            name: "Refreshed Section",
            type: .twoLinesGrid,
            contentType: .episode,
            order: 1,
            content: [TestHomeSectionFactory.makeEpisodeContent()]
        )
        
        mockUseCase.stubbedPages = [
            1: TestHomeSectionsListFactory.make(
                sections: [section1],
                nextPage: "2",
                totalPages: 2
            )
        ]
        let sut = makeSUT()

        // Act - Load initial data
        await expectFinalLoadableValue(sut.$state) { sut.loadData() }
        
        // Change the stub for refresh
        mockUseCase.stubbedPages[1] = TestHomeSectionsListFactory.make(
            sections: [section2],
            nextPage: nil,
            totalPages: 1
        )
        
        let final = await expectFinalLoadableValue(sut.$state) { 
            Task { await sut.refresh() }
        }

        // Assert
        guard case .loaded(let sections) = final else { return XCTFail("Expected loaded") }
        XCTAssertEqual(sections.count, 1)
        XCTAssertEqual(sections.first?.name, "Refreshed Section")
    }

    // MARK: - 6. Loading more indicator
    func test_loadNextPageIfNeeded_setsLoadingMoreIndicator() async {
        // Arrange
        let section = TestHomeSectionFactory.makeHomeSection(
            name: "Test Section",
            type: .square,
            contentType: .podcast,
            order: 1,
            content: [TestHomeSectionFactory.makePodcastContent()]
        )
        
        mockUseCase.stubbedPages = [
            1: TestHomeSectionsListFactory.make(
                sections: [section],
                nextPage: "2",
                totalPages: 2
            ),
            2: TestHomeSectionsListFactory.make(
                sections: [],
                nextPage: nil,
                totalPages: 2
            )
        ]
        mockUseCase.delayPages.insert(2) // simulate slow page-2
        let sut = makeSUT()

        // Act
        await expectFinalLoadableValue(sut.$state) { sut.loadData() }
        
        // Start loading next page
        sut.loadNextPageIfNeeded(currentItem: section)
        
        // Check loading more indicator
        XCTAssertTrue(sut.isLoadingMore)
        
        // Wait for completion
        await expectFinalLoadableValue(sut.$state) {
            Task{
                try await Task.sleep(nanoseconds: 400_000_000)
            }
        }

        // Assert
        XCTAssertFalse(sut.isLoadingMore)
    }

    // MARK: - 7. Empty response handling
    func test_loadData_emptyResponse_setsEmptyState() async {
        // Arrange
        mockUseCase.stubbedPages = [
            1: TestHomeSectionsListFactory.makeEmpty()
        ]
        let sut = makeSUT()

        // Act
        let final = await expectFinalLoadableValue(sut.$state) { sut.loadData() }

        // Assert
        guard case .loaded(let sections) = final else { return XCTFail("Expected loaded") }
        XCTAssertEqual(sections.count, 0)
    }

    // MARK: - 8. Multiple content types
    func test_loadData_multipleContentTypes_loadsCorrectly() async {
        // Arrange
        let podcastSection = TestHomeSectionFactory.makeHomeSection(
            name: "Podcast Section",
            type: .square,
            contentType: .podcast,
            order: 1,
            content: [TestHomeSectionFactory.makePodcastContent()]
        )
        
        let episodeSection = TestHomeSectionFactory.makeHomeSection(
            name: "Episode Section",
            type: .twoLinesGrid,
            contentType: .episode,
            order: 2,
            content: [TestHomeSectionFactory.makeEpisodeContent()]
        )
        
        let articleSection = TestHomeSectionFactory.makeHomeSection(
            name: "Article Section",
            type: .queue,
            contentType: .audioArticle,
            order: 3,
            content: [TestHomeSectionFactory.makeArticleContent()]
        )
        
        mockUseCase.stubbedPages = [
            1: TestHomeSectionsListFactory.make(
                sections: [podcastSection, episodeSection, articleSection],
                nextPage: nil,
                totalPages: 1
            )
        ]
        let sut = makeSUT()

        // Act
        let final = await expectFinalLoadableValue(sut.$state) { sut.loadData() }

        // Assert
        guard case .loaded(let sections) = final else { return XCTFail("Expected loaded") }
        XCTAssertEqual(sections.count, 3)
        XCTAssertEqual(sections[0].contentType, .podcast)
        XCTAssertEqual(sections[1].contentType, .episode)
        XCTAssertEqual(sections[2].contentType, .audioArticle)
    }
    
    // MARK: - 9. Mixed content types scenario
    func test_loadData_mixedContentTypesScenario_loadsCorrectly() async {
        // Arrange
        let mixedScenario = TestDataFactory.makeTestScenario(scenario: .mixedContentTypes)
        mockUseCase.stubbedPages = [
            1: mixedScenario
        ]
        let sut = makeSUT()

        // Act
        let final = await expectFinalLoadableValue(sut.$state) { sut.loadData() }

        // Assert
        guard case .loaded(let sections) = final else { return XCTFail("Expected loaded") }
        XCTAssertEqual(sections.count, 4)
        
        // Check that all content types are present
        let contentTypes = sections.map { $0.contentType }
        XCTAssertTrue(contentTypes.contains(.podcast))
        XCTAssertTrue(contentTypes.contains(.episode))
        XCTAssertTrue(contentTypes.contains(.audioBook))
        XCTAssertTrue(contentTypes.contains(.audioArticle))
    }
    
    // MARK: - 10. Large dataset handling
    func test_loadData_largeDataset_handlesCorrectly() async {
        // Arrange
        let largeDataset = TestDataFactory.makeTestScenario(scenario: .largeDataset)
        mockUseCase.stubbedPages = [
            1: largeDataset
        ]
        let sut = makeSUT()

        // Act
        let final = await expectFinalLoadableValue(sut.$state) { sut.loadData() }

        // Assert
        guard case .loaded(let sections) = final else { return XCTFail("Expected loaded") }
        XCTAssertEqual(sections.count, 5)
        
        // Check that each section has multiple content items
        for section in sections {
            XCTAssertEqual(section.content.count, 10)
            XCTAssertGreaterThan(section.order, 0)
            XCTAssertFalse(section.name.isEmpty)
        }
    }
}
