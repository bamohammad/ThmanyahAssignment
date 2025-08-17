//
//  SearchViewModelTests.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import Combine
@testable import ThmanyahAssignment
import XCTest

@MainActor
final class SearchViewModelTests: XCTestCase {

    private var mockUseCase: MockSearchUseCase!
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Bootstrap
    override func setUp() {
        super.setUp()

        DIContainer.shared.reset()

        mockUseCase = MockSearchUseCase()

        DIContainer.shared.register(SearchUseCase.self) { [unowned self] in
            mockUseCase
        }

        DIContainer.shared.register(SearchViewModel.self) {
            SearchViewModel(
                useCase: DIContainer.shared.resolve(SearchUseCase.self)
            )
        }
    }

    override func tearDown() {
        mockUseCase = nil
        cancellables.removeAll()
        super.tearDown()
    }

    private func makeSUT() -> SearchViewModel {
        DIContainer.shared.resolve(SearchViewModel.self)
    }

    // MARK: - Search Success Tests
    func test_whenSearchSucceeds_thenSetsLoadedState() async {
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
        
        mockUseCase.stubExecute(query: "tech", result: searchResult)
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery("tech")
        
        // Wait for debounce
        try? await Task.sleep(nanoseconds: 500_000_000) // 500ms

        // Assert
        guard case .loaded(let result) = sut.state else { 
            XCTFail("Expected loaded state, got \(sut.state)")
            return 
        }
        XCTAssertEqual(result.sections.count, 1)
        XCTAssertEqual(result.sections.first?.name, "Search Results")
        XCTAssertEqual(result.sections.first?.content.count, 1)
        XCTAssertEqual(result.sections.first?.content.first?.name, "Tech Talk Today")
    }

    func test_whenSearchWithEmptyQuery_thenSetsIdleState() async {
        // Arrange
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery("")
        
        // Wait for debounce
        try? await Task.sleep(nanoseconds: 500_000_000) // 500ms

        // Assert
        guard case .idle = sut.state else { 
            XCTFail("Expected idle state, got \(sut.state)")
            return 
        }
    }

    func test_whenSearchWithWhitespaceOnly_thenSetsIdleState() async {
        // Arrange
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery("   ")
        
        // Wait for debounce
        try? await Task.sleep(nanoseconds: 500_000_000) // 500ms

        // Assert
        guard case .idle = sut.state else { 
            XCTFail("Expected idle state, got \(sut.state)")
            return 
        }
    }

    func test_whenSearchFails_thenSetsFailedState() async {
        // Arrange
        mockUseCase.stubError(NSError(domain: "Test", code: -1009))
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery("test")
        
        // Wait for debounce
        try? await Task.sleep(nanoseconds: 500_000_000) // 500ms

        // Assert
        guard case .failed(let error) = sut.state else { 
            XCTFail("Expected failed state, got \(sut.state)")
            return 
        }
        XCTAssertEqual((error as NSError).code, -1009)
    }

    func test_whenSearchWithMultipleResults_thenReturnsAllSections() async {
        // Arrange
        let searchResult = TestSearchFactory.makeSearchResult(
            sections: TestSearchFactory.makeMultipleSearchSections()
        )
        
        mockUseCase.stubExecute(query: "technology", result: searchResult)
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery("technology")
        
        // Wait for debounce
        try? await Task.sleep(nanoseconds: 500_000_000) // 500ms

        // Assert
        guard case .loaded(let result) = sut.state else { 
            XCTFail("Expected loaded state, got \(sut.state)")
            return 
        }
        XCTAssertEqual(result.sections.count, 2)
        XCTAssertEqual(result.sections.first?.name, "Podcasts")
        XCTAssertEqual(result.sections.last?.name, "Episodes")
    }

    // MARK: - Search Results Tests
    func test_whenSearchSucceeds_thenSearchResultsContainsCorrectData() async {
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
        
        mockUseCase.stubExecute(query: "tech", result: searchResult)
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery("tech")
        
        // Wait for debounce
        try? await Task.sleep(nanoseconds: 500_000_000) // 500ms

        // Assert
        XCTAssertEqual(sut.searchResults.count, 1)
        let firstResult = sut.searchResults.first
        XCTAssertNotNil(firstResult)
        // Note: SearchSectionCellVMProtocol implementation details would be tested separately
    }

    func test_whenSearchWithEmptyResults_thenSearchResultsIsEmpty() async {
        // Arrange
        let emptyResult = TestSearchFactory.makeEmptySearchResult()
        mockUseCase.stubExecute(query: "nonexistent", result: emptyResult)
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery("nonexistent")
        
        // Wait for debounce
        try? await Task.sleep(nanoseconds: 500_000_000) // 500ms

        // Assert
        XCTAssertEqual(sut.searchResults.count, 0)
    }

    // MARK: - Search Query Tests
    func test_whenUpdateSearchQuery_thenSearchQueryIsUpdated() {
        // Arrange
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery("new query")

        // Assert
        XCTAssertEqual(sut.searchQuery, "new query")
    }

    func test_whenClearSearch_thenSearchQueryIsClearedAndStateIsIdle() {
        // Arrange
        let sut = makeSUT()
        sut.updateSearchQuery("test query")

        // Act
        sut.clearSearch()

        // Assert
        XCTAssertEqual(sut.searchQuery, "")
        guard case .idle = sut.state else { 
            XCTFail("Expected idle state after clear, got \(sut.state)")
            return 
        }
    }

    // MARK: - Debouncing Tests
    func test_whenMultipleSearchQueries_thenDebouncesCorrectly() async {
        // Arrange
        let searchResult = TestSearchFactory.makeSearchResult()
        mockUseCase.stubExecute(query: "final", result: searchResult)
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery("first")
        sut.updateSearchQuery("second")
        sut.updateSearchQuery("final")
        
        // Wait for debounce
        try? await Task.sleep(nanoseconds: 500_000_000) // 500ms

        // Assert
        XCTAssertEqual(mockUseCase.executeCallCount, 1)
        XCTAssertEqual(mockUseCase.lastExecuteQuery, "final")
    }

    func test_whenSearchQueryChanges_thenCancelsPreviousTask() async {
        // Arrange
        let searchResult = TestSearchFactory.makeSearchResult()
        mockUseCase.stubExecute(query: "final", result: searchResult)
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery("first")
        
        // Wait a bit but not enough for debounce
        try? await Task.sleep(nanoseconds: 200_000_000) // 200ms
        
        sut.updateSearchQuery("final")
        
        // Wait for debounce
        try? await Task.sleep(nanoseconds: 500_000_000) // 500ms

        // Assert
        XCTAssertEqual(mockUseCase.executeCallCount, 1)
        XCTAssertEqual(mockUseCase.lastExecuteQuery, "final")
    }

    // MARK: - State Management Tests
    func test_whenSearchStarts_thenSetsLoadingState() async {
        // Arrange
        let searchResult = TestSearchFactory.makeSearchResult()
        mockUseCase.stubExecute(query: "test", result: searchResult)
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery("test")
        
        // Check immediately after setting query (before debounce)
        let initialState = sut.state
        
        // Wait for debounce
        try? await Task.sleep(nanoseconds: 500_000_000) // 500ms

        // Assert
        guard case .loading = initialState else { 
            XCTFail("Expected loading state initially, got \(initialState)")
            return 
        }
    }

    func test_whenSearchWithSpecialCharacters_thenHandlesCorrectly() async {
        // Arrange
        let searchResult = TestSearchFactory.makeSearchResult()
        let queryWithSpecialChars = "tech & science"
        mockUseCase.stubExecute(query: queryWithSpecialChars, result: searchResult)
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery(queryWithSpecialChars)
        
        // Wait for debounce
        try? await Task.sleep(nanoseconds: 500_000_000) // 500ms

        // Assert
        XCTAssertEqual(mockUseCase.lastExecuteQuery, queryWithSpecialChars)
    }

    func test_whenSearchWithLongQuery_thenHandlesCorrectly() async {
        // Arrange
        let searchResult = TestSearchFactory.makeSearchResult()
        let longQuery = String(repeating: "a", count: 1000)
        mockUseCase.stubExecute(query: longQuery, result: searchResult)
        let sut = makeSUT()

        // Act
        sut.updateSearchQuery(longQuery)
        
        // Wait for debounce
        try? await Task.sleep(nanoseconds: 500_000_000) // 500ms

        // Assert
        XCTAssertEqual(mockUseCase.lastExecuteQuery, longQuery)
    }
}
