//
//  FavoritesViewModelProtocol.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

@MainActor
protocol FavoritesViewModelProtocol: Observable {
    var tracks: [Track] { get }
}
