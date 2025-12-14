//
//  ExpenseUpdateRequestDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct ExpenseUpdateRequestDTO: Codable {
    let strId: String
    let updates: ExpenseUpdateDataDTO
    
    enum CodingKeys: String, CodingKey {
        case strId = "str_id"
        case updates
    }
}

struct ExpenseUpdateDataDTO: Codable {
    let strName: String
    
    enum CodingKeys: String, CodingKey {
        case strName = "str_name"
    }
}

