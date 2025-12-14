//
//  GetIncomeSequenceUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class GetIncomeSequenceUseCase {
    private let repository: IncomeRepositoryProtocol
    
    init(repository: IncomeRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> String {
        return try await repository.getSequence()
    }
}

