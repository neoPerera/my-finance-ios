//
//  IncomeFormViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class IncomeFormViewModel: ObservableObject {
    @Published var id: String = ""
    @Published var name: String = ""
    @Published var isLoading: Bool = false
    @Published var isFormValid: Bool = false
    
    private let getSequenceUseCase: GetIncomeSequenceUseCase
    private let addIncomeUseCase: AddIncomeUseCase
    
    init(
        getSequenceUseCase: GetIncomeSequenceUseCase,
        addIncomeUseCase: AddIncomeUseCase
    ) {
        self.getSequenceUseCase = getSequenceUseCase
        self.addIncomeUseCase = addIncomeUseCase
    }
    
    func loadSequence() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            id = try await getSequenceUseCase.execute()
            validateForm()
        } catch {
            ToastService.shared.show(message: "Failed to load sequence: \(error.localizedDescription)", type: .error)
        }
    }
    
    func validateForm() {
        isFormValid = !id.isEmpty && !name.isEmpty
    }
    
    func submit() async {
        validateForm()
        guard isFormValid else {
            ToastService.shared.show(message: "Please fill all required fields", type: .error)
            return
        }
        
        isLoading = true
        defer { isLoading = false }
        
        let formData = IncomeFormData(id: id, name: name)
        
        do {
            _ = try await addIncomeUseCase.execute(formData)
            ToastService.shared.show(message: "Successfully saved", type: .success)
            resetForm()
        } catch {
            ToastService.shared.show(message: "Failed to save: \(error.localizedDescription)", type: .error)
        }
    }
    
    func resetForm() {
        Task {
            await loadSequence()
            name = ""
            validateForm()
        }
    }
}

