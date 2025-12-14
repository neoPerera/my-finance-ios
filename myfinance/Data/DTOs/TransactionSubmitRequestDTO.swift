//
//  TransactionSubmitRequestDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct TransactionSubmitRequestDTO: Codable {
    let strId: String
    let floatAmount: String
    let strName: String
    let strTransType: String
    let strTransCat: String
    let strAccount: String
    let isDoubleEntry: Bool
    let strAccount2: String?
    
    enum CodingKeys: String, CodingKey {
        case strId
        case floatAmount
        case strName
        case strTransType
        case strTransCat
        case strAccount
        case isDoubleEntry
        case strAccount2
    }
}

