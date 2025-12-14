//
//  ExpenseListView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct ExpenseListView: View {
    @StateObject private var viewModel: ExpenseListViewModel
    @State private var showAddForm = false
    @State private var editingExpense: Expense? = nil
    
    init(viewModel: ExpenseListViewModel? = nil) {
        if let viewModel = viewModel {
            _viewModel = StateObject(wrappedValue: viewModel)
        } else {
            _viewModel = StateObject(wrappedValue: DependencyContainer.shared.makeExpenseListViewModel())
        }
    }
    
    var body: some View {
        ZStack {
            if viewModel.isLoading && viewModel.expenses.isEmpty {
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
                                    colors: [Color.red, Color.orange],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(12)
                            .shadow(color: Color.red.opacity(0.3), radius: 8, x: 0, y: 4)
                        }
                        .padding(.horizontal)
                        .padding(.top, 20)
                    }
                    
                    // Table/List
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(viewModel.expenses) { expense in
                                ExpenseRowView(
                                    expense: expense,
                                    viewModel: viewModel,
                                    editingExpense: $editingExpense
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
                await viewModel.fetchExpenses()
            }
        }) {
            NavigationStack {
                ExpenseFormView()
            }
        }
        .sheet(item: $editingExpense, onDismiss: {
            // Refresh list when edit sheet is dismissed (after successful update)
            Task { @MainActor in
                await viewModel.fetchExpenses()
            }
        }) { expense in
            NavigationStack {
                ExpenseEditView(expense: expense)
            }
        }
        .onAppear {
            if viewModel.expenses.isEmpty {
                Task {
                    await viewModel.fetchExpenses()
                }
            }
        }
        .refreshable {
            await viewModel.fetchExpenses()
        }
    }
    
    private var modernHeader: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            colors: [Color.red.opacity(0.15), Color.orange.opacity(0.15)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 56, height: 56)
                
                Image(systemName: "arrow.down.circle.fill")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.red, .orange],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Expense Master")
                    .font(.title2.weight(.bold))
                    .foregroundColor(.primary)
                
                Text("Manage your expense categories")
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
                        colors: [Color.red.opacity(0.2), Color.orange.opacity(0.2)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
        .shadow(color: Color.red.opacity(0.1), radius: 10, x: 0, y: 4)
    }
}

struct ExpenseRowView: View {
    let expense: Expense
    @ObservedObject var viewModel: ExpenseListViewModel
    @Binding var editingExpense: Expense?
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.red.opacity(0.15))
                    .frame(width: 50, height: 50)
                
                Image(systemName: "arrow.down.circle.fill")
                    .font(.system(size: 24, weight: .medium))
                    .foregroundColor(.red)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(expense.name)
                    .font(.headline.weight(.semibold))
                    .foregroundColor(.primary)
                
                HStack(spacing: 16) {
                    Label(expense.id, systemImage: "number")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Label(expense.createdDate, systemImage: "calendar")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            Button {
                editingExpense = expense
            } label: {
                Text("Edit")
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.red)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.red.opacity(0.1))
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
    ExpenseListView()
}

