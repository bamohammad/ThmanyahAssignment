//
//  MockAPIClient.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import Foundation

/// Unified MockAPIClient that serves both UI testing and unit testing needs
final class MockAPIClient: APIClient {
    
    enum MockError: Error, LocalizedError {
        case networkFailure
        case serverError
        case timeout
        
        var errorDescription: String? {
            switch self {
            case .networkFailure:
                return "Network connection failed. Please check your internet connection and try again."
            case .serverError:
                return "Server error occurred. Please try again later."
            case .timeout:
                return "Request timed out. Please check your connection and try again."
            }
        }
    }
    
    enum MockResult {
        case success(Data)
        case failure(Error)
        case useDefaultMockData
    }
    
    // MARK: - Properties
    
    private let launchArguments: [String]
    
    /// For unit testing: allows injecting specific test results
    var testResult: MockResult = .useDefaultMockData
    
    /// For UI testing: enables/disables delays for better test visibility
    var enableUITestingDelays: Bool = false
    
    // MARK: - Initialization
    
    init(launchArguments: [String] = ProcessInfo.processInfo.arguments) {
        self.launchArguments = launchArguments
        
        // Auto-detect if we're in UI testing mode
        self.enableUITestingDelays = launchArguments.contains("--uitesting")
    }
    
    /// Convenience initializer for unit tests
    convenience init(result: MockResult) {
        self.init()
        self.testResult = result
    }
    
    // MARK: - APIClient Implementation
    
    func request<T: Decodable>(_ request: APIRequest) async throws -> T {
        // Handle unit test scenarios first
        switch testResult {
        case .success(let data):
            return try JSONDecoder().decode(T.self, from: data)
        case .failure(let error):
            throw error
        case .useDefaultMockData:
            break // Continue with UI testing logic
        }
        
        // Handle UI testing scenarios
        if enableUITestingDelays || isUITesting {
            try await handleUITestingScenarios()
        }
        
        // Return default mock data based on request path
        switch request.path {
        case "home_sections":
            return try MockData.getHomeSectionsData() as! T
        case "search":
            return try MockData.getSearchData() as! T
        default:
            throw MockError.serverError
        }
    }
    
    // MARK: - Private Helpers
    
    private var isUITesting: Bool {
        return launchArguments.contains("--uitesting") ||
               launchArguments.contains("--simulate-network-failure") ||
               launchArguments.contains("--simulate-server-error") ||
               launchArguments.contains("--simulate-network-timeout") ||
               launchArguments.contains("--simulate-slow-network") ||
               launchArguments.contains("--simulate-intermittent-failure")
    }
    
    private func handleUITestingScenarios() async throws {
        // Check for UI testing launch arguments
        if launchArguments.contains("--simulate-network-failure") {
            throw MockError.networkFailure
        }
        
        if launchArguments.contains("--simulate-server-error") {
            throw MockError.serverError
        }
        
        if launchArguments.contains("--simulate-network-timeout") {
            // Simulate a delay before throwing timeout
            try await Task.sleep(nanoseconds: 5_000_000_000) // 5 seconds
            throw MockError.timeout
        }
        
        if launchArguments.contains("--simulate-slow-network") {
            // Simulate slow network with a delay
            try await Task.sleep(nanoseconds: 3_000_000_000) // 3 seconds
        }
        
        if launchArguments.contains("--simulate-intermittent-failure") {
            // Simulate intermittent failures (50% chance)
            if Bool.random() {
                throw MockError.networkFailure
            }
        }
        
        // For UI testing, add a small delay to ensure loading state is visible
        if enableUITestingDelays {
            try await Task.sleep(nanoseconds: 1_000_000_000) // 1 second
        }
    }
}

// MARK: - Unit Testing Conveniences

extension MockAPIClient {
    /// Quick setup for successful unit tests
    static func successMock() -> MockAPIClient {
        return MockAPIClient(result: .success(MockData.realAPIResponseData))
    }
    
    /// Quick setup for failure unit tests
    static func failureMock(error: Error = NSError(domain: "Test", code: -1)) -> MockAPIClient {
        return MockAPIClient(result: .failure(error))
    }
    
    /// Quick setup for custom data unit tests
    static func customDataMock(data: Data) -> MockAPIClient {
        return MockAPIClient(result: .success(data))
    }
    
    // MARK: - Search-specific convenience methods
    
    /// Quick setup for successful search unit tests
    static func searchSuccessMock() -> MockAPIClient {
        return MockAPIClient(result: .success(MockData.searchAPIResponseData))
    }
    
    /// Quick setup for search failure unit tests
    static func searchFailureMock(error: Error = NSError(domain: "SearchTest", code: -1)) -> MockAPIClient {
        return MockAPIClient(result: .failure(error))
    }
}
