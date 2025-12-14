//
//  TransactionRepository.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class TransactionRepository: TransactionRepositoryProtocol {
    private let remoteDataSource: TransactionRemoteDataSourceProtocol
    
    init(remoteDataSource: TransactionRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }
    
    func getSequence() async throws -> TransactionSequence {
        let dto = try await remoteDataSource.getSequence()
        return TransactionSequenceMapper.toDomain(dto)
    }
    
    func getIncomeCategories() async throws -> [SelectOption] {
        let dtos = try await remoteDataSource.getIncomeCategories()
        return SelectOptionMapper.toDomainFromCategory(dtos)
    }
    
    func getExpenseCategories() async throws -> [SelectOption] {
        let dtos = try await remoteDataSource.getExpenseCategories()
        return SelectOptionMapper.toDomainFromCategory(dtos)
    }
    
    func submitTransaction(_ data: TransactionFormData) async throws -> Bool {
        let request = TransactionSubmitRequestDTO(
            strId: data.id,
            floatAmount: data.amount,
            strName: data.name,
            strTransType: data.transactionType,
            strTransCat: data.transactionCategory,
            strAccount: data.account,
            isDoubleEntry: data.isDoubleEntry,
            strAccount2: data.account2
        )
        return try await remoteDataSource.submitTransaction(request)
    }
}

