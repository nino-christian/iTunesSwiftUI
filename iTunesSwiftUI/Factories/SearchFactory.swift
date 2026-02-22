//
//  SearchFactory.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

@MainActor
final class SearchFactory: SearchFactoryProtocol {
    private let searchService: SearchServiceProtocol

    init(searchService: SearchServiceProtocol) {
        self.searchService = searchService
    }

    // MARK: - Root View

    func makeSearchView() -> some View {
        SearchView(viewModel: SearchViewModel(searchService: searchService))
    }

    // MARK: - Navigation Routing

    @ViewBuilder
    func makeView(for route: SearchRoute) -> some View {
        switch route {
        case .trackDetails(let track):
            TrackDetailsView(viewModel: TrackDetailsViewModel(track: track))
        }
    }

    // MARK: - Modal Routing

    @ViewBuilder
    func makeModalView(for modal: SearchModal) -> some View {
        switch modal {
        case .collectionURL(let url):
            SafariView(url: url)
                .ignoresSafeArea()
        }
    }
}
