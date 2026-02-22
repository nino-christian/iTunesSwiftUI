//
//  FavoritesView.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

struct FavoritesView<ViewModel: FavoritesViewModelProtocol>: View {
    @State private var viewModel: ViewModel
    @Environment(FavoritesRouter.self) private var router

    init(viewModel: ViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        Text("Favorites")
    }
}

// MARK: - Preview

#Preview {
    FavoritesView(viewModel: MockFavoritesViewModel())
        .environment(FavoritesRouter())
}
