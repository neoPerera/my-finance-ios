//
//  AccountListViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class AccountListViewModel: ObservableObject {
    @Published var accounts: [Account] = []
    @Published var isLoading: Bool = false
    
    private let fetchAccountsUseCase: FetchAccountsUseCase
    private var fetchTask: Task<Void, Never>?
    
    init(
        fetchAccountsUseCase: FetchAccountsUseCase,
        updateAccountUseCase: UpdateAccountUseCase
    ) {
        self.fetchAccountsUseCase = fetchAccountsUseCase
    }
    
    func fetchAccounts() async {
        // Cancel any existing fetch task
        fetchTask?.cancel()
        
        // Create a new task
        let task = Task { @MainActor in
            isLoading = true
            defer {
                isLoading = false
            }
            
            do {
                let result = try await fetchAccountsUseCase.execute()
                // Check if task was cancelled before updating
                try Task.checkCancellation()
                accounts = result
            } catch is CancellationError {
                // Silently handle cancellation - don't show error or update state
                return
            } catch {
                // Only show error if not cancelled
                if !Task.isCancelled {
                    ToastService.shared.show(message: "Failed to load accounts: \(error.localizedDescription)", type: .error)
                }
            }
        }
        
        fetchTask = task
        await task.value
        fetchTask = nil
    }
    
}

