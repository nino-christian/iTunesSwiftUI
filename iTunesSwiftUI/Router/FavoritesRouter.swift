//
//  FavoritesRouter.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

// MARK: - Route

enum FavoritesRoute: AppRoute {
    case trackDetails(Track)
}

// MARK: - Modal

enum FavoritesModal: AppRoute {
    case collectionURL(URL)
}

// MARK: - Router

@Observable
final class FavoritesRouter: Router {
    typealias Route = FavoritesRoute
    typealias Modal = FavoritesModal

    var path = NavigationPath()
    var activeSheet: FavoritesModal?
    var activeFullScreenCover: FavoritesModal?
}
