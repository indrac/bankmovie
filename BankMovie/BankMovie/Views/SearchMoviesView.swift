//
//  SearchMoviesView.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import SwiftUI

struct SearchMoviesView: View {
    @StateObject private var viewModel = SearchViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Custom Search Bar for iOS 14 compatibility - positioned below navigation
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    
                    TextField("Search by title...", text: $viewModel.searchText)
                        .textFieldStyle(PlainTextFieldStyle())
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                    
                    if !viewModel.searchText.isEmpty {
                        Button(action: {
                            viewModel.searchText = ""
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.gray)
                        }
                    }
                }
                .padding(10)
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                
                Divider()
                
                // Content
                if viewModel.searchText.isEmpty {
                    EmptySearchView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if viewModel.isSearching && viewModel.searchResults.isEmpty {
                    ProgressView("Searching...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if viewModel.searchResults.isEmpty {
                    NoResultsView(searchText: viewModel.searchText)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView {
                        LazyVStack(spacing: 0) {
                            ForEach(viewModel.searchResults) { movie in
                                NavigationLink(destination: MovieDetailView(movie: movie)) {
                                    MovieCardView(movie: movie)
                                        .padding(.horizontal)
                                }
                                .buttonStyle(PlainButtonStyle())
                                
                                Divider()
                                    .padding(.leading, 120)
                                
                                // Load more when reaching the end
                                if movie.id == viewModel.searchResults.last?.id {
                                    Color.clear
                                        .onAppear {
                                            Task {
                                                await viewModel.loadMoreResults()
                                            }
                                        }
                                }
                            }
                        }
                        
                        // Loading indicator for pagination
                        if viewModel.isSearching && !viewModel.searchResults.isEmpty {
                            ProgressView()
                                .padding()
                        }
                    }
                }
            }
            .navigationTitle("Search Movies")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - Empty Search View
struct EmptySearchView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 60))
                .foregroundColor(.gray)
            
            Text("Search for Movies")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("Enter a movie title to search")
                .font(.body)
                .foregroundColor(.secondary)
        }
    }
}

// MARK: - No Results View
struct NoResultsView: View {
    let searchText: String
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "film.stack")
                .font(.system(size: 60))
                .foregroundColor(.gray)
            
            Text("No Results Found")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("No movies found for '\(searchText)'")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
    }
}
