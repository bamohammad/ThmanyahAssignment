//
//  DefaultHomeRepository.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import Foundation

final class DefaultHomeRepository: HomeRepository {
    private let api: HomeAPI

    init(api: HomeAPI) {
        self.api = api
    }

    func fetchHomeSections(page: Int) async throws -> HomeSectionsList {
        let dto = try await api.fetchHomeSections(page: page)
        return dto.toDomain()
    }
}
