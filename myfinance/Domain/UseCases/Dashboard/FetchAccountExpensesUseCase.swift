//
//  FetchAccountExpensesUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class FetchAccountExpensesUseCase {
    private let repository: DashboardRepositoryProtocol
    
    init(repository: DashboardRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> [AccountExpense] {
        return try await repository.fetchAccountExpenses()
    }
}

