//
//  TransactionRepositoryProtocol.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol TransactionRepositoryProtocol {
    func getSequence() async throws -> TransactionSequence
    func getIncomeCategories() async throws -> [SelectOption]
    func getExpenseCategories() async throws -> [SelectOption]
    func submitTransaction(_ data: TransactionFormData) async throws -> Bool
}

