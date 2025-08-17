//
//  SearchSectionCellViewModel.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 16/08/2025.
//
import Foundation

protocol SearchSectionCellVMProtocol {
    var id: UUID { get }
    var title: String { get }
    var items: [SquareCardCellVMProtocol] { get }
}

struct SearchSectionCellVM: SearchSectionCellVMProtocol {
    var id: UUID
    var title: String
    var items: [any SquareCardCellVMProtocol]

    init(data: SearchSection) {
        id = data.id
        title = data.name
        items = data.content.map { SquareCardCellVM($0) }
    }
}
