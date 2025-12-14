//
//  AccountRepository.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class AccountRepository: AccountRepositoryProtocol {
    private let remoteDataSource: AccountRemoteDataSourceProtocol
    
    init(remoteDataSource: AccountRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }
    
    func getSequence() async throws -> String {
        let dto = try await remoteDataSource.getSequence()
        return dto.outputValue
    }
    
    func fetchAccounts() async throws -> [Account] {
        let dtos = try await remoteDataSource.fetchAccounts()
        return AccountMapper.toDomain(dtos)
    }
    
    func addAccount(_ data: AccountFormData) async throws -> Bool {
        let request = AccountAddRequestDTO(
            strId: data.id,
            strName: data.name
        )
        return try await remoteDataSource.addAccount(request)
    }
    
    func updateAccount(id: String, name: String) async throws -> Bool {
        let request = AccountUpdateRequestDTO(
            strId: id,
            updates: AccountUpdateDataDTO(strName: name)
        )
        return try await remoteDataSource.updateAccount(request)
    }
}

