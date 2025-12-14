//
//  TransactionFormViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class TransactionFormViewModel: ObservableObject {
    // Form Fields
    @Published var id: String = ""
    @Published var amount: String = ""
    @Published var name: String = ""
    @Published var selectedTransactionType: String = ""
    @Published var selectedCategory: String = ""
    @Published var selectedAccount: String = ""
    @Published var isDoubleEntry: Bool = false
    @Published var selectedAccount2: String = ""
    
    // Options
    @Published var transactionTypes: [SelectOption] = []
    @Published var accounts: [SelectOption] = []
    @Published var filteredAccounts2: [SelectOption] = []
    @Published var categories: [SelectOption] = []
    
    // State
    @Published var isLoading: Bool = false
    @Published var isCategoryDisabled: Bool = true
    @Published var isFormValid: Bool = false
    
    private let getSequenceUseCase: GetTransactionSequenceUseCase
    private let getIncomeCategoriesUseCase: GetIncomeCategoriesUseCase
    private let getExpenseCategoriesUseCase: GetExpenseCategoriesUseCase
    private let submitTransactionUseCase: SubmitTransactionUseCase
    
    init(
        getSequenceUseCase: GetTransactionSequenceUseCase,
        getIncomeCategoriesUseCase: GetIncomeCategoriesUseCase,
        getExpenseCategoriesUseCase: GetExpenseCategoriesUseCase,
        submitTransactionUseCase: SubmitTransactionUseCase
    ) {
        self.getSequenceUseCase = getSequenceUseCase
        self.getIncomeCategoriesUseCase = getIncomeCategoriesUseCase
        self.getExpenseCategoriesUseCase = getExpenseCategoriesUseCase
        self.submitTransactionUseCase = submitTransactionUseCase
    }
    
    func loadInitialData() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let sequence = try await getSequenceUseCase.execute()
            id = sequence.sequenceId
            transactionTypes = sequence.transactionTypes
            accounts = sequence.accounts
        } catch {
            ToastService.shared.show(message: "Failed to load form data: \(error.localizedDescription)", type: .error)
        }
    }
    
    func onTransactionTypeSelected(_ type: String) async {
        selectedTransactionType = type
        selectedCategory = ""
        categories = []
        isCategoryDisabled = true
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            if type == "INC" {
                categories = try await getIncomeCategoriesUseCase.execute()
            } else if type == "EXP" {
                categories = try await getExpenseCategoriesUseCase.execute()
            }
            isCategoryDisabled = false
        } catch {
            ToastService.shared.show(message: "Failed to load categories: \(error.localizedDescription)", type: .error)
        }
    }
    
    func onAccountSelected(_ account: String) {
        selectedAccount = account
        updateFilteredAccounts2()
    }
    
    func onDoubleEntryToggled(_ value: Bool) {
        isDoubleEntry = value
        if !value {
            selectedAccount2 = ""
        }
        updateFilteredAccounts2()
    }
    
    private func updateFilteredAccounts2() {
        if isDoubleEntry && !selectedAccount.isEmpty {
            filteredAccounts2 = accounts.filter { $0.value != selectedAccount }
        } else {
            filteredAccounts2 = []
        }
    }
    
    func formatAmount(_ input: String) {
        // Remove all non-numeric characters except decimal point
        let numericValue = input.replacingOccurrences(of: "[^0-9.]", with: "", options: .regularExpression)
        if let number = Double(numericValue) {
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            formatter.groupingSeparator = ","
            formatter.maximumFractionDigits = 2
            amount = formatter.string(from: NSNumber(value: number)) ?? ""
        } else {
            amount = numericValue
        }
    }
    
    func validateForm() -> Bool {
        var isValid = true
        
        if id.isEmpty || amount.isEmpty || name.isEmpty ||
           selectedTransactionType.isEmpty || selectedCategory.isEmpty ||
           selectedAccount.isEmpty {
            isValid = false
        }
        
        if isDoubleEntry && selectedAccount2.isEmpty {
            isValid = false
        }
        
        isFormValid = isValid
        return isValid
    }
    
    func submit() async {
        guard validateForm() else {
            ToastService.shared.show(message: "Please fill all required fields", type: .error)
            return
        }
        
        isLoading = true
        defer { isLoading = false }
        
        let formData = TransactionFormData(
            id: id,
            amount: amount,
            name: name,
            transactionType: selectedTransactionType,
            transactionCategory: selectedCategory,
            account: selectedAccount,
            isDoubleEntry: isDoubleEntry,
            account2: isDoubleEntry ? selectedAccount2 : nil
        )
        
        do {
            _ = try await submitTransactionUseCase.execute(formData)
            ToastService.shared.show(message: "Transaction saved successfully", type: .success)
            resetForm()
        } catch {
            ToastService.shared.show(message: "Failed to save transaction: \(error.localizedDescription)", type: .error)
        }
    }
    
    func resetForm() {
        Task {
            await loadInitialData()
            amount = ""
            name = ""
            selectedTransactionType = ""
            selectedCategory = ""
            selectedAccount = ""
            isDoubleEntry = false
            selectedAccount2 = ""
            categories = []
            filteredAccounts2 = []
            isCategoryDisabled = true
        }
    }
}

