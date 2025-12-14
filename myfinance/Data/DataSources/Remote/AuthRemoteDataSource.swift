//
//  AuthRemoteDataSource.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol AuthRemoteDataSourceProtocol {
    func login(username: String, password: String) async throws -> LoginResponseDTO
    func validateToken() async throws -> ValidateJWTResponseDTO
}

final class AuthRemoteDataSource: AuthRemoteDataSourceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func login(username: String, password: String) async throws -> LoginResponseDTO {
        struct LoginRequest: Codable {
            let username: String
            let password: String
        }
        
        let request = LoginRequest(username: username, password: password)
        return try await apiService.post("api/main/login/mobile", body: request)
    }
    
    func validateToken() async throws -> ValidateJWTResponseDTO {
        return try await apiService.get("api/main/user/validatejwt")
    }
}

