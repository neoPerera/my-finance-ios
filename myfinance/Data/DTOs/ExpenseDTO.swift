//
//  ExpenseDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct ExpenseDTO: Codable {
    let key: String
    let strName: String
    let dtmDate: String
    
    enum CodingKeys: String, CodingKey {
        case key
        case strName = "str_name"
        case dtmDate = "dtm_date"
    }
}

