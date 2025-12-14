//
//  IncomeListView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct IncomeListView: View {
    @StateObject private var viewModel: IncomeListViewModel
    @State private var showAddForm = false
    @State private var editingIncome: Income? = nil
    
    init(viewModel: IncomeListViewModel? = nil) {
        if let viewModel = viewModel {
            _viewModel = StateObject(wrappedValue: viewModel)
        } else {
            _viewModel = StateObject(wrappedValue: DependencyContainer.shared.makeIncomeListViewModel())
        }
    }
    
    var body: some View {
        ZStack {
            if viewModel.isLoading && viewModel.incomes.isEmpty {
                ProgressView()
            } else {
                VStack(spacing: 0) {
                    // Header
                    modernHeader
                        .padding(.horizontal)
                        .padding(.top, 16)
                    
                    // Add Button
                    HStack {
                        Button {
                            showAddForm = true
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "plus.circle.fill")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("Add New")
                                    .font(.headline.weight(.semibold))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(
                                LinearGradient(
                                    colors: [Color.blue, Color.purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(12)
                            .shadow(color: Color.blue.opacity(0.3), radius: 8, x: 0, y: 4)
                        }
                        .padding(.horizontal)
                        .padding(.top, 20)
                    }
                    
                    // Table/List
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(viewModel.incomes) { income in
                                IncomeRowView(
                                    income: income,
                                    viewModel: viewModel,
                                    editingIncome: $editingIncome
                                )
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 16)
                    }
                }
            }
        }
        .sheet(isPresented: $showAddForm, onDismiss: {
            // Refresh list when sheet is dismissed (after successful insert)
            Task { @MainActor in
                await viewModel.fetchIncomes()
            }
        }) {
            NavigationStack {
                IncomeFormView()
            }
        }
        .sheet(item: $editingIncome, onDismiss: {
            // Refresh list when edit sheet is dismissed (after successful update)
            Task { @MainActor in
                await viewModel.fetchIncomes()
            }
        }) { income in
            NavigationStack {
                IncomeEditView(income: income)
            }
        }
        .onAppear {
            if viewModel.incomes.isEmpty {
                Task {
                    await viewModel.fetchIncomes()
                }
            }
        }
        .refreshable {
            await viewModel.fetchIncomes()
        }
    }
    
    private var modernHeader: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            colors: [Color.green.opacity(0.15), Color.teal.opacity(0.15)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 56, height: 56)
                
                Image(systemName: "arrow.up.circle.fill")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.green, .teal],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Income Master")
                    .font(.title2.weight(.bold))
                    .foregroundColor(.primary)
                
                Text("Manage your income categories")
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
                        colors: [Color.green.opacity(0.2), Color.teal.opacity(0.2)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
        .shadow(color: Color.green.opacity(0.1), radius: 10, x: 0, y: 4)
    }
}

struct IncomeRowView: View {
    let income: Income
    @ObservedObject var viewModel: IncomeListViewModel
    @Binding var editingIncome: Income?
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.green.opacity(0.15))
                    .frame(width: 50, height: 50)
                
                Image(systemName: "arrow.up.circle.fill")
                    .font(.system(size: 24, weight: .medium))
                    .foregroundColor(.green)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(income.name)
                    .font(.headline.weight(.semibold))
                    .foregroundColor(.primary)
                
                HStack(spacing: 16) {
                    Label(income.id, systemImage: "number")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Label(income.createdDate, systemImage: "calendar")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            Button {
                editingIncome = income
            } label: {
                Text("Edit")
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.green)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.green.opacity(0.1))
                    .cornerRadius(8)
            }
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
    IncomeListView()
}

