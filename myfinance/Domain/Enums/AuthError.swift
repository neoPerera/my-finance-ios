//
//  AuthError.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-07.
//

import Foundation


enum AuthError: LocalizedError {
    case invalidCredentials
    case serverError(String)
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return "Invalid username or password."
        case .serverError(let msg):
            return msg
        case .unknown:
            return "Something went wrong. Please try again."
        }
    }
}
