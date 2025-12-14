//
//  FetchAccountsUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class FetchAccountsUseCase {
    private let repository: AccountRepositoryProtocol
    
    init(repository: AccountRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> [Account] {
        return try await repository.fetchAccounts()
    }
}

