//
//  ValidateTokenUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class ValidateTokenUseCase {
    private let repository: AuthRepositoryProtocol
    
    init(repository: AuthRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> Bool {
        return try await repository.validateToken()
    }
}

