//
//  MockSearchViewModel.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

@Observable
final class MockSearchViewModel: SearchViewModelProtocol {
    var searchState: SearchViewModel.SearchViewState
    var searchTerm: String = ""
    var selectedMedia: SearchQuery.MediaType = .all

    init(searchStateStub: SearchViewModel.SearchViewState = .idle) {
        self.searchState = searchStateStub
    }

    func onSearchTermChanged() {}
    func triggerSearch() {}
}
