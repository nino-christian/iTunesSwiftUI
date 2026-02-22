//
//  MockFavoritesViewModel.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

@Observable
final class MockFavoritesViewModel: FavoritesViewModelProtocol {
    var tracks: [Track]

    init(tracksStub: [Track] = []) {
        self.tracks = tracksStub
    }
}
