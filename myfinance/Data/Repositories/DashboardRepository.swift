//
//  DashboardRepository.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class DashboardRepository: DashboardRepositoryProtocol {
    private let remoteDataSource: DashboardRemoteDataSourceProtocol
    
    init(remoteDataSource: DashboardRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }
    
    func fetchAccountBalances() async throws -> [AccountBalance] {
        let dtos = try await remoteDataSource.fetchAccountBalances()
        return AccountBalanceMapper.toDomain(dtos)
    }
    
    func fetchAccountExpenses() async throws -> [AccountExpense] {
        let dtos = try await remoteDataSource.fetchAccountExpenses()
        return AccountExpenseMapper.toDomain(dtos)
    }
    
    func fetchAccountIncomes() async throws -> [AccountIncome] {
        let dtos = try await remoteDataSource.fetchAccountIncomes()
        return AccountIncomeMapper.toDomain(dtos)
    }
    
    func fetchTransactions() async throws -> [Transaction] {
        let dtos = try await remoteDataSource.fetchTransactions()
        return TransactionMapper.toDomain(dtos)
    }
}

