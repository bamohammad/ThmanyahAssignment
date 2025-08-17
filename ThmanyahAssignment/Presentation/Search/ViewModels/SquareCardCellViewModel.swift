//
//  SquareCardCellViewModel.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 16/08/2025.
//
import Foundation

protocol SquareCardCellVMProtocol {
    var title: String { get }
    var avatar : String { get }
    var duration: String { get }
    var createdAt: String { get }
}

struct SquareCardCellVM: SquareCardCellVMProtocol {
    let id: UUID
    let title: String
    let avatar: String
    let duration: String
    let createdAt: String
    
    init(_ data:SearchContentItem) {
        self.id = data.id
        self.title = data.name
        self.avatar = data.avatarUrl
        self.duration = data.duration
        self.createdAt = data.releaseDate
    }
}
