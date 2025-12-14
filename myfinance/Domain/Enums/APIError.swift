//
//  ApiError.swift
//  myfinance
//

import Foundation

enum APIError: Error, LocalizedError {
    // Authentication
    case unauthorized               // 401
    case forbidden                  // 403

    // Client errors
    case badRequest                 // 400
    case notFound                   // 404
    case conflict                   // 409
    case tooManyRequests            // 429

    // Server errors
    case internalServerError        // 500
    case badGateway                 // 502
    case serviceUnavailable         // 503
    case gatewayTimeout             // 504
    case serverError(String)        // Custom server message

    // Networking & Transport
    case transport(Error)           // Any underlying transport error
    case noInternet                 // Network unreachable
    case timeout                    // Request timed out
    case cancelled                  // Request was cancelled
    case invalidResponse            // Non-HTTP response
    case badURL

    // Decoding
    case decodingFailed
    case unknown                     // Fallback for unknown errors

    var errorDescription: String? {
        switch self {
        // Auth
        case .unauthorized:
            return "Unauthorized access."
        case .forbidden:
            return "Access forbidden."

        // Client
        case .badRequest:
            return "Bad request."
        case .notFound:
            return "Resource not found."
        case .conflict:
            return "Conflict occurred."
        case .tooManyRequests:
            return "Too many requests. Try again later."

        // Server
        case .internalServerError:
            return "Internal server error."
        case .badGateway:
            return "Bad gateway."
        case .serviceUnavailable:
            return "Service unavailable."
        case .gatewayTimeout:
            return "Gateway timed out."
        case .serverError(let message):
            return message

        // Networking
        case .transport(let err):
            return err.localizedDescription
        case .noInternet:
            return "No internet connection."
        case .timeout:
            return "The request timed out."
        case .cancelled:
            return "Request was cancelled."
        case .invalidResponse:
            return "Invalid server response."
        case .badURL:
            return "Invalid URL."

        // Decoding
        case .decodingFailed:
            return "Failed to decode server response."
        case .unknown:
            return "An unknown error occurred."
        }
    }
}
