//
//  AccountUpdateRequestDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct AccountUpdateRequestDTO: Codable {
    let strId: String
    let updates: AccountUpdateDataDTO
    
    enum CodingKeys: String, CodingKey {
        case strId = "str_id"
        case updates
    }
}

struct AccountUpdateDataDTO: Codable {
    let strName: String
    
    enum CodingKeys: String, CodingKey {
        case strName = "str_name"
    }
}

