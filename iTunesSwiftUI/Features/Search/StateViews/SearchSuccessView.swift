//
//  SearchSuccessView.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/22/26.
//

import SwiftUI

struct SearchSuccessView: View {

    let results: [Track]
    let onTap: (Track) -> Void

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(results) { result in
                    TrackGridItemView(
                        title: result.title,
                        artworkURL: result.artworkURL
                    )
                    .onTapGesture { onTap(result) }
                }
            }
            .padding(.horizontal)
        }
    }
}
