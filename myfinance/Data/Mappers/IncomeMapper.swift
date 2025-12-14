//
//  IncomeMapper.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct IncomeMapper {
    static func toDomain(_ dto: IncomeDTO) -> Income {
        return Income(
            id: dto.key,
            name: dto.strName,
            createdDate: dto.dtmDate
        )
    }
    
    static func toDomain(_ dtos: [IncomeDTO]) -> [Income] {
        return dtos.map { toDomain($0) }
    }
}

