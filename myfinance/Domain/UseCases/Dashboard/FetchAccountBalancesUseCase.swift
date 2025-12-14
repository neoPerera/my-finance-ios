//
//  FetchAccountBalancesUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class FetchAccountBalancesUseCase {
    private let repository: DashboardRepositoryProtocol
    
    init(repository: DashboardRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> [AccountBalance] {
        return try await repository.fetchAccountBalances()
    }
}

