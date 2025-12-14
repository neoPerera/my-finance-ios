//
//  DashboardView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct DashboardView: View {
    let isSidebarOpen: Bool
    @State private var selectedTab = 0
    @State private var showTransactionForm = false
    
    var body: some View {
        VStack(spacing: 0) {
            // TAB CONTENT
            ZStack {
                switch selectedTab {
                case 0:
                    DashboardAccountBalanceView()
                case 1:
                    DashboardAccountExpenseView()
                case 2:
                    DashboardAccountIncomeView()
                case 3:
                    DashboardTransactionsView()
                default:
                    Text("Unknown Tab")
                }
            }
            .disabled(isSidebarOpen)
            .blur(radius: isSidebarOpen ? 2 : 0)
            
            // CUSTOM TAB BAR
            HStack(spacing: 8) {
                TabBarButton(icon: "list.bullet", title: "Balance", isSelected: selectedTab == 0) {
                    selectedTab = 0
                }
                TabBarButton(icon: "chart.pie", title: "Expenses", isSelected: selectedTab == 1) {
                    selectedTab = 1
                }
                
                // Center Add Button
                AddTransactionButton {
                    showTransactionForm = true
                }
                
                TabBarButton(icon: "arrow.up.circle", title: "Incomes", isSelected: selectedTab == 2) {
                    selectedTab = 2
                }
                TabBarButton(icon: "doc.text", title: "Transactions", isSelected: selectedTab == 3) {
                    selectedTab = 3
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(Color(UIColor.systemBackground).shadow(radius: 2))
        }
        .edgesIgnoringSafeArea(.bottom)
        .sheet(isPresented: $showTransactionForm) {
            NavigationStack {
                TransactionFormView()
            }
        }
    }
}

struct TabBarButton: View {
    let icon: String
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                ZStack {
                    if isSelected {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color.blue.opacity(0.2), Color.purple.opacity(0.2)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 44, height: 44)
                    }
                    
                    Image(systemName: icon)
                        .font(.system(size: 20, weight: isSelected ? .semibold : .regular))
                        .foregroundStyle(
                            isSelected ?
                            LinearGradient(
                                colors: [.blue, .purple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ) :
                            LinearGradient(
                                colors: [.gray, .gray],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }
                
                Text(title)
                    .font(.caption.weight(isSelected ? .semibold : .regular))
                    .foregroundColor(isSelected ? .blue : .gray)
            }
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct AddTransactionButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.blue, Color.purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 56, height: 56)
                    .shadow(color: Color.blue.opacity(0.4), radius: 8, x: 0, y: 4)
                
                Image(systemName: "plus")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.white)
            }
            .padding(.vertical, 8)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

