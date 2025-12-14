//
//  AccountExpenseMapper.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct AccountExpenseMapper {
    static func toDomain(_ dto: AccountExpenseDTO) -> AccountExpense {
        return AccountExpense(
            id: UUID().uuidString,
            type: dto.type,
            value: dto.value
        )
    }
    
    static func toDomain(_ dtos: [AccountExpenseDTO]) -> [AccountExpense] {
        return dtos.map { toDomain($0) }
    }
}

