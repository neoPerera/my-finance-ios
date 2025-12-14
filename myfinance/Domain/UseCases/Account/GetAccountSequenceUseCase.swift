//
//  GetAccountSequenceUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class GetAccountSequenceUseCase {
    private let repository: AccountRepositoryProtocol
    
    init(repository: AccountRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> String {
        return try await repository.getSequence()
    }
}

