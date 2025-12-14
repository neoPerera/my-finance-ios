//
//  TransactionMapper.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct TransactionMapper {
    static func toDomain(_ dto: TransactionDTO) -> Transaction {
        return Transaction(
            id: UUID().uuidString,
            account: dto.account,
            name: dto.name,
            amount: dto.intAmountChar
        )
    }
    
    static func toDomain(_ dtos: [TransactionDTO]) -> [Transaction] {
        return dtos.map { toDomain($0) }
    }
}

