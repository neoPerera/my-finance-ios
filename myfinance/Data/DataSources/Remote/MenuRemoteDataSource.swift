//
//  MenuRemoteDataSource.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol MenuRemoteDataSourceProtocol {
    func fetchMenuItems() async throws -> [MenuItemDTO]
}

final class MenuRemoteDataSource: MenuRemoteDataSourceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchMenuItems() async throws -> [MenuItemDTO] {
        return try await apiService.get("/api/main/home/getforms")
    }
}

