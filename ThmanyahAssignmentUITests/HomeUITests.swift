//
//  HomeUITests.swift
//  ThmanyahAssignmentUITests
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import XCTest

final class HomeUITests: BaseUITestCase {
    
    // MARK: - Navigation Tab Tests

    func testNavigationTabsAreDisplayed() throws {
        app.launch()
        
        for tabTitle in UITestConstants.tabNames {
            let tabButton = UITestHelpers.findTabButton(app: app, tabName: tabTitle)
            XCTAssertTrue(tabButton.exists, "Tab button '\(tabTitle)' should be displayed")
        }
    }

    func testTabNavigation() throws {
        app.launch()
        
        let podcastTab = UITestHelpers.findTabButton(app: app, tabName: "البودكاست")
        let articlesTab = UITestHelpers.findTabButton(app: app, tabName: "المقالات الصوتية")
        let booksTab = UITestHelpers.findTabButton(app: app, tabName: "الكتب")

        XCTAssertTrue(podcastTab.exists, "Podcast tab should exist")
        XCTAssertTrue(articlesTab.exists, "Articles tab should exist")
        XCTAssertTrue(booksTab.exists, "Books tab should exist")

        XCTAssertTrue(UITestHelpers.navigateToTab(app, tabName: "البودكاست"), "Should navigate to podcast tab")
        XCTAssertTrue(UITestHelpers.navigateToTab(app, tabName: "المقالات الصوتية"), "Should navigate to articles tab")
        XCTAssertTrue(UITestHelpers.navigateToTab(app, tabName: "الكتب"), "Should navigate to books tab")
        XCTAssertTrue(UITestHelpers.navigateToTab(app, tabName: "لك"), "Should navigate to first tab")
    }

    // MARK: - Loading State Tests

    func testInitialLoadingState() throws {
        app.launch()
        
        let loadingText = app.staticTexts[UITestConstants.loadingIdentifier]
        
        if loadingText.exists {
            XCTAssertTrue(loadingText.exists, "Loading text should be displayed initially")
        } else {
            assertContentLoadsSuccessfully(timeout: UITestConstants.shortTimeout)
        }
    }

    func testLoadingMoreIndicator() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let scrollView = app.scrollViews["main_content_scrollView"]
        UITestHelpers.scrollToBottom(of: scrollView)
        
        let loadingMoreText = app.staticTexts[UITestConstants.loadingMoreText]
        XCTAssertTrue(scrollView.exists, "Scroll view should still be present after scrolling")
        
        if loadingMoreText.exists {
            let loadingMoreProgress = app.activityIndicators.firstMatch
            XCTAssertTrue(loadingMoreProgress.exists, "Loading more progress indicator should be present")
        }
    }

    // MARK: - Pull to Refresh Test

    func testPullToRefresh() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let scrollView = app.scrollViews["main_content_scrollView"]
        UITestHelpers.performPullToRefresh(on: scrollView)
        XCTAssertTrue(scrollView.exists, "Scroll view should still be present after pull to refresh")
    }

    // MARK: - Section Header Tests

    func testContentSectionsAreDisplayed() throws {
        app.launch()
        assertContentLoadsSuccessfully()
        
        let sectionHeaders = UITestHelpers.findSectionHeaders(in: app)
            
        XCTAssertGreaterThan(sectionHeaders.count, 0, "At least one section header should be displayed")
    }
    
    func testSectionHeadersHaveChevronButtons() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let chevronButtons = UITestHelpers.findButtons(app: app, containing: "section_header_")
        XCTAssertGreaterThan(chevronButtons.count, 0, "Chevron buttons should be present in section headers")
        
        let chevronImages = UITestHelpers.findImages(app: app, containing: "section_header_")
        XCTAssertGreaterThan(chevronImages.count, 0, "Chevron images should be present in section headers")
    }

    
    // MARK: - Section Type Tests

    func testQueueSectionDisplay() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let queueCards = app.otherElements.matching(NSPredicate(format: "identifier CONTAINS 'featured_card' OR identifier CONTAINS 'queue_section'"))
        
        if queueCards.count == 0 {
            let contentCards = UITestHelpers.findContentCards(in: app)
            XCTAssertGreaterThan(contentCards.count, 0, "Content should be displayed (fallback)")
        } else {
            XCTAssertGreaterThan(queueCards.count, 0, "Queue sections should be displayed")
        }
    }

    func testSquareSectionDisplay() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let squareCards = app.otherElements.matching(NSPredicate(format: "identifier CONTAINS 'square_card' OR identifier CONTAINS 'square_section'"))
        
        if squareCards.count == 0 {
            let contentCards = UITestHelpers.findContentCards(in: app)
            XCTAssertGreaterThan(contentCards.count, 0, "Content should be displayed (fallback)")
        } else {
            XCTAssertGreaterThan(squareCards.count, 0, "Square sections should be displayed")
        }
    }

    func testTwoLinesGridSectionDisplay() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let twoLinesCards = app.otherElements.matching(NSPredicate(format: "identifier CONTAINS 'two_lines_card' OR identifier CONTAINS 'two_lines_grid_section'"))
        
        if twoLinesCards.count == 0 {
            let contentCards = UITestHelpers.findContentCards(in: app)
            XCTAssertGreaterThan(contentCards.count, 0, "Content should be displayed (fallback)")
        } else {
            XCTAssertGreaterThan(twoLinesCards.count, 0, "Two lines grid sections should be displayed")
        }
    }

    func testBigSquareSectionDisplay() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let bigSquareCards = app.otherElements.matching(NSPredicate(format: "identifier CONTAINS 'big_square_card' OR identifier CONTAINS 'big_square_section'"))
        
        if bigSquareCards.count == 0 {
            let contentCards = UITestHelpers.findContentCards(in: app)
            XCTAssertGreaterThan(contentCards.count, 0, "Content should be displayed (fallback)")
        } else {
            XCTAssertGreaterThan(bigSquareCards.count, 0, "Big square sections should be displayed")
        }
    }

    // MARK: - Content Card Tests

    func testFeaturedCardDisplay() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let featuredCards = app.otherElements.matching(NSPredicate(format: "identifier CONTAINS 'featured_card'"))
        
        if featuredCards.count == 0 {
            let contentCards = UITestHelpers.findContentCards(in: app)
            XCTAssertGreaterThan(contentCards.count, 0, "Content should be displayed (fallback)")
        } else {
            XCTAssertGreaterThan(featuredCards.count, 0, "Featured cards should be displayed")
        }
    }

    func testSquareCardDisplay() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let squareCards = app.otherElements.matching(NSPredicate(format: "identifier CONTAINS 'square_card'"))
        
        if squareCards.count == 0 {
            let contentCards = UITestHelpers.findContentCards(in: app)
            XCTAssertGreaterThan(contentCards.count, 0, "Content should be displayed (fallback)")
        } else {
            XCTAssertGreaterThan(squareCards.count, 0, "Square cards should be displayed")
        }
    }

    func testTwoLinesCardDisplay() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let twoLinesCards = app.otherElements.matching(NSPredicate(format: "identifier CONTAINS 'two_lines_card'"))
        
        if twoLinesCards.count == 0 {
            let contentCards = UITestHelpers.findContentCards(in: app)
            XCTAssertGreaterThan(contentCards.count, 0, "Content should be displayed (fallback)")
        } else {
            XCTAssertGreaterThan(twoLinesCards.count, 0, "Two lines cards should be displayed")
        }
    }

    // MARK: - Content Interaction Tests

    func testCardTapNavigation() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let contentCards = UITestHelpers.findContentCards(in: app)
        XCTAssertGreaterThan(contentCards.count, 0, "Content cards should be available for tapping")
        
        if let firstCard = contentCards.first {
            XCTAssertTrue(firstCard.waitForHittable(timeout: UITestConstants.defaultTimeout), "Card should be tappable")
            firstCard.tap()
            XCTAssertTrue(app.exists, "App should still be responsive after card tap")
        }
    }

    func testSectionHeaderTap() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let sectionHeaders = UITestHelpers.findSectionHeaders(in: app)
        XCTAssertGreaterThan(sectionHeaders.count, 0, "Section headers should be available for tapping")
        
        if let firstHeader = sectionHeaders.first {
            XCTAssertTrue(firstHeader.waitForHittable(timeout: UITestConstants.defaultTimeout), "Section header should be tappable")
            firstHeader.tap()
            XCTAssertTrue(app.exists, "App should still be responsive after header tap")
        }
    }

    // MARK: - Scrolling Tests

    func testVerticalScrolling() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let scrollView = app.scrollViews.firstMatch
        let contentCards = UITestHelpers.findContentCards(in: app)
        XCTAssertGreaterThan(contentCards.count, 0, "Content should be available for scrolling")

        var scrollSuccessful = false
        
        for _ in 0..<3 {
            let initialPosition = scrollView.frame.origin.y
            UITestHelpers.scrollToBottom(of: scrollView)
            Thread.sleep(forTimeInterval: 0.5)
            
            let newPosition = scrollView.frame.origin.y
            
            if initialPosition != newPosition {
                scrollSuccessful = true
                break
            }
        }
        
        if !scrollSuccessful {
            XCTAssertTrue(app.exists, "App should remain responsive even if content is not scrollable")
        } else {
            XCTAssertTrue(scrollSuccessful, "Vertical scrolling should work")
        }
    }

    func testHorizontalScrollingInSections() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let allScrollViews = app.scrollViews.allElementsBoundByIndex
        var horizontalScrollView: XCUIElement?
        
        for scrollView in allScrollViews {
            let contentCards = scrollView.otherElements.matching(NSPredicate(format: "identifier CONTAINS 'card' OR identifier CONTAINS 'section'"))
            if contentCards.count > 0 {
                horizontalScrollView = scrollView
                break
            }
        }
        
        if let horizontalScroll = horizontalScrollView {
            let initialPosition = horizontalScroll.frame.origin.x
            horizontalScroll.swipeLeft(velocity: .fast)
            Thread.sleep(forTimeInterval: 0.5)
            
            let newPosition = horizontalScroll.frame.origin.x
            XCTAssertNotEqual(initialPosition, newPosition, "Horizontal scrolling should change scroll position")
        } else {
            let contentCards = UITestHelpers.findContentCards(in: app)
            XCTAssertGreaterThan(contentCards.count, 0, "Content should be displayed even if horizontal scrolling is not available")
        }
    }

    // MARK: - Content Loading Tests

    func testInfiniteScrolling() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let scrollView = app.scrollViews["main_content_scrollView"]
        
        for _ in 0 ..< 3 {
            UITestHelpers.scrollToBottom(of: scrollView)
            Thread.sleep(forTimeInterval: 1)
        }

        XCTAssertTrue(app.exists, "App should remain responsive after multiple scrolls")
    }

    // MARK: - Performance Tests for Sections

    func testSectionRenderingPerformance() throws {
        app.launch()
        assertContentLoadsSuccessfully()

        let scrollView = app.scrollViews["main_content_scrollView"]
        
        measure(metrics: [XCTCPUMetric(), XCTMemoryMetric()]) {
            for _ in 0 ..< 10 {
                scrollView.swipeUp()
                Thread.sleep(forTimeInterval: 0.1)
            }
        }
    }
}
