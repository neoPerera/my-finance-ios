//
//  FetchMenuItemsUseCase.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class FetchMenuItemsUseCase {
    private let repository: MenuRepositoryProtocol
    
    init(repository: MenuRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> [MenuItem] {
        return try await repository.fetchMenuItems()
    }
}

