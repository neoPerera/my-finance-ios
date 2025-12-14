//
//  IncomeRemoteDataSource.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol IncomeRemoteDataSourceProtocol {
    func getSequence() async throws -> IncomeSequenceResponseDTO
    func fetchIncomes() async throws -> [IncomeDTO]
    func addIncome(_ request: IncomeAddRequestDTO) async throws -> Bool
    func updateIncome(_ request: IncomeUpdateRequestDTO) async throws -> Bool
}

final class IncomeRemoteDataSource: IncomeRemoteDataSourceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func getSequence() async throws -> IncomeSequenceResponseDTO {
        return try await apiService.get("api/myfinance/reference/ref-income/getSequence")
    }
    
    func fetchIncomes() async throws -> [IncomeDTO] {
        return try await apiService.get("api/myfinance/reference/ref-income/getincome")
    }
    
    func addIncome(_ request: IncomeAddRequestDTO) async throws -> Bool {
        struct AddResponse: Codable {
            let success: Bool?
        }
        let response: AddResponse = try await apiService.post("api/myfinance/reference/ref-income/add", body: request)
        return response.success ?? true
    }
    
    func updateIncome(_ request: IncomeUpdateRequestDTO) async throws -> Bool {
        // API might return empty response or success response
        do {
            struct UpdateResponse: Codable {
                let success: Bool?
                let message: String?
            }
            let response: UpdateResponse = try await apiService.post("api/myfinance/reference/ref-income/update", body: request)
            return response.success ?? true
        } catch let error as APIError {
            // If decoding failed but we got 200, it might be empty response
            if case .decodingFailed = error {
                // Empty response on 200 means success
                return true
            }
            throw error
        }
    }
}

