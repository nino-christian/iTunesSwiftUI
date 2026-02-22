//
//  SearchViewModelProtocol.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

@MainActor
protocol SearchViewModelProtocol: Observable {
    var searchState: SearchViewModel.SearchViewState { get }
    var searchTerm: String { get set }
    var selectedMedia: SearchQuery.MediaType { get set }

    func onSearchTermChanged()
    func triggerSearch()
}
