//
//  SearchService.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

final class SearchService: SearchServiceProtocol {
    private let client: APIClientProtocol
    private let config: SearchServiceConfig

    init(
        client: APIClientProtocol,
        config: SearchServiceConfig = .default
    ) {
        self.client = client
        self.config = config
    }

    // MARK: - Public Methods

    func search(query: SearchQuery) async throws -> [Track] {
        let endpoint = Endpoint(
            url: config.baseURL,
            method: .get,
            parameters: [
                "term":    query.term,
                "country": query.country.rawValue,
                "media":   query.media.rawValue,
                "limit":   "\(config.limit)"
            ]
        )

        let response: APIResponse<Track> = try await client.request(endpoint)
        return response.results
    }
}
