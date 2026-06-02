//
//  MovieDetailView.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import SwiftUI

struct MovieDetailView: View {
    let movie: Movie
    
    @StateObject private var viewModel: MovieDetailViewModel
    @Environment(\.presentationMode) private var presentationMode
    
    init(movie: Movie) {
        self.movie = movie
        _viewModel = StateObject(wrappedValue: MovieDetailViewModel(movieId: movie.id))
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // Backdrop Image
                if let backdropURL = movie.backdropURL {
                    CachedAsyncImage(url: backdropURL)
                        .frame(height: 250)
                        .clipped()
                } else {
                    Color.gray.opacity(0.3)
                        .frame(height: 250)
                }
                
                // Content Section with consistent padding
                contentSection
                    
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            Task {
                await viewModel.loadMovieDetail()
            }
        }
    }
    
    private var contentSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Title and Favorite Button
            HStack(alignment: .top) {
                Text(movie.title)
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.leading, 20)
                
                Spacer()
                
                Button(action: {
                    viewModel.toggleFavorite(movie: movie)
                }) {
                    Image(systemName: viewModel.isFavorite ? "heart.fill" : "heart")
                        .font(.title2)
                        .foregroundColor(viewModel.isFavorite ? .red : .gray)
                }.padding(.trailing, 20)
            }
            
            // Rating and Release Date
            HStack(spacing: 16) {
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    Text(movie.ratingText)
                        .fontWeight(.semibold)
                    Text("(\(movie.voteCount))")
                        .foregroundColor(.secondary)
                        .font(.caption)
                }.padding(.leading, 20)
                
                if let releaseDate = movie.releaseDate {
                    HStack(spacing: 4) {
                        Image(systemName: "calendar")
                            .foregroundColor(.secondary)
                        Text(movie.releaseYear)
                    }.padding(.leading, 20)
                }
            }
            .font(.subheadline)
            
            // Movie Details (if loaded)
            if let detail = viewModel.movieDetail {
                movieDetailSection(detail: detail).padding(.leading, 20)
            }
            
            // Overview
            VStack(alignment: .leading, spacing: 8) {
                Text("Overview")
                    .font(.headline)
                
                Text(movie.overview)
                    .font(.body)
                    .foregroundColor(.secondary)
            }
            .padding(.top, 8)
            .padding(.leading, 20)
            
            // Loading or Error State
            if viewModel.isLoading {
                HStack {
                    Spacer()
                    ProgressView()
                    Spacer()
                }
                .padding()
            }
            
            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
            }
        }.padding(.horizontal, 20)
            .padding(.vertical, 16)
    }
    
    private func movieDetailSection(detail: MovieDetail) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            // Runtime
            if let runtime = detail.runtime {
                HStack(spacing: 4) {
                    Image(systemName: "clock")
                        .foregroundColor(.secondary)
                    Text(detail.runtimeText)
                }
                .font(.subheadline)
            }
            
            // Genres
            if !detail.genres.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(detail.genres) { genre in
                            Text(genre.name)
                                .font(.caption)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.blue.opacity(0.2))
                                .foregroundColor(.blue)
                                .cornerRadius(16)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            // Tagline
            if let tagline = detail.tagline, !tagline.isEmpty {
                Text(tagline)
                    .font(.subheadline)
                    .italic()
                    .foregroundColor(.secondary)
                    .padding(.top, 4)
            }
        }
    }
}
