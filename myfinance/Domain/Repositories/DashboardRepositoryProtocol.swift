//
//  DashboardRepositoryProtocol.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol DashboardRepositoryProtocol {
    func fetchAccountBalances() async throws -> [AccountBalance]
    func fetchAccountExpenses() async throws -> [AccountExpense]
    func fetchAccountIncomes() async throws -> [AccountIncome]
    func fetchTransactions() async throws -> [Transaction]
}

