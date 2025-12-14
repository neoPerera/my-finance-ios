//
//  ExpenseEditViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class ExpenseEditViewModel: ObservableObject {
    let expense: Expense
    @Published var name: String
    @Published var isLoading: Bool = false
    @Published var isFormValid: Bool = false
    
    private let updateExpenseUseCase: UpdateExpenseUseCase
    
    init(expense: Expense) {
        self.expense = expense
        self.name = expense.name
        self.updateExpenseUseCase = DependencyContainer.shared.updateExpenseUseCase
        validateForm()
    }
    
    func validateForm() {
        isFormValid = !name.isEmpty && name != expense.name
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
            _ = try await updateExpenseUseCase.execute(id: expense.id, name: name)
            ToastService.shared.show(message: "Successfully saved", type: .success)
            // Wait a bit to ensure the API call completes
            try? await Task.sleep(nanoseconds: 100_000_000) // 0.1 seconds
        } catch {
            ToastService.shared.show(message: "Failed to save: \(error.localizedDescription)", type: .error)
        }
    }
}

