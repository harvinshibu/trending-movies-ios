//
//  FavoritesView.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//


import SwiftUI

struct FavoritesView: View {
    @StateObject private var viewModel = FavoritesViewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            if viewModel.favorites.isEmpty {
                VStack(spacing: 20) {
                    Image(systemName: "heart.slash")
                        .font(.system(size: 50))
                        .foregroundColor(.gray)
                    Text("No favorites yet")
                        .font(.headline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                LazyVStack(spacing: 16) {
                    ForEach(viewModel.favorites, id: \.id) { movie in
                        NavigationLink(destination: MovieDetailsView(movieId: movie.id, movieDetails: movie)) {
                            MovieCardView(
                                imageUrl: movie.posterPath ?? "",
                                title: movie.title ?? "",
                                rating: movie.voteAverage ?? 0.0,
                                voteCount: movie.voteCount ?? 0,
                                popularity: movie.popularity ?? 0.0
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Favorites")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            viewModel.fetchFavorites()
        }
    }
}
