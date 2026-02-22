//
//  SearchRouter.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

// MARK: - Route

enum SearchRoute: AppRoute {
    case trackDetails(Track)
}

// MARK: - Modal

enum SearchModal: AppRoute {
    case collectionURL(URL)
}

// MARK: - Router

@Observable
final class SearchRouter: Router {
    typealias Route = SearchRoute
    typealias Modal = SearchModal

    var path = NavigationPath()
    var activeSheet: SearchModal?
    var activeFullScreenCover: SearchModal?
}
