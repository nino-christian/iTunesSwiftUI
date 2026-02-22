//
//  SearchLoadingView.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

struct SearchLoadingView: View {

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(0..<10, id: \.self) { _ in
                    ShimmerGridItemView()
                }
            }
            .padding(.horizontal)
        }
        .allowsHitTesting(false)
    }
}

// MARK: - Shimmer Item

private struct ShimmerGridItemView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.secondary.opacity(0.3))
                .aspectRatio(1, contentMode: .fit)
        }
        .shimmering()
    }
}
