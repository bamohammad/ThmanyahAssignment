//
//  MockHomeAPI.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 18/06/2025.
//
@testable import ThmanyahAssignment

final class MockHomeAPI: HomeAPI {
    
    // MARK: - Config
    var result: Result<HomeSectionsListDTO, Error> = .success(
        HomeSectionsListDTO(
            sections: [],
            pagination: PaginationDTO(
                nextPage: nil,
                totalPages: 0
            )
        )
    )
    var artificialDelay: UInt64 = 0 

    // MARK: - Spy
    private(set) var recordedRequests: [Int] = []

    func fetchHomeSections(page: Int) async throws -> HomeSectionsListDTO {
        recordedRequests.append(page)
        if artificialDelay > 0 {
            try await Task.sleep(nanoseconds: artificialDelay)
        }
        return try result.get()
    }

    func reset() {
        recordedRequests = []
        artificialDelay = 0
        result = .success(
            HomeSectionsListDTO(
                sections: [],
                pagination: PaginationDTO(
                    nextPage: nil,
                    totalPages: 0
                )
            )
        )
    }
}
