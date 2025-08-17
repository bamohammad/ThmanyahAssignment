//
//  ThmanyahAssignmentUITestsLaunchTests.swift
//  ThmanyahAssignmentUITests
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import XCTest

final class ThmanyahAssignmentUITestsLaunchTests: BaseUITestCase {

    override class var runsForEachTargetApplicationUIConfiguration: Bool {
        true
    }

    override func setUpWithError() throws {
        continueAfterFailure = true
        // Initialize app but don't launch automatically for launch tests
        app = XCUIApplication()
        configureAppForTesting()
        // Note: Intentionally not calling app.launch() here - each test controls launch timing
    }

    // MARK: - Basic Launch Tests
    
    @MainActor
    func testLaunch() throws {
        app.launch()

        takeTestScreenshot(testName: "Launch Screen")
    }
    
    // MARK: - Launch State Tests
    
    func testLaunchInPortraitOrientation() throws {
        XCUIDevice.shared.orientation = .portrait
        app.launch()
        
        XCTAssertTrue(app.exists, "App should launch successfully in portrait orientation")
        assertContentLoadsSuccessfully()
        
        takeTestScreenshot(testName: "Launch Portrait")
    }
    
    func testLaunchInLandscapeOrientation() throws {
        XCUIDevice.shared.orientation = .landscapeLeft
        app.launch()
        
        XCTAssertTrue(app.exists, "App should launch successfully in landscape orientation")
        assertContentLoadsSuccessfully()
        
        takeTestScreenshot(testName: "Launch Landscape")
    }
    
    
    // MARK: - Launch with Background State
    
    func testLaunchFromBackground() throws {
        app.launch()
        assertContentLoadsSuccessfully()
        
        XCUIDevice.shared.press(.home)
        Thread.sleep(forTimeInterval: 1)
        app.activate()
        
        XCTAssertTrue(app.exists, "App should be responsive after background/foreground cycle")
        takeTestScreenshot(testName: "Launch from Background")
    }
}
