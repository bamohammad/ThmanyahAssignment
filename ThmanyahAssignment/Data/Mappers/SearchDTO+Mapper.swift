//
//  SearchDTO+Mapper.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 15/08/2025.
//

import Foundation

extension SearchResultDTO {
    func toDomain() -> SearchResult {
        return SearchResult(sections: sections.map { $0.toDomain() })
    }
}

extension SearchSectionDTO {
    func toDomain() -> SearchSection {
        return SearchSection(
            name: name,
            type: type,
            contentType: contentType,
            order: order,
            content: content.map { $0.toDomain() }
        )
    }
}

extension SearchContentItemDTO {
    func toDomain() -> SearchContentItem {
        return SearchContentItem(
            podcastId: podcastId,
            name: name,
            description: description,
            avatarUrl: avatarUrl,
            episodeCount: Int(episodeCount) ?? 0,
            duration: Utilities.formatDuration(Int(duration) ?? 0),
            language: language,
            priority: priority,
            popularityScore: popularityScore,
            score: score
        )
    }
}
