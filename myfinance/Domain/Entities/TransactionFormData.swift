//
//  TransactionFormData.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct TransactionFormData {
    let id: String
    let amount: String
    let name: String
    let transactionType: String
    let transactionCategory: String
    let account: String
    let isDoubleEntry: Bool
    let account2: String?
}

