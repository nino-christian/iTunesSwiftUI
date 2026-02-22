//
//  Track.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/20/26.
//

import Foundation

struct Track: Decodable, Identifiable, Hashable, Sendable {

    // MARK: - Common

    let wrapperType: String
    let kind: String?
    let artistName: String
    let releaseDate: String?
    let primaryGenreName: String?
    let country: String?
    let currency: String?
    let previewUrl: String?

    // MARK: - Artwork

    let artworkUrl30: String?
    let artworkUrl60: String?
    let artworkUrl100: String?
    let artworkUrl600: String?

    // MARK: - Track (movies, podcasts)

    let trackId: Int?
    let trackName: String?
    let trackViewUrl: String?
    let trackPrice: Double?
    let trackHdPrice: Double?
    let trackRentalPrice: Double?
    let trackHdRentalPrice: Double?
    let trackTimeMillis: Int?
    let contentAdvisoryRating: String?
    let shortDescription: String?
    let longDescription: String?

    // MARK: - Collection (audiobooks, podcasts)

    let collectionId: Int?
    let collectionName: String?
    let collectionViewUrl: String?
    let collectionPrice: Double?
    let trackCount: Int?
    let description: String?
    let copyright: String?
}

// MARK: - Computed

extension Track {
    var id: Int { trackId ?? collectionId ?? 0 }

    var title: String { trackName ?? collectionName ?? "" }

    var artworkURL: URL? {
        let raw = artworkUrl100 ?? artworkUrl60 ?? artworkUrl600
        return raw.flatMap { URL(string: $0) }
    }

    var viewURL: URL? {
        let raw = trackViewUrl ?? collectionViewUrl
        return raw.flatMap { URL(string: $0) }
    }

    var summary: String? { longDescription ?? shortDescription ?? description }
}
