//
//  AccountEditViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class AccountEditViewModel: ObservableObject {
    let account: Account
    @Published var name: String
    @Published var isLoading: Bool = false
    @Published var isFormValid: Bool = false
    
    private let updateAccountUseCase: UpdateAccountUseCase
    
    init(account: Account) {
        self.account = account
        self.name = account.name
        self.updateAccountUseCase = DependencyContainer.shared.updateAccountUseCase
        validateForm()
    }
    
    func validateForm() {
        isFormValid = !name.isEmpty && name != account.name
    }
    
    func submit() async {
        validateForm()
        guard isFormValid else {
            ToastService.shared.show(message: "Please enter a valid name", type: .error)
            return
        }
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            _ = try await updateAccountUseCase.execute(id: account.id, name: name)
            ToastService.shared.show(message: "Successfully saved", type: .success)
            // Wait a bit to ensure the API call completes
            try? await Task.sleep(nanoseconds: 100_000_000) // 0.1 seconds
        } catch {
            ToastService.shared.show(message: "Failed to save: \(error.localizedDescription)", type: .error)
        }
    }
}

