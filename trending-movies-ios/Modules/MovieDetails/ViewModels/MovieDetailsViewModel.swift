//
//  MovieDetailsViewModel.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//

import Foundation

@MainActor
class MovieDetailsViewModel: ObservableObject {
    @Published var error: String? = nil
    @Published var isLoading = false
    @Published var movie: MovieDetailModel? = nil
    @Published var isFavourite: Bool = false
    
    private let usecase = TMDBUsecase()
    private let favouritesService = FavouritesDBService.shared
    
    init() {
        bindUsecase()
    }

    private func bindUsecase() {
        usecase.$error.assign(to: &self.$error)
        usecase.$isLoading.assign(to: &self.$isLoading)
    }
    
    func setMovieDetail(movieData: MovieDetailModel){
        self.movie = movieData
        self.isFavourite = favouritesService.isInFavourites(movieId: movieData.id)
    }
    
    func fetchMovieDetails(id: Int) {
        usecase.getMovieDetails(movieId: id) { [weak self] data in
            guard let self else { return }
            self.movie = data
            self.isFavourite = favouritesService.isInFavourites(movieId: id)
        }
    }
    
    func toggleFavourite() {
        guard let movie else { return }
        
        if isFavourite {
            favouritesService.removeFromFavourites(movieId: movie.id)
            isFavourite = false
        } else {
            favouritesService.addToFavourites(movie: movie)
            isFavourite = true
        }
    }
}
