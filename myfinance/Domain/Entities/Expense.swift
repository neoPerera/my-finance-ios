//
//  Expense.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct Expense: Identifiable, Equatable {
    let id: String
    let name: String
    let createdDate: String
    
    static func == (lhs: Expense, rhs: Expense) -> Bool {
        return lhs.id == rhs.id && lhs.name == rhs.name && lhs.createdDate == rhs.createdDate
    }
}

