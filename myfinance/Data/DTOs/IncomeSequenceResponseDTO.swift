//
//  IncomeSequenceResponseDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct IncomeSequenceResponseDTO: Codable {
    let outputValue: String
    
    enum CodingKeys: String, CodingKey {
        case outputValue = "output_value"
    }
}

