

// -----------------------------------------------------
// MARK: - VIEWMODEL
// -----------------------------------------------------
@MainActor
final class DashboardAccountBalanceViewModel: ObservableObject {
    @Published var accounts: [AccountBalanceItemModel] = []
//    @Published var totalBalance: Double = 0
    @Published var isLoading: Bool = false

    private let apiService: APIService
    private var fetchTask: Task<Void, Never>? = nil
    private(set) var hasFetchedOnce = false

    init(apiService: APIService = APIService.shared) {
        self.apiService = apiService
    }

    func fetchDashboard() {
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
                let endpoint = "api/myfinance/dashboard/getdashboardaccountbalances"
                let result: [AccountBalanceItemModel] = try await apiService.get(endpoint)
                accounts = result
//                totalBalance = result.reduce(0) { $0 + $1.account_balance }
            }
            catch is CancellationError { return }
            catch {
                print("Error fetching dashboard:", error)
            }
        }
    }

    func fetchDashboardForce() {
        // Force refresh
        fetchTask?.cancel()
        fetchTask = nil
        fetchDashboard()
    }
}
