//
//  SubmitTransactionUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class SubmitTransactionUseCase {
    private let repository: TransactionRepositoryProtocol
    
    init(repository: TransactionRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(_ data: TransactionFormData) async throws -> Bool {
        return try await repository.submitTransaction(data)
    }
}

