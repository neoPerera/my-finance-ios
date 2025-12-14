//
//  Account.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct Account: Identifiable, Equatable {
    let id: String
    let name: String
    let createdDate: String
    
    static func == (lhs: Account, rhs: Account) -> Bool {
        return lhs.id == rhs.id && lhs.name == rhs.name && lhs.createdDate == rhs.createdDate
    }
}

