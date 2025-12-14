//
//  UpdateAccountUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class UpdateAccountUseCase {
    private let repository: AccountRepositoryProtocol
    
    init(repository: AccountRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(id: String, name: String) async throws -> Bool {
        return try await repository.updateAccount(id: id, name: name)
    }
}

