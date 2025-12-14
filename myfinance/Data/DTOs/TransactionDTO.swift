//
//  TransactionDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct TransactionDTO: Codable {
    let account: String
    let name: String
    let intAmountChar: String
    
    enum CodingKeys: String, CodingKey {
        case account
        case name
        case intAmountChar = "int_amount_char"
    }
}

