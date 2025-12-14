//
//  ExpenseMapper.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct ExpenseMapper {
    static func toDomain(_ dto: ExpenseDTO) -> Expense {
        return Expense(
            id: dto.key,
            name: dto.strName,
            createdDate: dto.dtmDate
        )
    }
    
    static func toDomain(_ dtos: [ExpenseDTO]) -> [Expense] {
        return dtos.map { toDomain($0) }
    }
}

