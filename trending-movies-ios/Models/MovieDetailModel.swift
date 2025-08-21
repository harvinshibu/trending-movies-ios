//
//  MovieDetailModel.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//

import Foundation

// MARK: - MovieDetailModel
struct MovieDetailModel: Codable {
    let backdropPath: String?
    let budget: Int?
    let genres: [Genre]?
    let id: Int
    let imdbID: String?
    let originCountry: [String]?
    let originalLanguage: String?
    let originalTitle: String?
    let overview: String?
    let popularity: Double?
    let posterPath: String?
    let releaseDate: String?
    let revenue: Int?
    let runtime: Int?
    let status: String?
    let tagline: String?
    let title: String?
    let voteAverage: Double?
    let voteCount: Int?

    enum CodingKeys: String, CodingKey {
        case backdropPath     = "backdrop_path"
        case budget
        case genres
        case id
        case imdbID           = "imdb_id"
        case originCountry    = "origin_country"
        case originalLanguage = "original_language"
        case originalTitle    = "original_title"
        case overview
        case popularity
        case posterPath       = "poster_path"
        case releaseDate      = "release_date"
        case revenue
        case runtime
        case status
        case tagline
        case title
        case voteAverage      = "vote_average"
        case voteCount        = "vote_count"
    }
}

// MARK: - Genre
struct Genre: Codable {
    let id: Int
    let name: String?
}
