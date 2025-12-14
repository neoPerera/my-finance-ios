//
//  MenuRepository.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class MenuRepository: MenuRepositoryProtocol {
    private let remoteDataSource: MenuRemoteDataSourceProtocol
    
    init(remoteDataSource: MenuRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }
    
    func fetchMenuItems() async throws -> [MenuItem] {
        let dtos = try await remoteDataSource.fetchMenuItems()
        return MenuItemMapper.toDomain(dtos)
    }
}

