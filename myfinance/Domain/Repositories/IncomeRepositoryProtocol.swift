//
//  IncomeRepositoryProtocol.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol IncomeRepositoryProtocol {
    func getSequence() async throws -> String
    func fetchIncomes() async throws -> [Income]
    func addIncome(_ data: IncomeFormData) async throws -> Bool
    func updateIncome(id: String, name: String) async throws -> Bool
}

