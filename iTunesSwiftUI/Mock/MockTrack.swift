//
//  MockTrack.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

extension Track {

    init(
        id: Int,
        title: String,
        artistName: String = "Mock Artist",
        artworkUrl100: String? = nil
    ) {
        self.wrapperType = "track"
        self.kind = "feature-movie"
        self.artistName = artistName
        self.releaseDate = nil
        self.primaryGenreName = nil
        self.country = nil
        self.currency = nil
        self.previewUrl = nil
        self.artworkUrl30 = nil
        self.artworkUrl60 = nil
        self.artworkUrl100 = artworkUrl100
        self.artworkUrl600 = nil
        self.trackId = id
        self.trackName = title
        self.trackViewUrl = nil
        self.trackPrice = nil
        self.trackHdPrice = nil
        self.trackRentalPrice = nil
        self.trackHdRentalPrice = nil
        self.trackTimeMillis = nil
        self.contentAdvisoryRating = nil
        self.shortDescription = nil
        self.longDescription = nil
        self.collectionId = nil
        self.collectionName = nil
        self.collectionViewUrl = nil
        self.collectionPrice = nil
        self.trackCount = nil
        self.description = nil
        self.copyright = nil
    }

    static let mockTracks: [Track] = [
        Track(id: 1, title: "Batman Begins",  artistName: "Christopher Nolan"),
        Track(id: 2, title: "The Dark Knight", artistName: "Christopher Nolan"),
        Track(id: 3, title: "Inception",       artistName: "Christopher Nolan"),
        Track(id: 4, title: "Interstellar",    artistName: "Christopher Nolan"),
        Track(id: 5, title: "The Prestige",    artistName: "Christopher Nolan"),
        Track(id: 6, title: "Dunkirk",         artistName: "Christopher Nolan")
    ]
}
