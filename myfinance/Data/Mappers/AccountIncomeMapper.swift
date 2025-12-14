//
//  AccountIncomeMapper.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct AccountIncomeMapper {
    static func toDomain(_ dto: AccountIncomeDTO) -> AccountIncome {
        return AccountIncome(
            id: UUID().uuidString,
            type: dto.type,
            value: dto.value
        )
    }
    
    static func toDomain(_ dtos: [AccountIncomeDTO]) -> [AccountIncome] {
        return dtos.map { toDomain($0) }
    }
}

