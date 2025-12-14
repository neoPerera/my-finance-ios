//
//  AccountBalanceMapper.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct AccountBalanceMapper {
    static func toDomain(_ dto: AccountBalanceDTO) -> AccountBalance {
        return AccountBalance(
            id: UUID().uuidString,
            accountName: dto.accountName,
            balance: dto.accountBalance
        )
    }
    
    static func toDomain(_ dtos: [AccountBalanceDTO]) -> [AccountBalance] {
        return dtos.map { toDomain($0) }
    }
}

