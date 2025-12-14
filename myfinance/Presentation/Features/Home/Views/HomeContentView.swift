//
//  HomeContentView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct HomeContentView: View {
    @ObservedObject var viewModel: HomeViewModel
    let isSidebarOpen: Bool
    @State private var showTransactionForm = false

    var body: some View {
        Group {
            if let selectedId = viewModel.selectedMenuId,
               let menu = viewModel.menuItems.first(where: { $0.id == selectedId }) {
                switch menu.component {
                case "DashBoard": 
                    DashboardView(isSidebarOpen: isSidebarOpen)
                case "TransactionForm": 
                    // Show dashboard as background, transaction form will appear as sheet
                    DashboardView(isSidebarOpen: isSidebarOpen)
                        .sheet(isPresented: $showTransactionForm, onDismiss: {
                            // Reset to dashboard when sheet is dismissed
                            if let dashboardMenu = viewModel.menuItems.first(where: { $0.component == "DashBoard" }) {
                                viewModel.selectMenu(dashboardMenu)
                            }
                        }) {
                            NavigationStack {
                                TransactionFormView()
                            }
                        }
                        .onAppear {
                            showTransactionForm = true
                        }
                case "RefMasAccountsList": 
                    AccountListView()
                case "RefMasAccountsForm": 
                    NavigationStack {
                        AccountFormView()
                    }
                case "RefMasIncomeList": 
                    IncomeListView()
                case "RefMasIncomeForm": 
                    NavigationStack {
                        IncomeFormView()
                    }
                case "RefMasExpenseList": 
                    ExpenseListView()
                case "RefMasExpenseForm": 
                    NavigationStack {
                        ExpenseFormView()
                    }
                case "SettingsView": 
                    SettingsView()
                default: 
                    NotFoundView()
                }
            } else {
                DashboardView(isSidebarOpen: isSidebarOpen)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onChange(of: viewModel.selectedMenuId) { _, newValue in
            // Show transaction form sheet when TransactionForm menu is selected
            if let selectedId = newValue,
               let menu = viewModel.menuItems.first(where: { $0.id == selectedId }),
               menu.component == "TransactionForm" {
                showTransactionForm = true
            } else {
                showTransactionForm = false
            }
        }
    }
}

