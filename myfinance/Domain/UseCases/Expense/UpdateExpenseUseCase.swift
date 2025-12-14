//
//  UpdateExpenseUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class UpdateExpenseUseCase {
    private let repository: ExpenseRepositoryProtocol
    
    init(repository: ExpenseRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(id: String, name: String) async throws -> Bool {
        return try await repository.updateExpense(id: id, name: name)
    }
}

