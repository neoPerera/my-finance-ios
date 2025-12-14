//
//  DashboardRemoteDataSource.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol DashboardRemoteDataSourceProtocol {
    func fetchAccountBalances() async throws -> [AccountBalanceDTO]
    func fetchAccountExpenses() async throws -> [AccountExpenseDTO]
    func fetchAccountIncomes() async throws -> [AccountIncomeDTO]
    func fetchTransactions() async throws -> [TransactionDTO]
}

final class DashboardRemoteDataSource: DashboardRemoteDataSourceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchAccountBalances() async throws -> [AccountBalanceDTO] {
        return try await apiService.get("api/myfinance/dashboard/getdashboardaccountbalances")
    }
    
    func fetchAccountExpenses() async throws -> [AccountExpenseDTO] {
        return try await apiService.get("api/myfinance/dashboard/getdashboardaccountexpenses")
    }
    
    func fetchAccountIncomes() async throws -> [AccountIncomeDTO] {
        return try await apiService.get("api/myfinance/dashboard/getdashboardaccountincomes")
    }
    
    func fetchTransactions() async throws -> [TransactionDTO] {
        return try await apiService.get("api/myfinance/dashboard/getdashboardtransactions")
    }
}

