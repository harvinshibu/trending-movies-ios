//
//  TMDBListingViewModel.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//

import SwiftUI

final class HomeViewModel: ObservableObject {
    @Published var error: String? = nil
    @Published var isLoading = false
    @Published var movies: MovieListModel? = nil
    @Published var searchField: String = ""

    private let usecase = TMDBUsecase()

    init() {
        bindUsecase()
    }

    private func bindUsecase() {
        usecase.$error.assign(to: &self.$error)
        usecase.$isLoading.assign(to: &self.$isLoading)
        usecase.$movies.assign(to: &self.$movies)
    }

    /// Fetch trending movies/tv/all
    func fetchTrending(mediaType: MediaType = MediaType.movie, timeWindow: TimeWindow = TimeWindow.week) {
        usecase.getTrending(mediaType: mediaType, timeWindow: timeWindow)
    }

    /// Perform a search (movie, tv, multi)
    func search(mediaType: MediaType = MediaType.movie, query: String) {
        usecase.search(mediaType: mediaType, query: query)
    }
}
