//
//  AccountRepositoryProtocol.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol AccountRepositoryProtocol {
    func getSequence() async throws -> String
    func fetchAccounts() async throws -> [Account]
    func addAccount(_ data: AccountFormData) async throws -> Bool
    func updateAccount(id: String, name: String) async throws -> Bool
}

