//
//  UpdateIncomeUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class UpdateIncomeUseCase {
    private let repository: IncomeRepositoryProtocol
    
    init(repository: IncomeRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(id: String, name: String) async throws -> Bool {
        return try await repository.updateIncome(id: id, name: name)
    }
}

