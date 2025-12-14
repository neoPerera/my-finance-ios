//
//  AddIncomeUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class AddIncomeUseCase {
    private let repository: IncomeRepositoryProtocol
    
    init(repository: IncomeRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(_ data: IncomeFormData) async throws -> Bool {
        return try await repository.addIncome(data)
    }
}

