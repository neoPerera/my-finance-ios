//
//  GetTransactionSequenceUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class GetTransactionSequenceUseCase {
    private let repository: TransactionRepositoryProtocol
    
    init(repository: TransactionRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> TransactionSequence {
        return try await repository.getSequence()
    }
}

