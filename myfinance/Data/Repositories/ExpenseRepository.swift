//
//  ExpenseRepository.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class ExpenseRepository: ExpenseRepositoryProtocol {
    private let remoteDataSource: ExpenseRemoteDataSourceProtocol
    
    init(remoteDataSource: ExpenseRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }
    
    func getSequence() async throws -> String {
        let dto = try await remoteDataSource.getSequence()
        return dto.outputValue
    }
    
    func fetchExpenses() async throws -> [Expense] {
        let dtos = try await remoteDataSource.fetchExpenses()
        return ExpenseMapper.toDomain(dtos)
    }
    
    func addExpense(_ data: ExpenseFormData) async throws -> Bool {
        let request = ExpenseAddRequestDTO(
            strId: data.id,
            strName: data.name
        )
        return try await remoteDataSource.addExpense(request)
    }
    
    func updateExpense(id: String, name: String) async throws -> Bool {
        let request = ExpenseUpdateRequestDTO(
            strId: id,
            updates: ExpenseUpdateDataDTO(strName: name)
        )
        return try await remoteDataSource.updateExpense(request)
    }
}

