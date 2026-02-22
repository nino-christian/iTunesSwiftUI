//
//  SearchViewModel.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/20/26.
//

import Foundation

@Observable
final class SearchViewModel: SearchViewModelProtocol {

    // MARK: - State Machine

    enum SearchViewState {
        case idle
        case loading
        case success([Track])
        case failure(Error)
    }

    // MARK: - Properties

    private(set) var searchState: SearchViewState = .idle
    var searchTerm: String = ""
    var selectedMedia: SearchQuery.MediaType = .all

    private let searchService: SearchServiceProtocol
    private var debounceTask: Task<Void, Never>?
    private var searchTask: Task<Void, Never>?

    // MARK: - Init

    init(searchService: SearchServiceProtocol) {
        self.searchService = searchService
    }
}

// MARK: - Public Methods

extension SearchViewModel {
    func onSearchTermChanged() {
        debounceTask?.cancel()
        debounceTask = Task {
            try? await Task.sleep(for: .milliseconds(500))
            guard !Task.isCancelled else { return }
            triggerSearch()
        }
    }

    func triggerSearch() {
        guard !searchTerm.trimmingCharacters(in: .whitespaces).isEmpty else {
            searchState = .idle
            return
        }

        searchTask?.cancel()
        searchTask = Task {
            guard !Task.isCancelled else { return }

            searchState = .loading

            let query = SearchQuery(
                term: searchTerm,
                country: .us,
                media: selectedMedia
            )

            guard !Task.isCancelled else { return }

            do {
                let results = try await searchService.search(query: query)
                guard !Task.isCancelled else { return }
                searchState = .success(results)
            } catch is CancellationError {
                return
            } catch {
                guard !Task.isCancelled else { return }
                searchState = .failure(error)
            }
        }
    }
}
