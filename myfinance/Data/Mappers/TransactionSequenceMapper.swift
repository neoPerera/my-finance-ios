//
//  TransactionSequenceMapper.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct TransactionSequenceMapper {
    static func toDomain(_ dto: TransactionSequenceResponseDTO) -> TransactionSequence {
        return TransactionSequence(
            sequenceId: dto.sequenceId,
            transactionTypes: SelectOptionMapper.toDomain(dto.transTypes.first ?? []),
            accounts: SelectOptionMapper.toDomain(dto.accounts.first ?? [])
        )
    }
}

