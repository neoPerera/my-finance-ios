//
//  AddExpenseUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class AddExpenseUseCase {
    private let repository: ExpenseRepositoryProtocol
    
    init(repository: ExpenseRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(_ data: ExpenseFormData) async throws -> Bool {
        return try await repository.addExpense(data)
    }
}

