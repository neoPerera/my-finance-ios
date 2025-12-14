//
//  DashboardAccountExpenseViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-10.
//

import SwiftUI
import Combine

@MainActor
final class DashboardAccountExpenseViewModel: ObservableObject {
    @Published var expenses: [AccountExpense] = []
    @Published var isLoading: Bool = false
    @Published var hasFetchedOnce: Bool = false

    private let fetchAccountExpensesUseCase: FetchAccountExpensesUseCase
    private var fetchTask: Task<Void, Never>? = nil

    init(fetchAccountExpensesUseCase: FetchAccountExpensesUseCase) {
        self.fetchAccountExpensesUseCase = fetchAccountExpensesUseCase
    }

    func fetchDashboard() async {
        fetchTask?.cancel()
        fetchTask = Task { await fetchDashboardAsync() }
    }

    func fetchDashboardForce() async {
        await fetchDashboardAsync()
    }

    private func fetchDashboardAsync() async {
        isLoading = true
        defer {
            isLoading = false
            hasFetchedOnce = true
        }

        do {
            let result = try await fetchAccountExpensesUseCase.execute()
            expenses = result
        }
        catch let apiError as APIError {
            if case .cancelled = apiError { return }
            print("API Error:", apiError)
        }
        catch is CancellationError { return }
        catch {
            print("Unknown Error:", error)
        }
    }
}

