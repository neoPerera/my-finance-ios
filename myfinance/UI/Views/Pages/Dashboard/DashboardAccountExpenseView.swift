//
//  DashboardAccountExpenseView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-10.
//


//
//  DashboardAccountExpenseView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-09.
//

import SwiftUI
import Combine

// -----------------------------------------------------
// MARK: - MODEL
// -----------------------------------------------------
struct AccountExpenseItemModel: Identifiable, Codable {
    let id = UUID()
    let type: String
    let value: Double
}

// -----------------------------------------------------
// MARK: - VIEWMODEL
// -----------------------------------------------------
@MainActor
final class DashboardAccountExpenseViewModel: ObservableObject {
    @Published var expenses: [AccountExpenseItemModel] = []
    @Published var totalExpense: Double = 0
    @Published var isLoading: Bool = false

    private let apiService: APIService
    private var fetchTask: Task<Void, Never>? = nil

    init(apiService: APIService = APIService.shared) {
        self.apiService = apiService
    }

    func fetchDashboard() {
        // Cancel previous fetch to avoid multiple calls
        fetchTask?.cancel()
        fetchTask = Task {
            await fetchDashboardAsync()
        }
    }

    private func fetchDashboardAsync() async {
        isLoading = true
        defer { isLoading = false }

        do {
            let endpoint = "api/myfinance/dashboard/getdashboardaccountexpenses"
            let result: [AccountExpenseItemModel] = try await apiService.get(endpoint)

            expenses = result
            totalExpense = result.reduce(0) { $0 + $1.value }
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

// -----------------------------------------------------
// MARK: - EXPENSE ITEM VIEW
// -----------------------------------------------------
struct AccountExpenseItem: View {
    let model: AccountExpenseItemModel

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(model.type)
                    .font(.headline)
                Text("LKR \(format(model.value))")
                    .font(.subheadline)
                    .foregroundColor(.red)
            }
            Spacer()
        }
        .padding()
        .background(Color.red.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private func format(_ value: Double) -> String {
        let f = NumberFormatter()
        f.numberStyle = .decimal
        f.groupingSeparator = ","
        return f.string(from: NSNumber(value: value)) ?? "0"
    }
}

// -----------------------------------------------------
// MARK: - DASHBOARD VIEW
// -----------------------------------------------------
struct DashboardAccountExpenseView: View {

    @StateObject private var vm = DashboardAccountExpenseViewModel()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                // TOTAL EXPENSE HEADER
                if vm.isLoading {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.red.opacity(0.1))
                        .frame(height: 80)
                        .redacted(reason: .placeholder)
                        .padding(.horizontal)
                } else {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Total Expense")
                            .font(.headline)
                        Text("LKR \(format(vm.totalExpense))")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.red)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.red.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(.horizontal)
                }

                // EXPENSE LIST
                VStack(alignment: .leading, spacing: 16) {
                    Text("Expenses")
                        .font(.title3.bold())
                        .padding(.horizontal)

                    if vm.isLoading {
                        ForEach(0..<3) { _ in
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.red.opacity(0.1))
                                .frame(height: 60)
                                .padding(.horizontal)
                                .redacted(reason: .placeholder)
                        }
                    } else {
                        ForEach(vm.expenses) { item in
                            AccountExpenseItem(model: item)
                                .padding(.horizontal)
                        }
                    }
                }
            }
        }
        .refreshable {
            vm.fetchDashboard()
        }
        .onAppear {
            // Safe lifecycle-aware API call
            vm.fetchDashboard()
        }
        .navigationTitle("Expenses")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func format(_ value: Double) -> String {
        let f = NumberFormatter()
        f.numberStyle = .decimal
        f.groupingSeparator = ","
        return f.string(from: NSNumber(value: value)) ?? "0"
    }
}

#Preview {
    DashboardAccountExpenseView()
}
