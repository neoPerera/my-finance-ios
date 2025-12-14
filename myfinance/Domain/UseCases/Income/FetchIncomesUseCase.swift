//
//  FetchIncomesUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class FetchIncomesUseCase {
    private let repository: IncomeRepositoryProtocol
    
    init(repository: IncomeRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> [Income] {
        return try await repository.fetchIncomes()
    }
}

