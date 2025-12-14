//
//  TransactionSequenceResponseDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct TransactionSequenceResponseDTO: Codable {
    let sequenceId: String
    let transTypes: [[SelectOptionDTO]]
    let accounts: [[SelectOptionDTO]]
    
    enum CodingKeys: String, CodingKey {
        case sequenceId = "sequence_id"
        case transTypes = "trans_types"
        case accounts
    }
}

struct SelectOptionDTO: Codable {
    let label: String
    let value: String
}

