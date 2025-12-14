//
//  AccountMapper.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct AccountMapper {
    static func toDomain(_ dto: AccountDTO) -> Account {
        return Account(
            id: dto.key,
            name: dto.strName,
            createdDate: dto.dtmDate
        )
    }
    
    static func toDomain(_ dtos: [AccountDTO]) -> [Account] {
        return dtos.map { toDomain($0) }
    }
}

