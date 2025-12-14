//
//  Transaction.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct Transaction: Identifiable, Equatable {
    let id: String
    let account: String
    let name: String
    let amount: String
}

