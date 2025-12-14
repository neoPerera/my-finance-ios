//
//  ApiError.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-07.
//

import Foundation


enum APIError: Error, LocalizedError {
    case unauthorized
    case serverError(String)
    case decodingFailed
    case badURL
    case transport(Error)
    case invalidResponse

    var errorDescription: String? {
        switch self {
        case .unauthorized:
            return "Unauthorized."
        case .serverError(let message):
            return message
        case .decodingFailed:
            return "Failed to decode server response."
        case .badURL:
            return "Bad URL."
        case .transport(let err):
            return err.localizedDescription
        case .invalidResponse:
            return "Invalid server response."
        }
    }
}

