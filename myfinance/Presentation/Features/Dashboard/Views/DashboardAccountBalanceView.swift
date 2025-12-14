//
//  DashboardAccountBalanceView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-10.
//

import SwiftUI
import Combine

struct DashboardAccountBalanceView: View {
    @StateObject private var viewModel: DashboardAccountBalanceViewModel

    init(viewModel: DashboardAccountBalanceViewModel? = nil) {
        if let viewModel = viewModel {
            _viewModel = StateObject(wrappedValue: viewModel)
        } else {
            _viewModel = StateObject(wrappedValue: DependencyContainer.shared.makeDashboardAccountBalanceViewModel())
        }
    }

    var body: some View {
        ScrollViewReader { scrollProxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // Modern Header
                    modernHeader(
                        title: "Account Balance",
                        icon: "wallet.pass.fill",
                        gradientColors: [.blue, .purple]
                    )
                    .padding(.horizontal)
                    .padding(.top, 8)

                    if viewModel.isLoading {
                        ForEach(0..<3) { idx in
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.gray.opacity(0.1))
                                .frame(height: 60)
                                .padding(.horizontal)
                                .id("placeholder-\(idx)")
                                .redacted(reason: .placeholder)
                        }
                    } else if viewModel.accounts.isEmpty {
                        VStack(spacing: 12) {
                            Text("No accounts found.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .id("empty")
                    } else {
                        ForEach(viewModel.accounts) { item in
                            AccountBalanceItemView(account: item)
                                .padding(.horizontal)
                                .id(item.id)
                        }
                    }

                }
                .padding(.bottom, 8)
            }
            .onChange(of: viewModel.accounts) {
                // Scroll to top whenever accounts change
                if let firstId = viewModel.accounts.first?.id {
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
                
                Text("\(viewModel.accounts.count) \(viewModel.accounts.count == 1 ? "account" : "accounts")")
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

// -----------------------------------------------------
// MARK: - ACCOUNT ITEM VIEW
// -----------------------------------------------------
struct AccountBalanceItemView: View {
    let account: AccountBalance

    var body: some View {
        HStack(spacing: 16) {
            // Icon
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.blue.opacity(0.2), Color.purple.opacity(0.2)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 50, height: 50)
                
                Image(systemName: "wallet.pass.fill")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.blue, .purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(account.accountName)
                    .font(.headline.weight(.semibold))
                    .foregroundColor(.primary)

                Text("LKR \(format(account.balance))")
                    .font(.subheadline.weight(.medium))
                    .foregroundColor(.secondary)
            }

            Spacer()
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

    private func format(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        formatter.maximumFractionDigits = 2
        return formatter.string(from: NSNumber(value: value)) ?? "0"
    }
}

#Preview {
    DashboardAccountBalanceView()
}

