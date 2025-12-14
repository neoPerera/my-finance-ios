//
//  AuthRepositoryProtocol.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol AuthRepositoryProtocol {
    func login(username: String, password: String) async throws -> User
    func validateToken() async throws -> Bool
    func logout()
    var isAuthenticated: Bool { get }
}

