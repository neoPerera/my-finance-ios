//
//  IncomeUpdateRequestDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct IncomeUpdateRequestDTO: Codable {
    let strId: String
    let updates: IncomeUpdateDataDTO
    
    enum CodingKeys: String, CodingKey {
        case strId = "str_id"
        case updates
    }
}

struct IncomeUpdateDataDTO: Codable {
    let strName: String
    
    enum CodingKeys: String, CodingKey {
        case strName = "str_name"
    }
}

