//
//  DashboardAccountIncomeViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI
import Combine

@MainActor
final class DashboardAccountIncomeViewModel: ObservableObject {
    @Published var incomes: [AccountIncome] = []
    @Published var isLoading: Bool = false
    @Published var hasFetchedOnce: Bool = false

    private let fetchAccountIncomesUseCase: FetchAccountIncomesUseCase
    private var fetchTask: Task<Void, Never>? = nil

    init(fetchAccountIncomesUseCase: FetchAccountIncomesUseCase) {
        self.fetchAccountIncomesUseCase = fetchAccountIncomesUseCase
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
            let result = try await fetchAccountIncomesUseCase.execute()
            incomes = result
        }
        catch let apiError as APIError {
            if case .cancelled = apiError { return }
            ToastService.shared.show(message: apiError.errorDescription ?? "Unknown error", type: .error)
        }
        catch is CancellationError { return }
        catch {
            ToastService.shared.show(message: "Failed to load incomes: \(error.localizedDescription)", type: .error)
        }
    }
}

