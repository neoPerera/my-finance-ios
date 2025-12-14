//
//  ExpenseRepositoryProtocol.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol ExpenseRepositoryProtocol {
    func getSequence() async throws -> String
    func fetchExpenses() async throws -> [Expense]
    func addExpense(_ data: ExpenseFormData) async throws -> Bool
    func updateExpense(id: String, name: String) async throws -> Bool
}

