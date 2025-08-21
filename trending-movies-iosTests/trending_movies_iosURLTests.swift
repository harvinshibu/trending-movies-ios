//
//  trending_movies_iosTests.swift
//  trending-movies-iosTests
//
//  Created by Harvin Shibu on 21/08/25.
//

import XCTest
@testable import trending_movies_ios

final class trending_movies_iosURLTests: XCTestCase {
    func testTrendingURL() {
        let url = AppUrls.trending(mediaType: .movie, timeWindow: .day)
        XCTAssertTrue(url.contains("trending/movie/day"))
        XCTAssertTrue(url.contains("api_key="))
    }
    
    func testSearchURL() {
        let url = AppUrls.search(mediaType: .movie, query: "Inception")
        XCTAssertTrue(url.contains("search/movie"))
        XCTAssertTrue(url.contains("query=Inception"))
        XCTAssertTrue(url.contains("api_key="))
    }
    
    func testMovieDetailsURL() {
        let url = AppUrls.movieDetails(movieId: 27205)
        XCTAssertTrue(url.contains("/movie/27205"))
        XCTAssertTrue(url.contains("api_key="))
    }
}
