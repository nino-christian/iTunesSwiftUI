//
//  SearchQuery.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/20/26.
//

import Foundation

struct SearchQuery {
    let term: String
    let country: Country
    let media: MediaType

    // MARK: - Country

    enum Country: String, CaseIterable {
        case us = "us"
        case gb = "gb"
        case au = "au"
        case ca = "ca"
        case jp = "jp"
        case de = "de"
        case fr = "fr"
        case ph = "ph"

        var displayName: String {
            switch self {
            case .us: "United States"
            case .gb: "United Kingdom"
            case .au: "Australia"
            case .ca: "Canada"
            case .jp: "Japan"
            case .de: "Germany"
            case .fr: "France"
            case .ph: "Philippines"
            }
        }
    }

    // MARK: - MediaType

    enum MediaType: String, CaseIterable {
        case movie = "movie"
        case podcast = "podcast"
        case audiobook = "audiobook"
        case all = "all"

        var displayName: String {
            switch self {
            case .movie:     "Movie"
            case .podcast:   "Podcast"
            case .audiobook: "Audiobook"
            case .all:       "All"
            }
        }
    }
}
