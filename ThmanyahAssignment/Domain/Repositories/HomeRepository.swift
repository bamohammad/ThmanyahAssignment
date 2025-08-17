//
//  HomeRepository.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import Foundation

protocol HomeRepository {
    func fetchHomeSections(page: Int) async throws -> HomeSectionsList
}
