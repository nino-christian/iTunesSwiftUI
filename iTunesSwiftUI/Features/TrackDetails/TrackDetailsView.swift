//
//  TrackDetailsView.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

struct TrackDetailsView<ViewModel: TrackDetailsViewModelProtocol>: View {
    @State private var viewModel: ViewModel
    
    @Environment(SearchRouter.self) private var router

    init(viewModel: ViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                artworkSection(artworkURL: viewModel.artworkURL)

                infoSection(
                    title: viewModel.title,
                    artist: viewModel.artistName,
                    genre: viewModel.genre,
                    rating: viewModel.rating
                )

                if let summary = viewModel.summary {
                    summarySection(text: summary)
                }

                if viewModel.collectionName != nil {
                    collectionSection()
                }
            }
        }
        .coordinateSpace(name: "scroll")
        .ignoresSafeArea(edges: .top)
        .navigationTitle(viewModel.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Subviews

private extension TrackDetailsView {
    func artworkSection(artworkURL: URL?) -> some View {
        GeometryReader { geo in
            let offset = geo.frame(in: .named("scroll")).minY
            let height = max(geo.size.height, geo.size.height + offset)

            ZStack(alignment: .bottomLeading) {
                AsyncImage(url: artworkURL) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .blur(radius: 6)
                    case .failure, .empty:
                        Rectangle()
                            .foregroundStyle(.quaternary)
                            .overlay {
                                Image(systemName: "photo")
                                    .font(.largeTitle)
                                    .foregroundStyle(.secondary)
                            }
                    @unknown default:
                        EmptyView()
                    }
                }
                .frame(width: geo.size.width, height: height)
                .clipped()

                AsyncImage(url: artworkURL) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure, .empty:
                        Rectangle()
                            .foregroundStyle(.quaternary)
                            .overlay {
                                Image(systemName: "photo")
                                    .font(.largeTitle)
                                    .foregroundStyle(.secondary)
                            }
                    @unknown default:
                        EmptyView()
                    }
                }
                .background(.secondary)
                .frame(width: 185, height: 250)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.leading)
                .padding(.bottom)
            }
            .offset(y: offset > 0 ? -offset : 0)
        }
        .frame(height: 500)
    }

    func infoSection(
        title: String,
        artist: String,
        genre: String?,
        rating: String?
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.title2.bold())

            Text(artist)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if genre != nil || rating != nil {
                HStack(spacing: 8) {
                    if let genre {
                        badge(text: genre)
                    }
                    if let rating {
                        badge(text: rating)
                    }
                }
                .padding(.top, 4)
            }
        }
        .padding(.horizontal)
    }

    func badge(text: String) -> some View {
        Text(text)
            .font(.caption.weight(.medium))
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(Color(.systemGray5))
            .clipShape(Capsule())
    }

    func summarySection(text: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Summary")
                .font(.headline)

            Text(text)
                .font(.body)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal)
    }

    func collectionSection() -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Collection")
                .font(.headline)
                .padding(.horizontal)

            Button {
                if let url = viewModel.collectionURL {
                    router.presentSheet(.collectionURL(url))
                }
            } label: {
                HStack {
                    Image(systemName: "square.stack")
                        .foregroundStyle(.secondary)

                    Text(viewModel.collectionName ?? "")
                        .font(.subheadline)
                        .foregroundStyle(.primary)

                    Spacer()

                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
                .padding()
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(.plain)
            .padding(.horizontal)
            .disabled(viewModel.collectionURL == nil)
        }
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        TrackDetailsView(viewModel: MockTrackDetailsViewModel())
    }
    .environment(SearchRouter())
}
