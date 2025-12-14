//
//  CategoryResponseDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct CategoryResponseDTO: Codable {
    let strName: String
    let key: String
    
    enum CodingKeys: String, CodingKey {
        case strName = "str_name"
        case key
    }
}

