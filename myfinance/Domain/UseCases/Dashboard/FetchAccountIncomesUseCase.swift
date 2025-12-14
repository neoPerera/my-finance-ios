//
//  FetchAccountIncomesUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class FetchAccountIncomesUseCase {
    private let repository: DashboardRepositoryProtocol
    
    init(repository: DashboardRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> [AccountIncome] {
        return try await repository.fetchAccountIncomes()
    }
}

