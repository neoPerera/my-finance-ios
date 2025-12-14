//
//  TokenStorage.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-07.
//

// TokenStorage.swift
import Foundation

protocol KeychainServiceProtocol {
    func saveToken(_ token: String)
    func getToken() -> String?
    func clearToken()
}
