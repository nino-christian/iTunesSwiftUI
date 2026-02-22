//
//  FavoritesViewModel.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

@Observable
final class FavoritesViewModel: FavoritesViewModelProtocol {

    // MARK: - Properties

    private(set) var tracks: [Track] = []
}
