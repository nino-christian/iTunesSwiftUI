//
//  TrackDetailsViewModel.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import Foundation

@Observable
final class TrackDetailsViewModel: TrackDetailsViewModelProtocol {

    // MARK: - Properties

    private let track: Track

    // MARK: - Init

    init(track: Track) {
        self.track = track
    }
}

// MARK: - Computed Properties

extension TrackDetailsViewModel {
    var title: String { track.title }
    var artistName: String { track.artistName }
    var artworkURL: URL? { track.artworkURL }
    var genre: String? { track.primaryGenreName }
    var rating: String? { track.contentAdvisoryRating }
    var summary: String? { track.summary }
    var collectionName: String? { track.collectionName }
    var collectionURL: URL? { track.collectionViewUrl.flatMap { URL(string: $0) } }
}
