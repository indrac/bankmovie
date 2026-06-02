//
//  APIConfiguration.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import Foundation

enum APIConfiguration {
    static let baseURL = "https://api.themoviedb.org/3"
    static let apiKey = "cff1b4be8be0e8121d606de41ef8bca7"
    static let imageBaseURL = "https://image.tmdb.org/t/p/"
    
    enum ImageSize: String {
        case small = "w200"
        case medium = "w500"
        case large = "w780"
        case original = "original"
    }
    
    enum Endpoint {
        case popularMovies(page: Int)
        case searchMovies(query: String, page: Int)
        case movieDetail(id: Int)
        case discoverMovies(page: Int, genre: Int?)
        
        var path: String {
            switch self {
            case .popularMovies:
                return "/movie/popular"
            case .searchMovies:
                return "/search/movie"
            case .movieDetail(let id):
                return "/movie/\(id)"
            case .discoverMovies:
                return "/discover/movie"
            }
        }
        
        var queryItems: [URLQueryItem] {
            var items = [URLQueryItem(name: "api_key", value: APIConfiguration.apiKey)]
            
            switch self {
            case .popularMovies(let page):
                items.append(URLQueryItem(name: "page", value: "\(page)"))
                items.append(URLQueryItem(name: "language", value: "en-US"))
                
            case .searchMovies(let query, let page):
                items.append(URLQueryItem(name: "query", value: query))
                items.append(URLQueryItem(name: "page", value: "\(page)"))
                items.append(URLQueryItem(name: "language", value: "en-US"))
                
            case .movieDetail:
                items.append(URLQueryItem(name: "language", value: "en-US"))
                
            case .discoverMovies(let page, let genre):
                items.append(URLQueryItem(name: "page", value: "\(page)"))
                items.append(URLQueryItem(name: "language", value: "en-US"))
                items.append(URLQueryItem(name: "sort_by", value: "popularity.desc"))
                if let genre = genre {
                    items.append(URLQueryItem(name: "with_genres", value: "\(genre)"))
                }
            }
            
            return items
        }
        
        var url: URL? {
            var components = URLComponents(string: APIConfiguration.baseURL + path)
            components?.queryItems = queryItems
            return components?.url
        }
    }
}
