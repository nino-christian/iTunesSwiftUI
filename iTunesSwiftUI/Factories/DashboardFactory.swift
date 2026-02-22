//
//  DashboardFactory.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

@MainActor
final class DashboardFactory: DashboardFactoryProtocol {
    let search: SearchFactory
    let favorites: FavoritesFactory

    init(search: SearchFactory, favorites: FavoritesFactory) {
        self.search = search
        self.favorites = favorites
    }
    
    func makeSearchCoordinator() -> SearchCoordinator<SearchFactory> {
        SearchCoordinator(factory: search)
    }

    func makeFavoritesCoordinator() -> FavoritesCoordinator<FavoritesFactory> {
        FavoritesCoordinator(factory: favorites)
    }
}
