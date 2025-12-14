//
//  AccountSequenceResponseDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct AccountSequenceResponseDTO: Codable {
    let outputValue: String
    
    enum CodingKeys: String, CodingKey {
        case outputValue = "output_value"
    }
}

