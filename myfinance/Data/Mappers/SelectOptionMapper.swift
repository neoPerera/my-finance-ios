//
//  SelectOptionMapper.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct SelectOptionMapper {
    static func toDomain(_ dto: SelectOptionDTO) -> SelectOption {
        return SelectOption(
            id: dto.value,
            label: dto.label,
            value: dto.value
        )
    }
    
    static func toDomain(_ dtos: [SelectOptionDTO]) -> [SelectOption] {
        return dtos.map { toDomain($0) }
    }
    
    static func toDomainFromCategory(_ dto: CategoryResponseDTO) -> SelectOption {
        return SelectOption(
            id: dto.key,
            label: dto.strName,
            value: dto.key
        )
    }
    
    static func toDomainFromCategory(_ dtos: [CategoryResponseDTO]) -> [SelectOption] {
        return dtos.map { toDomainFromCategory($0) }
    }
}

