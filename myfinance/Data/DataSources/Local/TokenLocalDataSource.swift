//
//  TokenLocalDataSource.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol TokenLocalDataSourceProtocol {
    func saveToken(_ token: String)
    func getToken() -> String?
    func clearToken()
}

final class TokenLocalDataSource: TokenLocalDataSourceProtocol {
    private let keychainService: KeychainServiceProtocol
    
    init(keychainService: KeychainServiceProtocol) {
        self.keychainService = keychainService
    }
    
    func saveToken(_ token: String) {
        keychainService.saveToken(token)
    }
    
    func getToken() -> String? {
        return keychainService.getToken()
    }
    
    func clearToken() {
        keychainService.clearToken()
    }
}

