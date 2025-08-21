//
//  MovieDetailsSubView.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//

import SwiftUI

struct MovieDetailsSubView: View {
    let movie: MovieDetailModel
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: URL(string: AppUrls.imageUrlw500 + (movie.backdropPath ?? ""))) { image in
                    image
                        .resizable()
                        .scaledToFit()
                        .shadow(radius: 5)
                } placeholder: {
                    Color.gray.opacity(0.3)
                        .frame(height: 250)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(movie.title ?? "Unknown Title")
                        .font(.title)
                        .bold()
                    
                    if let tagline = movie.tagline, !tagline.isEmpty {
                        Text("“\(tagline)”")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.horizontal)
                
                HStack(spacing: 12) {
                    if let rating = movie.voteAverage {
                        Label(String(format: "%.1f", rating), systemImage: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.subheadline.bold())
                    }
                    
                    if let voteCount = movie.voteCount {
                        Text("(\(voteCount) votes)")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                    }
                    
                    if let popularity = movie.popularity {
                        Label(String(format: "%.0f", popularity), systemImage: "flame.fill")
                            .foregroundColor(.orange)
                            .font(.footnote)
                    }
                }
                .padding(.horizontal)
                
                Divider()
                
                VStack(alignment: .leading, spacing: 8) {
                    if let releaseDate = movie.releaseDate {
                        detailRow(label: "Release Date", value: releaseDate)
                    }
                    
                    if let runtime = movie.runtime {
                        detailRow(label: "Runtime", value: "\(runtime) min")
                    }
                    
                    if let budget = movie.budget, budget > 0 {
                        detailRow(label: "Budget", value: "$\(budget.formatted(.number.grouping(.automatic)))")
                    }
                    
                    if let revenue = movie.revenue, revenue > 0 {
                        detailRow(label: "Revenue", value: "$\(revenue.formatted(.number.grouping(.automatic)))")
                    }
                    
                    if let language = movie.originalLanguage {
                        detailRow(label: "Language", value: language.uppercased())
                    }
                    
                    if let countries = movie.originCountry, !countries.isEmpty {
                        detailRow(label: "Countries", value: countries.joined(separator: ", "))
                    }
                    
                    if let genres = movie.genres, !genres.isEmpty {
                        detailRow(label: "Genres", value: genres.compactMap { $0.name }.joined(separator: ", "))
                    }
                }
                .padding(.horizontal)
                
                Divider()
                
                if let overview = movie.overview {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Overview")
                            .font(.headline)
                        Text(overview)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal)
                }
            }
            .padding(.bottom, 24)
        }
    }
    
    @ViewBuilder
    private func detailRow(label: String, value: String) -> some View {
        HStack {
            Text(label + ":")
                .font(.subheadline.bold())
            Spacer()
            Text(value)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}
