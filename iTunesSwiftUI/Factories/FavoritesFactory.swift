//
//  FavoritesFactory.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

@MainActor
final class FavoritesFactory: FavoritesFactoryProtocol {
    func makeFavoritesView() -> some View {
        FavoritesView(viewModel: FavoritesViewModel())
    }

    @ViewBuilder
    func makeView(for route: FavoritesRoute) -> some View {
        switch route {
        case .trackDetails(let track):
            TrackDetailsView(viewModel: TrackDetailsViewModel(track: track))
        }
    }

    // MARK: - Modal Routing

    @ViewBuilder
    func makeModalView(for modal: FavoritesModal) -> some View {
        switch modal {
        case .collectionURL(let url):
            SafariView(url: url)
                .ignoresSafeArea()
        }
    }
}
