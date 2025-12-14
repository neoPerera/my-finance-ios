//
//  IncomeRepository.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class IncomeRepository: IncomeRepositoryProtocol {
    private let remoteDataSource: IncomeRemoteDataSourceProtocol
    
    init(remoteDataSource: IncomeRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }
    
    func getSequence() async throws -> String {
        let dto = try await remoteDataSource.getSequence()
        return dto.outputValue
    }
    
    func fetchIncomes() async throws -> [Income] {
        let dtos = try await remoteDataSource.fetchIncomes()
        return IncomeMapper.toDomain(dtos)
    }
    
    func addIncome(_ data: IncomeFormData) async throws -> Bool {
        let request = IncomeAddRequestDTO(
            strId: data.id,
            strName: data.name
        )
        return try await remoteDataSource.addIncome(request)
    }
    
    func updateIncome(id: String, name: String) async throws -> Bool {
        let request = IncomeUpdateRequestDTO(
            strId: id,
            updates: IncomeUpdateDataDTO(strName: name)
        )
        return try await remoteDataSource.updateIncome(request)
    }
}

