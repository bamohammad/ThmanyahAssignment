//
//  ErrorHandlingUITests.swift
//  ThmanyahAssignmentUITests
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import XCTest

final class ErrorHandlingUITests: BaseUITestCase {
    // MARK: - Configuration Override

    override func configureAppForTesting() {
        // Base configuration - individual tests will add their specific arguments
        super.configureAppForTesting()
    }

    // MARK: - Helper Methods

    private func launchAppWithErrorSimulation(_ errorType: ErrorSimulationType) {
        setupErrorSimulation(errorType)
        app.launch()
    }

    // MARK: - Network Error Tests

    func testNetworkFailureDisplay() throws {
        launchAppWithErrorSimulation(.networkFailure)
        assertErrorStateDisplayed()
    }

    func testNetworkErrorRetryButton() throws {
        launchAppWithErrorSimulation(.networkFailure)
        testRetryFunctionality()
    }

    func testNetworkErrorIconDisplay() throws {
        launchAppWithErrorSimulation(.networkFailure)

        let errorIcon = UITestHelpers.findImages(app: app, containing: "network_error_icon")

        XCTAssertTrue(errorIcon.firstMatch.waitForExistence(timeout: UITestConstants.defaultTimeout), "Error icon should be displayed on network failure")
    }

    // MARK: - Timeout Error Tests

    func testNetworkTimeoutDisplay() throws {
        launchAppWithErrorSimulation(.networkTimeout)
        assertErrorStateDisplayed(timeout: UITestConstants.longTimeout)
    }

    func testTimeoutErrorRetryFunctionality() throws {
        launchAppWithErrorSimulation(.networkTimeout)
        testRetryFunctionality()
    }

    // MARK: - Server Error Tests

    func testServerErrorDisplay() throws {
        launchAppWithErrorSimulation(.serverError)
        assertErrorStateDisplayed()
    }

    func testServerErrorRetryButton() throws {
        launchAppWithErrorSimulation(.serverError)
        testRetryFunctionality()
    }

    // MARK: - Error Recovery Tests

    func testErrorRecoveryAfterRetry() throws {
        launchAppWithErrorSimulation(.networkFailure)
        assertErrorStateDisplayed()

        // Test retry functionality
        testRetryFunctionality()

        // Note: In a real scenario, you might simulate network recovery
        // and verify that content loads successfully after retry
        takeTestScreenshot(testName: "ErrorRecoveryAttempt")
    }

    func testMultipleRetryAttempts() throws {
        launchAppWithErrorSimulation(.networkFailure)
        assertErrorStateDisplayed()

        // Test multiple retry attempts
        for attempt in 1 ... 3 {
            let retryButton = app.buttons[UITestConstants.retryIdentifier]
            if retryButton.exists {
                retryButton.tap()

                // Use helper to wait for loading state with proper timeout
                _ = UITestHelpers.waitForLoadingToComplete(in: app, timeout: UITestConstants.shortTimeout)

                Thread.sleep(forTimeInterval: 1)
                takeTestScreenshot(testName: "RetryAttempt\(attempt)")
            }
        }
    }

    // MARK: - Error State UI Tests

    func testErrorStateUIElements() throws {
        launchAppWithErrorSimulation(.networkFailure)
        assertErrorStateDisplayed()

        // Verify all expected error UI elements are present
        let retryButton = app.buttons[UITestConstants.retryIdentifier]
        XCTAssertTrue(retryButton.exists, "Retry button should be present in error state")

        let errorMessage = app.staticTexts[UITestConstants.errorIdentifier]
        XCTAssertTrue(errorMessage.exists, "Error message should be present")

        // Test accessibility of error elements
        XCTAssertTrue(retryButton.waitForHittable(timeout: UITestConstants.defaultTimeout), "Retry button should be tappable")
        XCTAssertFalse(errorMessage.label.isEmpty, "Error message should have text")
    }

    // MARK: - Performance During Error States

    func testErrorStatePerformance() throws {
        measure(metrics: [XCTCPUMetric(), XCTMemoryMetric()]) {
            launchAppWithErrorSimulation(.networkFailure)
            assertErrorStateDisplayed(timeout: UITestConstants.shortTimeout)

            // Test retry performance
            let retryButton = app.buttons[UITestConstants.retryIdentifier]
            if retryButton.exists {
                retryButton.tap()
            }
        }
    }
}
