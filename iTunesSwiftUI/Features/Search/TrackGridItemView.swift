//
//  SearchResultGridItemView.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/20/26.
//

import SwiftUI

struct TrackGridItemView: View {

    let title: String
    let artworkURL: URL?

    var body: some View {
        AsyncImage(url: artworkURL) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
            case .failure:
                Rectangle()
                    .foregroundStyle(.quaternary)
                    .overlay {
                        Image(systemName: "photo")
                            .foregroundStyle(.secondary)
                    }
            case .empty:
                Rectangle()
                    .foregroundStyle(.quaternary)
                    .overlay { ProgressView() }
            @unknown default:
                EmptyView()
            }
        }
        .frame(maxWidth: .infinity)
        .aspectRatio(1, contentMode: .fit)
        .overlay(alignment: .bottomLeading) {
            Text(title)
                .font(.footnote)
                .fontWeight(.medium)
                .lineLimit(2)
                .foregroundStyle(.white)
                .padding(.leading, 6)
                .padding(.bottom, 6)
                .padding(.top, 8)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    LinearGradient(
                        colors: [
                            Color.black.opacity(0.01),
                            Color.black.opacity(0.7)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
        }
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

// MARK: - Preview

#Preview {
    TrackGridItemView(
        title: "The Dark Knight Rises",
        artworkURL: URL(string: "https://is1-ssl.mzstatic.com/image/thumb/Music/v4/01/c5/37/01c53783-b748-9fd1-1bdb-960d6ec5e9d0/cover.jpg/100x100bb.jpg")
    )
    .frame(width: 160)
    .padding()
}
