//
//  AppFactory.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

final class AppFactory {
    private let sessionService: SessionService
    private let searchService: SearchServiceProtocol

    init(
        sessionService: SessionService,
        searchService: SearchServiceProtocol
    ) {
        self.sessionService = sessionService
        self.searchService = searchService
    }

    func makeAuthFactory() -> AuthFactory {
        AuthFactory(session: sessionService)
    }

    func makeDashboardFactory() -> DashboardFactory {
        DashboardFactory(
            search: SearchFactory(searchService: searchService),
            favorites: FavoritesFactory()
        )
    }
}
