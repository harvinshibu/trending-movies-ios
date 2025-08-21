//
//  MovieDetailsView.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//

import SwiftUI

struct MovieDetailsView: View {
    @ObservedObject var viewModel = MovieDetailsViewModel()
    let movieId: Int
    let movieDetails: MovieDetailModel?
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        VStack {
            if viewModel.isLoading {
                ProgressView("Loading...")
                    .padding()
            } else if let movie = viewModel.movie {
                MovieDetailsSubView(movie: movie)
            } else if let error = viewModel.error {
                Text("Error: \(error)")
                    .foregroundColor(.red)
                    .padding()
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarItems(
            leading: Button(action: {
                presentationMode.wrappedValue.dismiss()
            }) {
                HStack {
                    Image(systemName: "chevron.left")
                    Text("Back")
                }
            },
            trailing: Button(action: {
                viewModel.toggleFavourite()
            }) {
                Image(systemName: viewModel.isFavourite ? "heart.fill" : "heart")
                    .foregroundColor(viewModel.isFavourite ? .red : .primary)
                    .imageScale(.large)
            }
        )
        .onAppear {
            if let mDetails = movieDetails{
                viewModel.setMovieDetail(movieData: mDetails)
            } else{
                viewModel.fetchMovieDetails(id: movieId)
            }
        }
    }
}
