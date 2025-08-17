//
//  AppDIContainer.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import CoreData
import Foundation
import SwiftData

@MainActor
final class DIContainer {
    static let shared = DIContainer()
    private init() {}

    private var factories: [ObjectIdentifier: () -> Any] = [:]

    func register<Service>(
        _ type: Service.Type = Service.self,
        factory: @escaping () -> Service
    ) {
        factories[ObjectIdentifier(type)] = factory
    }

    func resolve<Service>(_ type: Service.Type = Service.self) -> Service {
        guard let service = factories[ObjectIdentifier(type)]?() as? Service else {
            fatalError("No registration for \(type)")
        }
        return service
    }

    func reset() {
        factories.removeAll()
    }
}

extension DIContainer {
    func registerNetworking() {
        register(APIClient.self) {
            DefaultAPIClient()
        }
    }
}

extension DIContainer {
    func registerAPIs() {
        // Check for UI testing launch arguments to use mock client
        let launchArguments = ProcessInfo.processInfo.arguments
        let isUITesting = launchArguments.contains("--uitesting")
        
        register(APIClient.self) {
            if isUITesting {
                return MockAPIClient(launchArguments: launchArguments)
            } else {
                return DefaultAPIClient()
            }
        }

        register(HomeAPI.self) { [unowned self] in
            DefaultHomeAPI(client: self.resolve(APIClient.self))
        }
        
        register(SearchAPI.self) { [unowned self] in
            DefaultSearchAPI(client: self.resolve(APIClient.self))
        }
    }

    func registerRepositories() {
        // Home Sections Repository
        register(HomeRepository.self) { [unowned self] in
            DefaultHomeRepository(api: self.resolve(HomeAPI.self))
        }
        
        // Search Repository
        register(SearchRepository.self) { [unowned self] in
            DefaultSearchRepository(api: self.resolve(SearchAPI.self))
        }
    }

    func registerUseCases() {
        // Home Sections Use Case
        register(GetHomeSectionsUseCase.self) { [unowned self] in
            DefaultGetHomeSectionsUseCase(repository: self.resolve(HomeRepository.self))
        }
        
        // Search Use Case
        register(SearchUseCase.self) { [unowned self] in
            DefaultSearchUseCase(repository: self.resolve(SearchRepository.self))
        }
    }
}
