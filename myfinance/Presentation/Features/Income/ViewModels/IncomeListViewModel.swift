//
//  IncomeListViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class IncomeListViewModel: ObservableObject {
    @Published var incomes: [Income] = []
    @Published var isLoading: Bool = false
    
    private let fetchIncomesUseCase: FetchIncomesUseCase
    private var fetchTask: Task<Void, Never>?
    
    init(
        fetchIncomesUseCase: FetchIncomesUseCase
    ) {
        self.fetchIncomesUseCase = fetchIncomesUseCase
    }
    
    func fetchIncomes() async {
        // Cancel any existing fetch task
        fetchTask?.cancel()
        
        // Create a new task
        let task = Task { @MainActor in
            isLoading = true
            defer {
                isLoading = false
            }
            
            do {
                let result = try await fetchIncomesUseCase.execute()
                // Check if task was cancelled before updating
                try Task.checkCancellation()
                incomes = result
            } catch is CancellationError {
                // Silently handle cancellation - don't show error or update state
                return
            } catch {
                // Only show error if not cancelled
                if !Task.isCancelled {
                    ToastService.shared.show(message: "Failed to load incomes: \(error.localizedDescription)", type: .error)
                }
            }
        }
        
        fetchTask = task
        await task.value
        fetchTask = nil
    }
}

