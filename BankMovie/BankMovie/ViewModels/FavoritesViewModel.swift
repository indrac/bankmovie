//
//  FavoritesViewModel.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import Foundation
import Combine

@MainActor
class FavoritesViewModel: ObservableObject {
    @Published var favoriteMovies: [Movie] = []
    @Published var filteredMovies: [Movie] = []
    @Published var searchText = ""
    
    private let persistence: PersistenceController
    
    init(persistence: PersistenceController = .shared) {
        self.persistence = persistence
    }
    
    func loadFavorites() {
        favoriteMovies = persistence.fetchAllFavorites()
        applyFilter()
    }
    
    func removeFavorite(movie: Movie) {
        persistence.removeFavorite(movieId: movie.id)
        loadFavorites()
    }
    
    func applyFilter() {
        if searchText.isEmpty {
            filteredMovies = favoriteMovies
        } else {
            filteredMovies = favoriteMovies.filter { movie in
                movie.title.localizedCaseInsensitiveContains(searchText) ||
                movie.overview.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    func updateSearch(_ text: String) {
        searchText = text
        applyFilter()
    }
}
