//
//  DashboardAccountIncomeView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI
import Combine

struct DashboardAccountIncomeView: View {
    @StateObject private var viewModel: DashboardAccountIncomeViewModel

    init(viewModel: DashboardAccountIncomeViewModel? = nil) {
        if let viewModel = viewModel {
            _viewModel = StateObject(wrappedValue: viewModel)
        } else {
            _viewModel = StateObject(wrappedValue: DependencyContainer.shared.makeDashboardAccountIncomeViewModel())
        }
    }

    var body: some View {
        ScrollViewReader { scrollProxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // Modern Header
                    modernHeader(
                        title: "Incomes",
                        icon: "arrow.up.circle.fill",
                        gradientColors: [.green, .mint]
                    )
                    .padding(.horizontal)
                    .padding(.top, 8)

                    if viewModel.isLoading {
                        ForEach(0..<3) { idx in
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.green.opacity(0.1))
                                .frame(height: 60)
                                .padding(.horizontal)
                                .id(idx)
                                .redacted(reason: .placeholder)
                        }
                    }
                    else if viewModel.incomes.isEmpty {
                        VStack(spacing: 12) {
                            Text("No incomes found.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .id("empty")
                    }
                    else {
                        ForEach(viewModel.incomes) { item in
                            AccountIncomeItemView(income: item)
                                .padding(.horizontal)
                                .id(item.id)
                        }
                    }

                }
                .padding(.bottom, 8)
            }
            .onChange(of: viewModel.incomes) {
                // Scroll to top whenever incomes change
                if let firstId = viewModel.incomes.first?.id {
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
                
                Text("\(viewModel.incomes.count) \(viewModel.incomes.count == 1 ? "income" : "incomes")")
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

struct AccountIncomeItemView: View {
    let income: AccountIncome

    var body: some View {
        HStack(spacing: 16) {
            // Icon
            ZStack {
                Circle()
                    .fill(Color.green.opacity(0.15))
                    .frame(width: 50, height: 50)
                
                Image(systemName: "arrow.up.circle.fill")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundColor(.green)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(income.type)
                    .font(.headline.weight(.semibold))
                    .foregroundColor(.primary)

                Text("LKR \(format(income.value))")
                    .font(.subheadline.weight(.medium))
                    .foregroundColor(.green)
            }
            Spacer()
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.green.opacity(0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.green.opacity(0.15), lineWidth: 1)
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
    DashboardAccountIncomeView()
}

