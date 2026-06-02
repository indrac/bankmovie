//
//  MovieDetailViewModel.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import Foundation
import Combine

@MainActor
class MovieDetailViewModel: ObservableObject {
    @Published var movieDetail: MovieDetail?
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var isFavorite = false
    
    private let networkService: NetworkServiceProtocol
    private let persistence: PersistenceController
    private let movieId: Int
    
    init(movieId: Int, 
         networkService: NetworkServiceProtocol = NetworkService.shared,
         persistence: PersistenceController = .shared) {
        self.movieId = movieId
        self.networkService = networkService
        self.persistence = persistence
        self.isFavorite = persistence.isFavorite(movieId: movieId)
    }
    
    func loadMovieDetail() async {
        guard !isLoading else { return }
        
        isLoading = true
        errorMessage = nil
        
        do {
            movieDetail = try await networkService.fetchMovieDetail(id: movieId)
            isLoading = false
        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }
    
    func toggleFavorite(movie: Movie) {
        if isFavorite {
            persistence.removeFavorite(movieId: movie.id)
            isFavorite = false
        } else {
            persistence.addFavorite(movie: movie)
            isFavorite = true
        }
    }
}
