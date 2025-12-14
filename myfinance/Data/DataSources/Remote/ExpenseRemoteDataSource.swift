//
//  ExpenseRemoteDataSource.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol ExpenseRemoteDataSourceProtocol {
    func getSequence() async throws -> ExpenseSequenceResponseDTO
    func fetchExpenses() async throws -> [ExpenseDTO]
    func addExpense(_ request: ExpenseAddRequestDTO) async throws -> Bool
    func updateExpense(_ request: ExpenseUpdateRequestDTO) async throws -> Bool
}

final class ExpenseRemoteDataSource: ExpenseRemoteDataSourceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func getSequence() async throws -> ExpenseSequenceResponseDTO {
        return try await apiService.get("api/myfinance/reference/ref-expense/getSequence")
    }
    
    func fetchExpenses() async throws -> [ExpenseDTO] {
        return try await apiService.get("api/myfinance/reference/ref-expense/getexpense")
    }
    
    func addExpense(_ request: ExpenseAddRequestDTO) async throws -> Bool {
        struct AddResponse: Codable {
            let success: Bool?
        }
        let response: AddResponse = try await apiService.post("api/myfinance/reference/ref-expense/add", body: request)
        return response.success ?? true
    }
    
    func updateExpense(_ request: ExpenseUpdateRequestDTO) async throws -> Bool {
        // API might return empty response or success response
        do {
            struct UpdateResponse: Codable {
                let success: Bool?
                let message: String?
            }
            let response: UpdateResponse = try await apiService.post("api/myfinance/reference/ref-expense/update", body: request)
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

