//
//  KeychainService.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-07.
//

import Foundation
import Security

protocol KeychainServiceProtocol {
    func saveToken(_ token: String)
    func getToken() -> String?
    func clearToken()
}

final class KeychainService: KeychainServiceProtocol {
    static let shared = KeychainService()
    
    func saveToken(_ token: String) {
        let data = token.data(using: .utf8)!
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: "userToken",
            kSecValueData as String: data
        ]
        SecItemDelete(query as CFDictionary)
        SecItemAdd(query as CFDictionary, nil)
    }
    
    func getToken() -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: "userToken",
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        var result: AnyObject?
        SecItemCopyMatching(query as CFDictionary, &result)
        guard let data = result as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }
    
    func clearToken() {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: "userToken"
        ]
        SecItemDelete(query as CFDictionary)
    }
}

