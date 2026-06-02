//
//  MoviesViewModel.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import Foundation
import Combine

@MainActor
class MoviesViewModel: ObservableObject {
    @Published var movies: [Movie] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var hasMorePages = true
    
    private var currentPage = 1
    private let networkService: NetworkServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    
    init(networkService: NetworkServiceProtocol = NetworkService.shared) {
        self.networkService = networkService
    }
    
    func loadPopularMovies(refresh: Bool = false) async {
        if refresh {
            currentPage = 1
            movies = []
            hasMorePages = true
        }
        
        guard !isLoading && hasMorePages else { return }
        
        isLoading = true
        errorMessage = nil
        
        do {
            let response = try await networkService.fetchPopularMovies(page: currentPage)
            
            if refresh {
                movies = response.results
            } else {
                movies.append(contentsOf: response.results)
            }
            
            currentPage += 1
            hasMorePages = currentPage <= response.totalPages
            isLoading = false
        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }
    
    func loadMore() async {
        await loadPopularMovies()
    }
    
    func refresh() async {
        await loadPopularMovies(refresh: true)
    }
}
