//
//  AccountListView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct AccountListView: View {
    @StateObject private var viewModel: AccountListViewModel
    @State private var showAddForm = false
    @State private var editingAccount: Account? = nil
    
    init(viewModel: AccountListViewModel? = nil) {
        if let viewModel = viewModel {
            _viewModel = StateObject(wrappedValue: viewModel)
        } else {
            _viewModel = StateObject(wrappedValue: DependencyContainer.shared.makeAccountListViewModel())
        }
    }
    
    var body: some View {
        ZStack {
            if viewModel.isLoading && viewModel.accounts.isEmpty {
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
                            ForEach(viewModel.accounts) { account in
                                AccountRowView(
                                    account: account,
                                    viewModel: viewModel,
                                    editingAccount: $editingAccount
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
                await viewModel.fetchAccounts()
            }
        }) {
            NavigationStack {
                AccountFormView()
            }
        }
        .sheet(item: $editingAccount, onDismiss: {
            // Refresh list when edit sheet is dismissed (after successful update)
            Task { @MainActor in
                await viewModel.fetchAccounts()
            }
        }) { account in
            NavigationStack {
                AccountEditView(account: account)
            }
        }
        .onAppear {
            if viewModel.accounts.isEmpty {
                Task {
                    await viewModel.fetchAccounts()
                }
            }
        }
        .refreshable {
            await viewModel.fetchAccounts()
        }
    }
    
    private var modernHeader: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            colors: [Color.blue.opacity(0.15), Color.purple.opacity(0.15)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 56, height: 56)
                
                Image(systemName: "person.2.fill")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.blue, .purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Accounts Master")
                    .font(.title2.weight(.bold))
                    .foregroundColor(.primary)
                
                Text("Manage your accounts")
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
                        colors: [Color.blue.opacity(0.2), Color.purple.opacity(0.2)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
        .shadow(color: Color.blue.opacity(0.1), radius: 10, x: 0, y: 4)
    }
}

struct AccountRowView: View {
    let account: Account
    @ObservedObject var viewModel: AccountListViewModel
    @Binding var editingAccount: Account?
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.blue.opacity(0.15))
                    .frame(width: 50, height: 50)
                
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 24, weight: .medium))
                    .foregroundColor(.blue)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(account.name)
                    .font(.headline.weight(.semibold))
                    .foregroundColor(.primary)
                
                HStack(spacing: 16) {
                    Label(account.id, systemImage: "number")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Label(account.createdDate, systemImage: "calendar")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            Button {
                editingAccount = account
            } label: {
                Text("Edit")
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.blue)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.blue.opacity(0.1))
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
    AccountListView()
}

