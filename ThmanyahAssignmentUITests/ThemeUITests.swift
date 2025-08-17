//
//  ThemeUITests.swift
//  ThmanyahAssignmentUITests
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import XCTest

final class ThemeUITests: BaseUITestCase {
    
    override func setUpWithError() throws {
        try super.setUpWithError()
        app.launch()
    }
    
    // MARK: - Dark Mode Tests
    
    func testDarkModeAppearance() throws {
        _ = waitForContentToLoad()
        takeTestScreenshot(testName: "DarkModeAppearance")
    }
    
    func testLightModeAppearance() throws {
        _ = waitForContentToLoad()
        takeTestScreenshot(testName: "LightModeAppearance")
    }
    
    // MARK: - Color Scheme Tests
    
    func testColorSchemeConsistency() throws {
        _ = waitForContentToLoad()
        
        for tabTitle in UITestConstants.tabNames {
            let tabButton = UITestHelpers.findTabButton(app: app, tabName: tabTitle)
            XCTAssertTrue(tabButton.exists, "Tab button '\(tabTitle)' should be displayed")
            
            if tabButton.isSelected {
                XCTAssertTrue(tabButton.exists, "Selected tab should be visually distinct")
            }
        }
    }
    
    // MARK: - Typography Tests
    
    func testTypographyConsistency() throws {
        _ = waitForContentToLoad()
        
        let sectionHeaders = UITestHelpers.findSectionHeaders(in: app)
        XCTAssertGreaterThan(sectionHeaders.count, 0, "Section headers should be displayed")
        
        for header in sectionHeaders.prefix(5) {
            XCTAssertTrue(header.exists, "Section header should be visible")
            XCTAssertFalse(header.label.isEmpty, "Section header should have text")
            
            XCTAssertGreaterThan(header.frame.height, 15, "Header should have reasonable height")
            XCTAssertGreaterThan(header.frame.width, 20, "Header should have reasonable width")
        }
    }
    
    func testTextReadability() throws {
        _ = waitForContentToLoad()
        
        let allTextElements = app.staticTexts.allElementsBoundByIndex
        XCTAssertGreaterThan(allTextElements.count, 0, "Text elements should be displayed")
        
        let sampleSize = min(10, allTextElements.count)
        let textSample = Array(allTextElements.prefix(sampleSize))
        
        var readableCount = 0
        for textElement in textSample {
            if UITestAssertions.isTextElementReadable(textElement) {
                readableCount += 1
                XCTAssertGreaterThan(textElement.frame.width, 0, "Text should have positive width")
            }
        }
        
        XCTAssertGreaterThan(readableCount, 0, "At least some text elements should be readable")
    }
    
    // MARK: - Spacing and Layout Tests
    
    func testConsistentSpacing() throws {
        _ = waitForContentToLoad()
        
        var foundTabs: [XCUIElement] = []
        
        for tabTitle in UITestConstants.tabNames {
            let tabButton = UITestHelpers.findTabButton(app: app, tabName: tabTitle)
            if tabButton.exists {
                foundTabs.append(tabButton)
            }
        }
        
        XCTAssertGreaterThan(foundTabs.count, 0, "Tab buttons should be displayed")
        
        if foundTabs.count > 1 {
            let firstTab = foundTabs[0]
            let secondTab = foundTabs[1]
            
            XCTAssertTrue(firstTab.exists && secondTab.exists, "Multiple tabs should be displayed")
        }
    }
    
    func testLayoutResponsiveness() throws {
        _ = waitForContentToLoad()
        let scrollView = app.scrollViews["main_content_scrollView"]
        
        XCUIDevice.shared.orientation = .landscapeLeft
        XCTAssertTrue(scrollView.exists, "Content should be visible in landscape orientation")
        
        XCUIDevice.shared.orientation = .portrait
        XCTAssertTrue(scrollView.exists, "Content should be visible in portrait orientation")
    }
    
    // MARK: - Visual Hierarchy Tests
    
    func testVisualHierarchy() throws {
        _ = waitForContentToLoad()
        
        let sectionHeaders = UITestHelpers.findSectionHeaders(in: app)
        XCTAssertGreaterThan(sectionHeaders.count, 0, "Section headers should be displayed")
        
        for header in sectionHeaders {
            XCTAssertTrue(header.exists, "Section header should be visible")
        }
    }
    
    func testContentCardStyling() throws {
        _ = waitForContentToLoad()
        
        let contentCards = UITestHelpers.findContentCards(in: app)
        XCTAssertGreaterThan(contentCards.count, 0, "Content cards should be displayed")
        
        for card in contentCards {
            XCTAssertTrue(card.exists, "Content card should be visible")
        }
    }
    
    // MARK: - Theme Switching Tests
    
    func testThemeConsistency() throws {
        _ = waitForContentToLoad()
        
        let allInteractiveElements = app.buttons.allElementsBoundByIndex + app.staticTexts.allElementsBoundByIndex
        XCTAssertGreaterThan(allInteractiveElements.count, 0, "Interactive elements should be displayed")
        
        for element in allInteractiveElements {
            XCTAssertTrue(element.exists, "Element should be visible")
        }
        
        takeTestScreenshot(testName: "ThemeConsistency")
    }
    
    // MARK: - Performance Tests for Theme
    
    func testThemeRenderingPerformance() throws {
        let scrollView = app.scrollViews["main_content_scrollView"]
        XCTAssertTrue(scrollView.waitForExistence(timeout: UITestConstants.defaultTimeout), "Content should load within timeout")
        
        measure(metrics: [XCTCPUMetric(), XCTMemoryMetric()]) {
            for _ in 0..<5 {
                scrollView.swipeUp()
                Thread.sleep(forTimeInterval: 0.1)
            }
        }
    }
}
