//
//  TrackDetailsViewModelProtocol.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

@MainActor
protocol TrackDetailsViewModelProtocol: Observable {
    var title: String { get }
    var artistName: String { get }
    var artworkURL: URL? { get }
    var genre: String? { get }
    var rating: String? { get }
    var summary: String? { get }
    var collectionName: String? { get }
    var collectionURL: URL? { get }
}
