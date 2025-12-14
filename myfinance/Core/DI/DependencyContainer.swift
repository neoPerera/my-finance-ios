//
//  DependencyContainer.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

final class DependencyContainer {
    static let shared = DependencyContainer()
    
    // MARK: - Core Services
    private lazy var apiService: APIServiceProtocol = APIService.shared
    private lazy var keychainService: KeychainServiceProtocol = KeychainService.shared
    
    // MARK: - Data Sources
    private lazy var authRemoteDataSource: AuthRemoteDataSourceProtocol = {
        AuthRemoteDataSource(apiService: apiService)
    }()
    
    private lazy var menuRemoteDataSource: MenuRemoteDataSourceProtocol = {
        MenuRemoteDataSource(apiService: apiService)
    }()
    
    private lazy var dashboardRemoteDataSource: DashboardRemoteDataSourceProtocol = {
        DashboardRemoteDataSource(apiService: apiService)
    }()
    
    private lazy var tokenLocalDataSource: TokenLocalDataSourceProtocol = {
        TokenLocalDataSource(keychainService: keychainService)
    }()
    
    // MARK: - Repositories
    lazy var authRepository: AuthRepositoryProtocol = {
        AuthRepository(
            remoteDataSource: authRemoteDataSource,
            localDataSource: tokenLocalDataSource
        )
    }()
    
    lazy var menuRepository: MenuRepositoryProtocol = {
        MenuRepository(remoteDataSource: menuRemoteDataSource)
    }()
    
    lazy var dashboardRepository: DashboardRepositoryProtocol = {
        DashboardRepository(remoteDataSource: dashboardRemoteDataSource)
    }()
    
    // MARK: - Use Cases
    lazy var loginUseCase: LoginUseCase = {
        LoginUseCase(repository: authRepository)
    }()
    
    lazy var validateTokenUseCase: ValidateTokenUseCase = {
        ValidateTokenUseCase(repository: authRepository)
    }()
    
    lazy var logoutUseCase: LogoutUseCase = {
        LogoutUseCase(repository: authRepository)
    }()
    
    lazy var fetchMenuItemsUseCase: FetchMenuItemsUseCase = {
        FetchMenuItemsUseCase(repository: menuRepository)
    }()
    
    lazy var fetchAccountBalancesUseCase: FetchAccountBalancesUseCase = {
        FetchAccountBalancesUseCase(repository: dashboardRepository)
    }()
    
    lazy var fetchAccountExpensesUseCase: FetchAccountExpensesUseCase = {
        FetchAccountExpensesUseCase(repository: dashboardRepository)
    }()
    
    lazy var fetchAccountIncomesUseCase: FetchAccountIncomesUseCase = {
        FetchAccountIncomesUseCase(repository: dashboardRepository)
    }()
    
    lazy var fetchTransactionsUseCase: FetchTransactionsUseCase = {
        FetchTransactionsUseCase(repository: dashboardRepository)
    }()
    
    // MARK: - Transaction Data Sources
    private lazy var transactionRemoteDataSource: TransactionRemoteDataSourceProtocol = {
        TransactionRemoteDataSource(apiService: apiService)
    }()
    
    // MARK: - Transaction Repository
    lazy var transactionRepository: TransactionRepositoryProtocol = {
        TransactionRepository(remoteDataSource: transactionRemoteDataSource)
    }()
    
    // MARK: - Transaction Use Cases
    lazy var getTransactionSequenceUseCase: GetTransactionSequenceUseCase = {
        GetTransactionSequenceUseCase(repository: transactionRepository)
    }()
    
    lazy var getIncomeCategoriesUseCase: GetIncomeCategoriesUseCase = {
        GetIncomeCategoriesUseCase(repository: transactionRepository)
    }()
    
    lazy var getExpenseCategoriesUseCase: GetExpenseCategoriesUseCase = {
        GetExpenseCategoriesUseCase(repository: transactionRepository)
    }()
    
    lazy var submitTransactionUseCase: SubmitTransactionUseCase = {
        SubmitTransactionUseCase(repository: transactionRepository)
    }()
    
    // MARK: - Account Data Sources
    private lazy var accountRemoteDataSource: AccountRemoteDataSourceProtocol = {
        AccountRemoteDataSource(apiService: apiService)
    }()
    
    // MARK: - Account Repository
    lazy var accountRepository: AccountRepositoryProtocol = {
        AccountRepository(remoteDataSource: accountRemoteDataSource)
    }()
    
    // MARK: - Account Use Cases
    lazy var getAccountSequenceUseCase: GetAccountSequenceUseCase = {
        GetAccountSequenceUseCase(repository: accountRepository)
    }()
    
    lazy var fetchAccountsUseCase: FetchAccountsUseCase = {
        FetchAccountsUseCase(repository: accountRepository)
    }()
    
    lazy var addAccountUseCase: AddAccountUseCase = {
        AddAccountUseCase(repository: accountRepository)
    }()
    
    lazy var updateAccountUseCase: UpdateAccountUseCase = {
        UpdateAccountUseCase(repository: accountRepository)
    }()
    
    // MARK: - Income Data Sources
    private lazy var incomeRemoteDataSource: IncomeRemoteDataSourceProtocol = {
        IncomeRemoteDataSource(apiService: apiService)
    }()
    
    // MARK: - Income Repository
    lazy var incomeRepository: IncomeRepositoryProtocol = {
        IncomeRepository(remoteDataSource: incomeRemoteDataSource)
    }()
    
    // MARK: - Income Use Cases
    lazy var getIncomeSequenceUseCase: GetIncomeSequenceUseCase = {
        GetIncomeSequenceUseCase(repository: incomeRepository)
    }()
    
    lazy var fetchIncomesUseCase: FetchIncomesUseCase = {
        FetchIncomesUseCase(repository: incomeRepository)
    }()
    
    lazy var addIncomeUseCase: AddIncomeUseCase = {
        AddIncomeUseCase(repository: incomeRepository)
    }()
    
    lazy var updateIncomeUseCase: UpdateIncomeUseCase = {
        UpdateIncomeUseCase(repository: incomeRepository)
    }()
    
    // MARK: - Expense Data Sources
    private lazy var expenseRemoteDataSource: ExpenseRemoteDataSourceProtocol = {
        ExpenseRemoteDataSource(apiService: apiService)
    }()
    
    // MARK: - Expense Repository
    lazy var expenseRepository: ExpenseRepositoryProtocol = {
        ExpenseRepository(remoteDataSource: expenseRemoteDataSource)
    }()
    
    // MARK: - Expense Use Cases
    lazy var getExpenseSequenceUseCase: GetExpenseSequenceUseCase = {
        GetExpenseSequenceUseCase(repository: expenseRepository)
    }()
    
    lazy var fetchExpensesUseCase: FetchExpensesUseCase = {
        FetchExpensesUseCase(repository: expenseRepository)
    }()
    
    lazy var addExpenseUseCase: AddExpenseUseCase = {
        AddExpenseUseCase(repository: expenseRepository)
    }()
    
    lazy var updateExpenseUseCase: UpdateExpenseUseCase = {
        UpdateExpenseUseCase(repository: expenseRepository)
    }()
    
    // MARK: - View Models
    private lazy var authViewModel: AuthViewModel = {
        AuthViewModel(
            validateTokenUseCase: validateTokenUseCase,
            logoutUseCase: logoutUseCase,
            authRepository: authRepository
        )
    }()
    
    func makeAuthViewModel() -> AuthViewModel {
        return authViewModel
    }
    
    func makeLoginViewModel() -> LoginViewModel {
        LoginViewModel(
            loginUseCase: loginUseCase,
            validateTokenUseCase: validateTokenUseCase,
            authRepository: authRepository,
            authViewModel: authViewModel
        )
    }
    
    
    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(
            fetchMenuItemsUseCase: fetchMenuItemsUseCase,
            logoutUseCase: logoutUseCase,
            authViewModel: authViewModel
        )
    }
    
    func makeDashboardAccountBalanceViewModel() -> DashboardAccountBalanceViewModel {
        DashboardAccountBalanceViewModel(
            fetchAccountBalancesUseCase: fetchAccountBalancesUseCase
        )
    }
    
    func makeDashboardAccountExpenseViewModel() -> DashboardAccountExpenseViewModel {
        DashboardAccountExpenseViewModel(
            fetchAccountExpensesUseCase: fetchAccountExpensesUseCase
        )
    }
    
    func makeDashboardAccountIncomeViewModel() -> DashboardAccountIncomeViewModel {
        DashboardAccountIncomeViewModel(
            fetchAccountIncomesUseCase: fetchAccountIncomesUseCase
        )
    }
    
    func makeDashboardTransactionsViewModel() -> DashboardTransactionsViewModel {
        DashboardTransactionsViewModel(
            fetchTransactionsUseCase: fetchTransactionsUseCase
        )
    }
    
    func makeTransactionFormViewModel() -> TransactionFormViewModel {
        TransactionFormViewModel(
            getSequenceUseCase: getTransactionSequenceUseCase,
            getIncomeCategoriesUseCase: getIncomeCategoriesUseCase,
            getExpenseCategoriesUseCase: getExpenseCategoriesUseCase,
            submitTransactionUseCase: submitTransactionUseCase
        )
    }
    
    func makeAccountListViewModel() -> AccountListViewModel {
        AccountListViewModel(
            fetchAccountsUseCase: fetchAccountsUseCase,
            updateAccountUseCase: updateAccountUseCase // Still needed for init signature
        )
    }
    
    func makeAccountFormViewModel() -> AccountFormViewModel {
        AccountFormViewModel(
            getSequenceUseCase: getAccountSequenceUseCase,
            addAccountUseCase: addAccountUseCase
        )
    }
    
    func makeIncomeListViewModel() -> IncomeListViewModel {
        IncomeListViewModel(
            fetchIncomesUseCase: fetchIncomesUseCase
        )
    }
    
    func makeIncomeFormViewModel() -> IncomeFormViewModel {
        IncomeFormViewModel(
            getSequenceUseCase: getIncomeSequenceUseCase,
            addIncomeUseCase: addIncomeUseCase
        )
    }
    
    func makeExpenseListViewModel() -> ExpenseListViewModel {
        ExpenseListViewModel(
            fetchExpensesUseCase: fetchExpensesUseCase
        )
    }
    
    func makeExpenseFormViewModel() -> ExpenseFormViewModel {
        ExpenseFormViewModel(
            getSequenceUseCase: getExpenseSequenceUseCase,
            addExpenseUseCase: addExpenseUseCase
        )
    }
    
    private init() {}
}

