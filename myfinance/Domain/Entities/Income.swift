//
//  Income.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct Income: Identifiable, Equatable {
    let id: String
    let name: String
    let createdDate: String
    
    static func == (lhs: Income, rhs: Income) -> Bool {
        return lhs.id == rhs.id && lhs.name == rhs.name && lhs.createdDate == rhs.createdDate
    }
}

