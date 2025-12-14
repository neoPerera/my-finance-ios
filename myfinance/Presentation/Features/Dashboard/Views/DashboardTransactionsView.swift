//
//  DashboardTransactionsView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI
import Combine

struct DashboardTransactionsView: View {
    @StateObject private var viewModel: DashboardTransactionsViewModel

    init(viewModel: DashboardTransactionsViewModel? = nil) {
        if let viewModel = viewModel {
            _viewModel = StateObject(wrappedValue: viewModel)
        } else {
            _viewModel = StateObject(wrappedValue: DependencyContainer.shared.makeDashboardTransactionsViewModel())
        }
    }

    var body: some View {
        ScrollViewReader { scrollProxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // Modern Header
                    modernHeader(
                        title: "Transactions",
                        icon: "doc.text.fill",
                        gradientColors: [.indigo, .blue]
                    )
                    .padding(.horizontal)
                    .padding(.top, 8)

                    if viewModel.isLoading {
                        ForEach(0..<5) { idx in
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.gray.opacity(0.1))
                                .frame(height: 80)
                                .padding(.horizontal)
                                .id("placeholder-\(idx)")
                                .redacted(reason: .placeholder)
                        }
                    }
                    else if viewModel.transactions.isEmpty {
                        VStack(spacing: 12) {
                            Text("No transactions found.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .id("empty")
                    }
                    else {
                        ForEach(viewModel.transactions) { transaction in
                            TransactionItemView(transaction: transaction)
                                .padding(.horizontal)
                                .id(transaction.id)
                        }
                    }

                }
                .padding(.bottom, 8)
            }
            .onChange(of: viewModel.transactions) {
                // Scroll to top whenever transactions change
                if let firstId = viewModel.transactions.first?.id {
                    withAnimation { scrollProxy.scrollTo(firstId, anchor: .top) }
                }
            }
        }
        .refreshable {
            await viewModel.fetchDashboardForce()
        }
        .onAppear {
            if !viewModel.hasFetchedOnce {
                Task { await viewModel.fetchDashboard() }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                EmptyView()
            }
        }
    }
    
    // Modern Header Component
    private func modernHeader(title: String, icon: String, gradientColors: [Color]) -> some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            colors: gradientColors.map { $0.opacity(0.15) },
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 56, height: 56)
                
                Image(systemName: icon)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(
                        LinearGradient(
                            colors: gradientColors,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.title2.weight(.bold))
                    .foregroundColor(.primary)
                
                Text("\(viewModel.transactions.count) \(viewModel.transactions.count == 1 ? "transaction" : "transactions")")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    LinearGradient(
                        colors: gradientColors.map { $0.opacity(0.2) },
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
        .shadow(color: gradientColors.first?.opacity(0.1) ?? Color.clear, radius: 10, x: 0, y: 4)
    }
}

struct TransactionItemView: View {
    let transaction: Transaction
    
    private var isPositive: Bool {
        // Check if amount is positive (assuming format like "LKR 1,000.00" or "+1,000.00")
        let amount = transaction.amount.trimmingCharacters(in: .whitespaces)
        return !amount.hasPrefix("-")
    }

    var body: some View {
        HStack(spacing: 16) {
            // Icon
            ZStack {
                Circle()
                    .fill(isPositive ? Color.green.opacity(0.15) : Color.red.opacity(0.15))
                    .frame(width: 50, height: 50)
                
                Image(systemName: isPositive ? "arrow.down.circle.fill" : "arrow.up.circle.fill")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundColor(isPositive ? .green : .red)
            }
            
            // Transaction details
            VStack(alignment: .leading, spacing: 6) {
                Text(transaction.account)
                    .font(.headline.weight(.semibold))
                    .foregroundColor(.primary)
                
                Text(transaction.name)
                    .font(.subheadline.weight(.regular))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
            
            Spacer()
            
            // Amount
            Text(transaction.amount)
                .font(.headline.weight(.semibold))
                .foregroundColor(isPositive ? .green : .red)
                .multilineTextAlignment(.trailing)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.gray.opacity(0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.1), lineWidth: 1)
        )
    }
}

#Preview {
    DashboardTransactionsView()
}

