//
//  HomeView.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                        .padding(.leading, 8)
                    
                    TextField("Search movies...", text: $viewModel.searchField, onCommit: {
                        if !viewModel.searchField.isEmpty {
                            viewModel.search(query: viewModel.searchField)
                        } else {
                            viewModel.fetchTrending()
                        }
                    })
                    .padding(10)
                    
                    if !viewModel.searchField.isEmpty {
                        Button(action: {
                            viewModel.searchField = ""
                            viewModel.fetchTrending()
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.gray)
                        }
                        .padding(.trailing, 8)
                    }
                }
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
                
                ZStack {
                    if viewModel.isLoading {
                        ProgressView("Loading…")
                            .font(.headline)
                            .padding()
                    } else if let movies = viewModel.movies?.results, !movies.isEmpty {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(movies, id: \.id) { movie in
                                    NavigationLink(destination: MovieDetailsView(movieId: movie.id, movieDetails: nil)) {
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
                    } else if let error = viewModel.error {
                        Text("\(error)")
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                            .padding()
                    } else {
                        Text("No data")
                            .foregroundColor(.gray)
                            .padding()
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .navigationTitle("Trending")
            .navigationBarItems(trailing:
                                    NavigationLink(destination: FavoritesView()) {
                HStack{
                    Text("Favorites")
                        .fontWeight(.bold)
                        .foregroundStyle(.red)
                    Image(systemName: "heart.fill")
                        .foregroundColor(.red)
                }
            }
            )
            .onAppear {
                viewModel.fetchTrending()
            }
        }
    }
}
