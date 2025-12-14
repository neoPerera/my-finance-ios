//
//  AccountRemoteDataSource.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

protocol AccountRemoteDataSourceProtocol {
    func getSequence() async throws -> AccountSequenceResponseDTO
    func fetchAccounts() async throws -> [AccountDTO]
    func addAccount(_ request: AccountAddRequestDTO) async throws -> Bool
    func updateAccount(_ request: AccountUpdateRequestDTO) async throws -> Bool
}

final class AccountRemoteDataSource: AccountRemoteDataSourceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func getSequence() async throws -> AccountSequenceResponseDTO {
        return try await apiService.get("api/myfinance/reference/ref-accounts/getsequence")
    }
    
    func fetchAccounts() async throws -> [AccountDTO] {
        return try await apiService.get("api/myfinance/reference/ref-accounts/getaccounts")
    }
    
    func addAccount(_ request: AccountAddRequestDTO) async throws -> Bool {
        struct AddResponse: Codable {
            let success: Bool?
        }
        let response: AddResponse = try await apiService.post("api/myfinance/reference/ref-accounts/add", body: request)
        return response.success ?? true
    }
    
    func updateAccount(_ request: AccountUpdateRequestDTO) async throws -> Bool {
        // API might return empty response or success response
        // Try to decode success response, if fails assume success on 200 status
        do {
            struct UpdateResponse: Codable {
                let success: Bool?
                let message: String?
            }
            let response: UpdateResponse = try await apiService.post("api/myfinance/reference/ref-accounts/update", body: request)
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

