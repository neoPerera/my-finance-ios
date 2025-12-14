//
//  DashboardAccountBalanceViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-10.
//

import SwiftUI
import Combine

@MainActor
final class DashboardAccountBalanceViewModel: ObservableObject {
    @Published var accounts: [AccountBalance] = []
    @Published var isLoading: Bool = false

    private let fetchAccountBalancesUseCase: FetchAccountBalancesUseCase
    private var fetchTask: Task<Void, Never>? = nil
    private(set) var hasFetchedOnce = false

    init(fetchAccountBalancesUseCase: FetchAccountBalancesUseCase) {
        self.fetchAccountBalancesUseCase = fetchAccountBalancesUseCase
    }

    func fetchDashboard() async {
        // Prevent multiple simultaneous fetches
        guard fetchTask == nil else { return }

        fetchTask = Task {
            isLoading = true
            defer {
                isLoading = false
                fetchTask = nil
                hasFetchedOnce = true
            }

            do {
                let result = try await fetchAccountBalancesUseCase.execute()
                accounts = result
            }
            catch is CancellationError { return }
            catch {
                print("Error fetching dashboard:", error)
            }
        }
    }

    func fetchDashboardForce() async {
        // Force refresh
        fetchTask?.cancel()
        fetchTask = nil
        await fetchDashboard()
    }
}

