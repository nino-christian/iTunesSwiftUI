//
//  FavoritesFactoryProtocol.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

@MainActor
protocol FavoritesFactoryProtocol: AnyObject {
    associatedtype FavoritesViewType: View
    associatedtype FavoritesRouteViewType: View
    associatedtype FavoritesModalViewType: View

    func makeFavoritesView() -> FavoritesViewType

    @ViewBuilder
    func makeView(for route: FavoritesRoute) -> FavoritesRouteViewType

    @ViewBuilder
    func makeModalView(for modal: FavoritesModal) -> FavoritesModalViewType
}
