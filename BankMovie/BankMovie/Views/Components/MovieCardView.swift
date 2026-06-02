//
//  MovieCardView.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import SwiftUI

struct MovieCardView: View {
    let movie: Movie
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Poster Image
            CachedAsyncImage(url: movie.posterURL)
                .frame(width: 100, height: 150)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .shadow(radius: 4)
            
            // Movie Info
            VStack(alignment: .leading, spacing: 8) {
                Text(movie.title)
                    .font(.headline)
                    .lineLimit(2)
                
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                        .font(.caption)
                    Text(movie.ratingText)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    
                    if let releaseDate = movie.releaseDate {
                        Text("•")
                            .foregroundColor(.gray)
                        Text(movie.releaseYear)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }
                
                Text(movie.overview)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(3)
                
                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 8)
    }
}

// MARK: - Grid Card for Popular Movies
struct MovieGridCardView: View {
    let movie: Movie
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Poster Image
            CachedAsyncImage(url: movie.posterURL)
                .frame(height: 220)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .shadow(radius: 4)
            
            // Title
            Text(movie.title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .lineLimit(2)
                .frame(height: 35, alignment: .top)
            
            // Rating
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                    .font(.caption2)
                Text(movie.ratingText)
                    .font(.caption)
                    .fontWeight(.semibold)
            }
        }
    }
}
