//
//  SearchServiceProtocol.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

/// Inject this protocol into ViewModels — never the concrete `SearchService` directly.
protocol SearchServiceProtocol: Sendable {
    func search(query: SearchQuery) async throws -> [Track]
}
