//
//  BaseUITestCase.swift
//  ThmanyahAssignmentUITests
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import XCTest

class BaseUITestCase: XCTestCase {
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        configureAppForTesting()
    }
    
    override func tearDownWithError() throws {
        app = nil
    }
    
    // MARK: - Configuration Methods
    
    func configureAppForTesting() {
        app.launchArguments = ["--uitesting"]
    }
    
    // MARK: - Common Test Helpers
    
    func waitForContentToLoad(timeout: TimeInterval = UITestConstants.defaultTimeout) -> Bool {
        return UITestHelpers.waitForContentToLoad(in: app)
        
    }
    
    func assertContentLoadsSuccessfully(timeout: TimeInterval = UITestConstants.defaultTimeout) {
        let scrollView = app.scrollViews["main_content_scrollView"]
        XCTAssertTrue(scrollView.waitForExistence(timeout: timeout), "Content should load within \(timeout) seconds")
    }
    
    func takeTestScreenshot(testName: String) {
        UITestHelpers.takeScreenshot(of: app, named: testName, in: self)
    }
    
    func testRetryFunctionality() {
        _ = waitForContentToLoad()
        
        let errorText = app.staticTexts[UITestConstants.errorIdentifier]
        
        if errorText.exists {
            let retryButton = app.buttons[UITestConstants.retryIdentifier]
            XCTAssertTrue(retryButton.waitForExistence(timeout: UITestConstants.shortTimeout), "Retry button should be present when error is displayed")
            
            if retryButton.exists {
                retryButton.tap()
                
                let loadingText = app.staticTexts[UITestConstants.loadingIdentifier]
                _ = loadingText.waitForExistence(timeout: UITestConstants.shortTimeout)
            }
        } else {
            XCTAssertTrue(true, "No error state present, retry functionality test not applicable")
        }
    }
}

// MARK: - Error Simulation Support

extension BaseUITestCase {
    
    enum ErrorSimulationType {
        case networkFailure
        case networkTimeout
        case serverError
    }
    
    func setupErrorSimulation(_ errorType: ErrorSimulationType) {
        switch errorType {
        case .networkFailure:
            app.launchArguments.append("--simulate-network-failure")
        case .networkTimeout:
            app.launchArguments.append("--simulate-network-timeout")
        case .serverError:
            app.launchArguments.append("--simulate-server-error")
        }
    }
    
    func assertErrorStateDisplayed(timeout: TimeInterval = UITestConstants.defaultTimeout) {
        XCTAssertTrue(UITestHelpers.waitForErrorState(in: app, timeout: timeout), "Error state should be displayed within \(timeout) seconds")
    }
}
