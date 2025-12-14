//
//  TransactionRemoteDataSource.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol TransactionRemoteDataSourceProtocol {
    func getSequence() async throws -> TransactionSequenceResponseDTO
    func getIncomeCategories() async throws -> [CategoryResponseDTO]
    func getExpenseCategories() async throws -> [CategoryResponseDTO]
    func submitTransaction(_ request: TransactionSubmitRequestDTO) async throws -> Bool
}

final class TransactionRemoteDataSource: TransactionRemoteDataSourceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func getSequence() async throws -> TransactionSequenceResponseDTO {
        struct SequenceResponse: Codable {
            let sequenceId: String
            let transTypes: [[SelectOptionDTO]]
            let accounts: [[SelectOptionDTO]]
            
            enum CodingKeys: String, CodingKey {
                case sequenceId = "sequence_id"
                case transTypes = "trans_types"
                case accounts
            }
        }
        
        let response: SequenceResponse = try await apiService.get("api/myfinance/transaction/getsequence?type=id")
        return TransactionSequenceResponseDTO(
            sequenceId: response.sequenceId,
            transTypes: response.transTypes,
            accounts: response.accounts
        )
    }
    
    func getIncomeCategories() async throws -> [CategoryResponseDTO] {
        return try await apiService.get("api/myfinance/reference/ref-income/getincome")
    }
    
    func getExpenseCategories() async throws -> [CategoryResponseDTO] {
        return try await apiService.get("api/myfinance/reference/ref-expense/getexpense")
    }
    
    func submitTransaction(_ request: TransactionSubmitRequestDTO) async throws -> Bool {
        // API returns success response on 200 status
        struct SubmitResponse: Codable {
            let success: Bool?
            let message: String?
        }
        
        let response: SubmitResponse = try await apiService.post("api/myfinance/transaction/add", body: request)
        // If success field is present, use it; otherwise assume true (200 status means success)
        return response.success ?? true
    }
}

