//
//  MockTrackDetailsViewModel.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

@Observable
final class MockTrackDetailsViewModel: TrackDetailsViewModelProtocol {
    var title: String
    var artistName: String
    var artworkURL: URL?
    var genre: String?
    var rating: String?
    var summary: String?
    var collectionName: String?
    var collectionURL: URL?

    init(
        title: String = "The Dark Knight",
        artistName: String = "Christopher Nolan",
        artworkURL: URL? = nil,
        genre: String? = "Action & Adventure",
        rating: String? = "PG-13",
        summary: String? = "Batman raises the stakes in his war on crime.",
        collectionName: String? = "The Dark Knight Trilogy",
        collectionURL: URL? = URL(string: "https://itunes.apple.com")
    ) {
        self.title = title
        self.artistName = artistName
        self.artworkURL = artworkURL
        self.genre = genre
        self.rating = rating
        self.summary = summary
        self.collectionName = collectionName
        self.collectionURL = collectionURL
    }
}
