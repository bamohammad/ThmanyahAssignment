//
//  MockGetHomeUseCase.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 19/06/2025.
//


import Foundation
@testable import ThmanyahAssignment

final class MockGetHomeUseCase: GetHomeSectionsUseCase {
    var stubbedPages: [Int: HomeSectionsList] = [:]
    var error: Error?
    var delayPages: Set<Int> = []
    private(set) var recordedRequests: [Int] = []

    func execute(page: Int) async throws -> HomeSectionsList {
        recordedRequests.append(page)
        if let error { throw error }
        if delayPages.contains(page) { try? await Task.sleep(nanoseconds: 300_000_000) }
        guard let res = stubbedPages[page] else {
            throw NSError(domain: "NoStub", code: page)
        }
        return res
    }
}
