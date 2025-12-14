//
//  GetExpenseSequenceUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class GetExpenseSequenceUseCase {
    private let repository: ExpenseRepositoryProtocol
    
    init(repository: ExpenseRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> String {
        return try await repository.getSequence()
    }
}

