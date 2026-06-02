//
//  NetworkService.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import Foundation

protocol NetworkServiceProtocol {
    func fetchPopularMovies(page: Int) async throws -> MoviesResponse
    func searchMovies(query: String, page: Int) async throws -> MoviesResponse
    func fetchMovieDetail(id: Int) async throws -> MovieDetail
    func discoverMovies(page: Int, genre: Int?) async throws -> MoviesResponse
}

class NetworkService: NetworkServiceProtocol {
    static let shared = NetworkService()
    
    private let session: URLSession
    private let cache: CacheService
    
    private init() {
        let configuration = URLSessionConfiguration.default
        configuration.requestCachePolicy = .returnCacheDataElseLoad
        configuration.timeoutIntervalForRequest = 30
        self.session = URLSession(configuration: configuration)
        self.cache = CacheService.shared
    }
    
    // MARK: - Generic Request Method
    private func request<T: Codable>(endpoint: APIConfiguration.Endpoint, cacheKey: String) async throws -> T {
        // Check cache first (cache-first approach)
        if let cachedData: T = cache.get(forKey: cacheKey) {
            print("📦 Returning cached data for: \(cacheKey)")
            return cachedData
        }
        
        guard let url = endpoint.url else {
            throw NetworkError.invalidURL
        }
        
        print("🌐 Fetching from network: \(url)")
        
        do {
            let (data, response) = try await session.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            
            switch httpResponse.statusCode {
            case 200...299:
                let decoder = JSONDecoder()
                do {
                    let decodedData = try decoder.decode(T.self, from: data)
                    // Cache the successful response
                    cache.set(decodedData, forKey: cacheKey)
                    return decodedData
                } catch {
                    throw NetworkError.decodingError(error)
                }
            case 401:
                throw NetworkError.unauthorized
            case 404:
                throw NetworkError.notFound
            default:
                throw NetworkError.serverError(statusCode: httpResponse.statusCode)
            }
        } catch let error as NetworkError {
            throw error
        } catch {
            throw NetworkError.networkFailure(error)
        }
    }
    
    // MARK: - API Methods
    func fetchPopularMovies(page: Int) async throws -> MoviesResponse {
        let endpoint = APIConfiguration.Endpoint.popularMovies(page: page)
        let cacheKey = "popular_movies_page_\(page)"
        return try await request(endpoint: endpoint, cacheKey: cacheKey)
    }
    
    func searchMovies(query: String, page: Int) async throws -> MoviesResponse {
        let endpoint = APIConfiguration.Endpoint.searchMovies(query: query, page: page)
        let cacheKey = "search_\(query)_page_\(page)"
        return try await request(endpoint: endpoint, cacheKey: cacheKey)
    }
    
    func fetchMovieDetail(id: Int) async throws -> MovieDetail {
        let endpoint = APIConfiguration.Endpoint.movieDetail(id: id)
        let cacheKey = "movie_detail_\(id)"
        return try await request(endpoint: endpoint, cacheKey: cacheKey)
    }
    
    func discoverMovies(page: Int, genre: Int?) async throws -> MoviesResponse {
        let endpoint = APIConfiguration.Endpoint.discoverMovies(page: page, genre: genre)
        let genreString = genre.map { "_genre_\($0)" } ?? ""
        let cacheKey = "discover_page_\(page)\(genreString)"
        return try await request(endpoint: endpoint, cacheKey: cacheKey)
    }
}
