//
//  DashboardAccountExpenseView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-10.
//

import SwiftUI
import Combine

struct DashboardAccountExpenseView: View {
    @StateObject private var viewModel: DashboardAccountExpenseViewModel

    init(viewModel: DashboardAccountExpenseViewModel? = nil) {
        if let viewModel = viewModel {
            _viewModel = StateObject(wrappedValue: viewModel)
        } else {
            _viewModel = StateObject(wrappedValue: DependencyContainer.shared.makeDashboardAccountExpenseViewModel())
        }
    }

    var body: some View {
        ScrollViewReader { scrollProxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // Modern Header
                    modernHeader(
                        title: "Expenses",
                        icon: "arrow.down.circle.fill",
                        gradientColors: [.red, .orange]
                    )
                    .padding(.horizontal)
                    .padding(.top, 8)

                    if viewModel.isLoading {
                        ForEach(0..<3) { idx in
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.red.opacity(0.1))
                                .frame(height: 60)
                                .padding(.horizontal)
                                .id(idx)
                                .redacted(reason: .placeholder)
                        }
                    }
                    else if viewModel.expenses.isEmpty {
                        VStack(spacing: 12) {
                            Text("No expenses found.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .id("empty")
                    }
                    else {
                        ForEach(viewModel.expenses) { item in
                            AccountExpenseItemView(expense: item)
                                .padding(.horizontal)
                                .id(item.id)
                        }
                    }

                }
                .padding(.bottom, 8)
            }
            .onChange(of: viewModel.expenses.count) {
                // Scroll to top whenever list updates
                if let firstId = viewModel.expenses.first?.id {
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
                
                Text("\(viewModel.expenses.count) \(viewModel.expenses.count == 1 ? "expense" : "expenses")")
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

struct AccountExpenseItemView: View {
    let expense: AccountExpense

    var body: some View {
        HStack(spacing: 16) {
            // Icon
            ZStack {
                Circle()
                    .fill(Color.red.opacity(0.15))
                    .frame(width: 50, height: 50)
                
                Image(systemName: "arrow.down.circle.fill")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundColor(.red)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(expense.type)
                    .font(.headline.weight(.semibold))
                    .foregroundColor(.primary)

                Text("LKR \(format(expense.value))")
                    .font(.subheadline.weight(.medium))
                    .foregroundColor(.red)
            }
            Spacer()
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.red.opacity(0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.red.opacity(0.15), lineWidth: 1)
        )
    }

    private func format(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        formatter.maximumFractionDigits = 2
        return formatter.string(from: NSNumber(value: value)) ?? "0"
    }
}

#Preview {
    DashboardAccountExpenseView()
}

