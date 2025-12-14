//
//  AccountBalanceDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct AccountBalanceDTO: Codable {
    let accountName: String
    let accountBalance: Double
    
    enum CodingKeys: String, CodingKey {
        case accountName = "account_name"
        case accountBalance = "account_balance"
    }
}

