//
//  AuthRepository.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class AuthRepository: AuthRepositoryProtocol {
    private let remoteDataSource: AuthRemoteDataSourceProtocol
    private let localDataSource: TokenLocalDataSourceProtocol
    
    var isAuthenticated: Bool {
        return localDataSource.getToken() != nil
    }
    
    init(
        remoteDataSource: AuthRemoteDataSourceProtocol,
        localDataSource: TokenLocalDataSourceProtocol
    ) {
        self.remoteDataSource = remoteDataSource
        self.localDataSource = localDataSource
    }
    
    func login(username: String, password: String) async throws -> User {
        let response = try await remoteDataSource.login(username: username, password: password)
        
        guard response.success else {
            throw AuthError.serverError(response.message)
        }
        
        localDataSource.saveToken(response.token)
        
        return User(
            id: UUID().uuidString,
            username: username,
            token: response.token
        )
    }
    
    func validateToken() async throws -> Bool {
        guard localDataSource.getToken() != nil else {
            return false
        }
        
        do {
            let response = try await remoteDataSource.validateToken()
            return response.isValid
        } catch {
            return false
        }
    }
    
    func logout() {
        localDataSource.clearToken()
    }
}

