//
//  FavoritesViewModel.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//

import Foundation
import Combine

@MainActor
final class FavoritesViewModel: ObservableObject {
    @Published var favorites: [MovieDetailModel] = []
    
    private let service = FavouritesDBService.shared
    
    init() {
        fetchFavorites()
    }
    
    func fetchFavorites() {
        favorites = service.getFavourites() ?? []
    }
    
    func removeFromFavorites(movieId: Int) {
        service.removeFromFavourites(movieId: movieId)
        fetchFavorites()
    }
}
