//
//  MockSearchService.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

final class MockSearchService: SearchServiceProtocol {
    func search(query: SearchQuery) async throws -> [Track] { [] }
}
