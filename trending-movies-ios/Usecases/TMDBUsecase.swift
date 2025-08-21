//
//  TMDBUsecase.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//

import Foundation

final class TMDBUsecase: ObservableObject {
    @Published var error: String? = nil
    @Published var isLoading: Bool = false
    @Published var movies: MovieListModel? = nil
    @Published var searchMovies: MovieListModel? = nil
    
    /// Fetch Trending Movies
    func getTrending(mediaType: MediaType, timeWindow: TimeWindow) {
        Task { @MainActor in
            self.isLoading = true
            error = nil
        }
        
        let url = AppUrls.trending(mediaType: mediaType, timeWindow: timeWindow)
        
        APIManager.shared.get(urlString: url, responseType: MovieListModel.self) { result in
            switch result {
            case .success(let data):
                Task { @MainActor in
                    self.movies = data
                    self.isLoading = false
                }
            case .failure:
                Task { @MainActor in
                    self.error = "Failed to load trending"
                    self.isLoading = false
                }
            }
        }
    }
    
    /// Search for movies
    func search(mediaType: MediaType, query: String) {
        let url = AppUrls.search(mediaType: mediaType, query: query)
        
        APIManager.shared.get(urlString: url, responseType: MovieListModel.self) { result in
            switch result {
            case .success(let data):
                Task { @MainActor in
                    self.movies = data
                    self.isLoading = false
                }
            case .failure:
                Task { @MainActor in
                    self.error = "Search failed"
                    self.isLoading = false
                }
            }
        }
    }
    
    /// Get details for a specific movie
    func getMovieDetails(movieId: Int, completion: @escaping (MovieDetailModel?) -> Void) {
        Task { @MainActor in
            self.isLoading = true
            error = nil
        }
        
        let url = AppUrls.movieDetails(movieId: movieId)
        
        APIManager.shared.get(urlString: url, responseType: MovieDetailModel.self) { result in
            switch result {
            case .success(let data):
                Task { @MainActor in
                    self.isLoading = false
                    completion(data)
                }
            case .failure:
                Task { @MainActor in
                    self.error = "Failed to load trending"
                    self.isLoading = false
                    completion(nil)
                }
            }
        }
    }
}
