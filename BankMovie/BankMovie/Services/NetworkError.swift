//
//  NetworkError.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case networkFailure(Error)
    case decodingError(Error)
    case serverError(statusCode: Int)
    case noData
    case unauthorized
    case notFound
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .invalidResponse:
            return "Invalid response from server"
        case .networkFailure(let error):
            return "Network error: \(error.localizedDescription)"
        case .decodingError(let error):
            return "Failed to decode data: \(error.localizedDescription)"
        case .serverError(let statusCode):
            return "Server error with status code: \(statusCode)"
        case .noData:
            return "No data received"
        case .unauthorized:
            return "Unauthorized - Please check your API key"
        case .notFound:
            return "Resource not found"
        }
    }
}
