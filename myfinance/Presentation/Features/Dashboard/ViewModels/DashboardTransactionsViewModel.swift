//
//  DashboardTransactionsViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI
import Combine

@MainActor
final class DashboardTransactionsViewModel: ObservableObject {
    @Published var transactions: [Transaction] = []
    @Published var isLoading: Bool = false
    @Published var hasFetchedOnce: Bool = false

    private let fetchTransactionsUseCase: FetchTransactionsUseCase
    private var fetchTask: Task<Void, Never>? = nil

    init(fetchTransactionsUseCase: FetchTransactionsUseCase) {
        self.fetchTransactionsUseCase = fetchTransactionsUseCase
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
            let result = try await fetchTransactionsUseCase.execute()
            transactions = result
        }
        catch let apiError as APIError {
            if case .cancelled = apiError { return }
            ToastService.shared.show(message: apiError.errorDescription ?? "Unknown error", type: .error)
        }
        catch is CancellationError { return }
        catch {
            ToastService.shared.show(message: "Failed to load transactions: \(error.localizedDescription)", type: .error)
        }
    }
}

