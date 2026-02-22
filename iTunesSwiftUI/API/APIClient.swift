//
//  APIClient.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/20/26.
//

import Foundation

final class APIClient {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    // MARK: - Helpers

    private func urlRequest(for endpoint: Endpoint) throws -> URLRequest {
        var components = URLComponents(url: endpoint.url, resolvingAgainstBaseURL: false)!

        if !endpoint.parameters.isEmpty {
            components.queryItems = endpoint.parameters.map {
                URLQueryItem(name: $0.key, value: $0.value)
            }
        }

        guard let url = components.url else { throw APIError.invalidURL }

        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        return request
    }

    private func decodeModel<T: Decodable>(_ data: Data) throws -> T {
        try JSONDecoder().decode(T.self, from: data)
    }
}

// MARK: - APIClientProtocol

extension APIClient: APIClientProtocol {
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        let urlRequest = try urlRequest(for: endpoint)
        let (data, response) = try await session.data(for: urlRequest)

        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw APIError.invalidResponse
        }

        return try decodeModel(data)
    }
}

// MARK: - APIError

enum APIError: Error {
    case invalidURL
    case invalidResponse
}
