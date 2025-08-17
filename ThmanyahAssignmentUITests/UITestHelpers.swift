//
//  UITestHelpers.swift
//  ThmanyahAssignmentUITests
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import XCTest

extension XCUIElement {
    
    func waitForHittable(timeout: TimeInterval = UITestConstants.defaultTimeout) -> Bool {
        return waitForExistence(timeout: timeout) && isHittable
    }
    
    func waitForEnabled(timeout: TimeInterval = UITestConstants.defaultTimeout) -> Bool {
        return waitForExistence(timeout: timeout) && isEnabled
    }
    
    func scrollToElement(direction: SwipeDirection = .up) -> Bool {
        let maxSwipes = 5
        var swipes = 0
        
        while !isHittable && swipes < maxSwipes {
            switch direction {
            case .up:
                swipeUp()
            case .down:
                swipeDown()
            case .left:
                swipeLeft()
            case .right:
                swipeRight()
            }
            swipes += 1
            Thread.sleep(forTimeInterval: 0.5)
        }
        
        return isHittable
    }
    
    func tapWithDuration(_ duration: TimeInterval) {
        press(forDuration: duration)
    }
    
    func typeTextWithDelay(_ text: String, delay: TimeInterval = 0.1) {
        for character in text {
            typeText(String(character))
            Thread.sleep(forTimeInterval: delay)
        }
    }
}

enum SwipeDirection {
    case up, down, left, right
}

struct UITestHelpers {
    
    static func waitForContentToLoad(in app: XCUIApplication, timeout: TimeInterval = UITestConstants.defaultTimeout) -> Bool {
        let scrollView = app.scrollViews["main_content_scrollView"]
        return scrollView.waitForExistence(timeout: timeout)
    }
    
    static func waitForLoadingToComplete(in app: XCUIApplication, timeout: TimeInterval = UITestConstants.defaultTimeout) -> Bool {
        let loadingText = app.staticTexts[UITestConstants.loadingIdentifier]
        return !loadingText.waitForExistence(timeout: timeout)
    }
    
    static func waitForErrorState(in app: XCUIApplication, timeout: TimeInterval = UITestConstants.defaultTimeout) -> Bool {
        let errorText = app.staticTexts[UITestConstants.errorIdentifier]
        return errorText.waitForExistence(timeout: timeout)
    }
    
    static func performPullToRefresh(on scrollView: XCUIElement) {
        let start = scrollView.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.1))
        let end = scrollView.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.9))
        start.press(forDuration: 0.1, thenDragTo: end)
    }
    
    static func takeScreenshot(of app: XCUIApplication, named name: String, in testCase: XCTestCase) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        testCase.add(attachment)
    }
    
    static func waitForCondition(timeout: TimeInterval = UITestConstants.defaultTimeout, condition: @escaping () -> Bool) -> Bool {
        let startTime = Date()
        
        while Date().timeIntervalSince(startTime) < timeout {
            if condition() {
                return true
            }
            Thread.sleep(forTimeInterval: 0.1)
        }
        
        return false
    }
    
    static func isAppInState(_ app: XCUIApplication, state: AppState) -> Bool {
        switch state {
        case .loading:
            return app.staticTexts[UITestConstants.loadingIdentifier].exists
        case .loaded:
            return app.scrollViews["main_content_scrollView"].exists
        case .error:
            return app.staticTexts[UITestConstants.errorIdentifier].exists
        case .idle:
            return !app.staticTexts[UITestConstants.loadingIdentifier].exists && !app.scrollViews["main_content_scrollView"].exists
        }
    }
    
    static func navigateToTab(_ app: XCUIApplication, tabName: String) -> Bool {
        let tabButton = findTabButton(app: app, tabName: tabName)
        guard tabButton.exists else { return false }
        
        tabButton.tap()
        return true
    }
    
    static func findTabButton(app: XCUIApplication, tabName: String) -> XCUIElement {
        let tabById = app.buttons["tab_\(tabName)"]
        if tabById.exists {
            return tabById
        }
        
        let tabByText = app.buttons[tabName]
        if tabByText.exists {
            return tabByText
        }
        
        let tabByStaticText = app.staticTexts[tabName]
        if tabByStaticText.exists {
            return tabByStaticText
        }
        
        let tabByAnyElement = app.otherElements.matching(NSPredicate(format: "label CONTAINS %@", tabName)).firstMatch
        if tabByAnyElement.exists {
            return tabByAnyElement
        }
        
        return app.buttons[tabName]
    }
    
    static func scrollToBottom(of scrollView: XCUIElement) {
        scrollView.swipeUp(velocity: .fast)
    }
    
    static func scrollToTop(of scrollView: XCUIElement) {
        scrollView.swipeDown(velocity: .fast)
    }
    
    static func pulToRefresh(of scrollView: XCUIElement) {
        let start = scrollView.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.1))
        let end = scrollView.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.9))
        start.press(forDuration: 0.1, thenDragTo: end)
    }
    
    static func findContentCards(in app: XCUIApplication) -> [XCUIElement] {
        let specificCards = app.otherElements.matching(NSPredicate(format: "identifier CONTAINS 'featured_card' OR identifier CONTAINS 'square_card' OR identifier CONTAINS 'two_lines_card' OR identifier CONTAINS 'big_square_card'"))
        
        if specificCards.count > 0 {
            return specificCards.allElementsBoundByIndex
        }
        
        let sectionElements = app.otherElements.matching(NSPredicate(format: "identifier CONTAINS 'section' OR identifier CONTAINS 'queue_section' OR identifier CONTAINS 'square_section' OR identifier CONTAINS 'two_lines_grid_section' OR identifier CONTAINS 'big_square_section'"))
        
        if sectionElements.count > 0 {
            return sectionElements.allElementsBoundByIndex
        }
        
        let genericCards = app.otherElements.matching(NSPredicate(format: "identifier CONTAINS 'card' OR identifier CONTAINS 'Card'"))
        
        if genericCards.count > 0 {
            return genericCards.allElementsBoundByIndex
        }
        
        let elementsWithImages = app.otherElements.allElementsBoundByIndex.filter { element in
            let images = element.images.allElementsBoundByIndex
            return images.count > 0 && !element.identifier.isEmpty
        }
        
        if elementsWithImages.count > 0 {
            return elementsWithImages
        }
        
        let anyElementsWithImages = app.otherElements.allElementsBoundByIndex.filter { element in
            let images = element.images.allElementsBoundByIndex
            return images.count > 0
        }
        
        if anyElementsWithImages.count > 0 {
            return anyElementsWithImages
        }
        
        let elementsWithText = app.otherElements.allElementsBoundByIndex.filter { element in
            let staticTexts = element.staticTexts.allElementsBoundByIndex
            return staticTexts.count > 0 && !staticTexts[0].label.isEmpty
        }
        
        if elementsWithText.count > 0 {
            return elementsWithText
        }
        
        let nonEmptyElements = app.otherElements.allElementsBoundByIndex.filter { element in
            return element.frame.size.width > 0 && element.frame.size.height > 0
        }
        
        return nonEmptyElements
    }
    
    static func findSectionHeaders(in app: XCUIApplication) -> [XCUIElement] {
        let allStaticTexts = app.staticTexts.allElementsBoundByIndex
        return allStaticTexts.filter { !$0.label.isEmpty && $0.label.count > 2 }
    }
    
    static func findButtons(app: XCUIApplication, containing id: String) -> XCUIElementQuery {
        return app.buttons.matching(NSPredicate(format: "identifier CONTAINS %@", id))
    }

    static func findImages(app: XCUIApplication, containing id: String) -> XCUIElementQuery {
        return app.images.matching(NSPredicate(format: "identifier CONTAINS %@", id))
    }
    
}

enum AppState {
    case idle, loading, loaded, error
}

struct UITestConstants {
    static let defaultTimeout: TimeInterval = 10
    static let shortTimeout: TimeInterval = 5
    static let longTimeout: TimeInterval = 15
    
    static let tabNames = ["لك", "البودكاست", "المقالات الصوتية", "الكتب"]
    
    static let loadingMoreText = "Loading more…"
    
    static let errorIdentifier = "Failed to Load"
    static let loadingIdentifier = "Loading…"
    static let retryIdentifier = "Retry"
    
    static let sectionHeaderPredicates = [
        "label CONTAINS 'Featured'",
        "label CONTAINS 'Popular'",
        "label CONTAINS 'Recent'",
        "label CONTAINS 'مميز'",
        "label CONTAINS 'شائع'",
        "label CONTAINS 'حديث'",
        "label CONTAINS 'بودكاست'",
        "label CONTAINS 'مقالات'",
        "label CONTAINS 'كتب'",
        "label.length > 2"
    ]
}

struct UITestAssertions {
    
    static func assertContentLoads(in app: XCUIApplication, timeout: TimeInterval = UITestConstants.defaultTimeout, file: StaticString = #file, line: UInt = #line) {
        let scrollView = app.scrollViews["main_content_scrollView"]
        XCTAssertTrue(scrollView.waitForExistence(timeout: timeout), "Content should load within \(timeout) seconds", file: file, line: line)
    }
    
    static func assertLoadingStateDisplayed(in app: XCUIApplication, timeout: TimeInterval = UITestConstants.defaultTimeout, file: StaticString = #file, line: UInt = #line) {
        let loadingText = app.staticTexts[UITestConstants.loadingIdentifier]
        XCTAssertTrue(loadingText.waitForExistence(timeout: timeout), "Loading state should be displayed within \(timeout) seconds", file: file, line: line)
    }
    
    static func assertErrorStateDisplayed(in app: XCUIApplication, timeout: TimeInterval = UITestConstants.defaultTimeout, file: StaticString = #file, line: UInt = #line) {
        let errorText = app.staticTexts[UITestConstants.errorIdentifier]
        XCTAssertTrue(errorText.waitForExistence(timeout: timeout), "Error state should be displayed within \(timeout) seconds", file: file, line: line)
    }
    
    static func assertAllTabsDisplayed(in app: XCUIApplication, file: StaticString = #file, line: UInt = #line) {
        for tabName in UITestConstants.tabNames {
            let tabButton = app.buttons[tabName]
            XCTAssertTrue(tabButton.exists, "Tab button '\(tabName)' should be displayed", file: file, line: line)
        }
    }
    
    static func assertElementIsTappable(_ element: XCUIElement, timeout: TimeInterval = UITestConstants.defaultTimeout, file: StaticString = #file, line: UInt = #line) {
        XCTAssertTrue(element.waitForHittable(timeout: timeout), "Element should be tappable within \(timeout) seconds", file: file, line: line)
    }
    
    static func assertTextElementsReadable(in app: XCUIApplication, timeout: TimeInterval = UITestConstants.defaultTimeout, file: StaticString = #file, line: UInt = #line) {
        let allTextElements = app.staticTexts.allElementsBoundByIndex
        XCTAssertGreaterThan(allTextElements.count, 0, "Text elements should be displayed", file: file, line: line)
        
        let readableTextElements = allTextElements.filter { isTextElementReadable($0) }
        XCTAssertGreaterThan(readableTextElements.count, 0, "At least some text elements should be readable", file: file, line: line)
    }
    
    static func assertSectionHeadersDisplayed(in app: XCUIApplication, timeout: TimeInterval = UITestConstants.defaultTimeout, file: StaticString = #file, line: UInt = #line) {
        let sectionHeaders = UITestHelpers.findSectionHeaders(in: app)
        XCTAssertGreaterThan(sectionHeaders.count, 0, "At least one section header should be displayed", file: file, line: line)
    }
    
    static func isTextElementReadable(_ textElement: XCUIElement) -> Bool {
        guard textElement.exists else { return false }
        guard !textElement.label.isEmpty else { return false }
        
        let frame = textElement.frame
        guard frame.size.width > 0 && frame.size.height > 0 else { return false }
        guard textElement.isEnabled else { return false }
        
        return true
    }
}
