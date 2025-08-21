//
//  MediaType.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//

enum MediaType: String {
    case movie = "movie"
    case all = "all"
}

enum TimeWindow: String {
    case day = "day"
    case week = "week"
}

struct AppUrls {
    static let BASE_URL = "https://api.themoviedb.org/3/"
    static let apiKey = "e0fd21f55149715df7828d9a234db7af"
    
    static let imageBaseUrl = "https://image.tmdb.org/t/p"
    static let imageUrlw500 = "\(imageBaseUrl)/w500"
    static let imageUrlw300 = "\(imageBaseUrl)/w300"
    
    // MARK: - Trending
    public static func trending(mediaType: MediaType, timeWindow: TimeWindow) -> String {
        return "\(BASE_URL)trending/\(mediaType.rawValue)/\(timeWindow.rawValue)?api_key=\(apiKey)"
    }
    
    // MARK: - Details
    public static func movieDetails(movieId: Int) -> String {
        return "\(BASE_URL)movie/\(movieId)?api_key=\(apiKey)"
    }
    
    // MARK: - Search
    public static func search(mediaType: MediaType, query: String, page: Int = 1) -> String {
        let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        return "\(BASE_URL)search/\(mediaType.rawValue)?api_key=\(apiKey)&query=\(encodedQuery)&page=\(page)"
    }
}
