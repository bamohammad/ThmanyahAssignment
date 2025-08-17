//
//  GetHomeSectionsUseCase.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import Foundation

protocol GetHomeSectionsUseCase {
    func execute(page: Int) async throws -> HomeSectionsList
}

final class DefaultGetHomeSectionsUseCase: GetHomeSectionsUseCase {
    private let repository: HomeRepository

    init(repository: HomeRepository) {
        self.repository = repository
    }

    func execute(page: Int) async throws -> HomeSectionsList {
        return try await repository.fetchHomeSections(page: page)
    }
}
