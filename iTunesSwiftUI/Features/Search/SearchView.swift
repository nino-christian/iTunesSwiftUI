//
//  SearchView.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/20/26.
//

import SwiftUI

struct SearchView<ViewModel: SearchViewModelProtocol>: View {
    @State private var viewModel: ViewModel
    @Environment(SearchRouter.self) private var router

    init(viewModel: ViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        VStack(spacing: 12) {
            SearchBarView(text: $viewModel.searchTerm)
                .padding(.horizontal)
                .onChange(of: viewModel.searchTerm) {
                    viewModel.onSearchTermChanged()
                }

            Picker("Media Type", selection: $viewModel.selectedMedia) {
                ForEach(SearchQuery.MediaType.allCases, id: \.self) { type in
                    Text(type.displayName).tag(type)
                }
            }
            .pickerStyle(.segmented)
            .onChange(of: viewModel.selectedMedia) {
                viewModel.triggerSearch()
            }
            .padding(.horizontal)

            switch viewModel.searchState {
            case .idle:
                SearchIdleView()

            case .loading:
                SearchLoadingView()

            case .success(let results):
                SearchSuccessView(results: results) { result in
                    router.navigate(to: .trackDetails(result))
                }

            case .failure(let error):
                SearchErrorView(message: error.localizedDescription)
            }
        }
        .padding(.top)
    }
}

// MARK: - Previews

#Preview("Idle") {
    SearchView(viewModel: MockSearchViewModel())
        .environment(SearchRouter())
}

#Preview("Loading") {
    SearchView(viewModel: MockSearchViewModel(searchStateStub: .loading))
        .environment(SearchRouter())
}

#Preview("Success") {
    SearchView(viewModel: MockSearchViewModel(searchStateStub: .success(Track.mockTracks)))
        .environment(SearchRouter())
}

#Preview("Failure") {
    SearchView(viewModel: MockSearchViewModel(searchStateStub: .failure(URLError(.notConnectedToInternet))))
        .environment(SearchRouter())
}
