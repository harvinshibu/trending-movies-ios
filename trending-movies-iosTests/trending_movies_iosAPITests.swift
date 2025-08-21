//
//  trending_movies_iosTests.swift
//  trending-movies-iosTests
//
//  Created by Harvin Shibu on 21/08/25.
//

import XCTest
@testable import trending_movies_ios

final class trending_movies_iosAPITests: XCTestCase {
    var usecase: TMDBUsecase!
    
    override func setUp() {
        super.setUp()
        usecase = TMDBUsecase()
    }
    
    func testTrendingAPI() async throws {
        let expectation = XCTestExpectation(description: "Trending Movies API returns movie list")
        
        usecase.getTrending(mediaType: MediaType.movie, timeWindow: TimeWindow.day)
        try await Task.sleep(nanoseconds: 2_000_000_000)
        
        XCTAssertNotNil(usecase.movies)
        XCTAssertGreaterThan(usecase.movies?.results?.count ?? 0, 0)
        expectation.fulfill()
        
        await fulfillment(of: [expectation], timeout: 5)
    }
    
    func testSearchAPI() async throws {
        let expectation = XCTestExpectation(description: "Search API returns search list")
        
        usecase.search(mediaType: MediaType.movie, query: "Inception")
        try await Task.sleep(nanoseconds: 2_000_000_000)
        
        XCTAssertNotNil(usecase.movies)
        XCTAssertTrue(usecase.movies?.results?.contains(where: { $0.title?.contains("Inception") == true }) ?? false)
        expectation.fulfill()
        
        await fulfillment(of: [expectation], timeout: 5)
    }
    
    func testMovieDetailsAPI() async throws {
        let expectation = XCTestExpectation(description: "Movie Details API returns movie data")
        
        let movieId = 27205
        usecase.getMovieDetails(movieId: movieId) { details in
            XCTAssertNotNil(details)
            XCTAssertEqual(details?.id, movieId)
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 5)
    }
}
