//
//  SearchViewModel.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import Foundation
import Combine

@MainActor
class SearchViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var searchResults: [Movie] = []
    @Published var isSearching = false
    @Published var errorMessage: String?
    @Published var hasMorePages = true
    
    private var currentPage = 1
    private let networkService: NetworkServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    
    init(networkService: NetworkServiceProtocol = NetworkService.shared) {
        self.networkService = networkService
        
        // Debounce search to avoid excessive API calls
        $searchText
            .debounce(for: .milliseconds(500), scheduler: DispatchQueue.main)
            .removeDuplicates()
            .sink { [weak self] searchText in
                Task {
                    await self?.performSearch(query: searchText)
                }
            }
            .store(in: &cancellables)
    }
    
    private func performSearch(query: String) async {
        guard !query.isEmpty else {
            searchResults = []
            return
        }
        
        currentPage = 1
        hasMorePages = true
        isSearching = true
        errorMessage = nil
        
        do {
            let response = try await networkService.searchMovies(query: query, page: currentPage)
            searchResults = response.results
            currentPage += 1
            hasMorePages = currentPage <= response.totalPages
            isSearching = false
        } catch {
            errorMessage = error.localizedDescription
            isSearching = false
        }
    }
    
    func loadMoreResults() async {
        guard !isSearching && hasMorePages && !searchText.isEmpty else { return }
        
        isSearching = true
        
        do {
            let response = try await networkService.searchMovies(query: searchText, page: currentPage)
            searchResults.append(contentsOf: response.results)
            currentPage += 1
            hasMorePages = currentPage <= response.totalPages
            isSearching = false
        } catch {
            errorMessage = error.localizedDescription
            isSearching = false
        }
    }
}
