//
//  AddAccountUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class AddAccountUseCase {
    private let repository: AccountRepositoryProtocol
    
    init(repository: AccountRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(_ data: AccountFormData) async throws -> Bool {
        return try await repository.addAccount(data)
    }
}

