//
//  AccountEditView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct AccountEditView: View {
    @StateObject private var viewModel: AccountEditViewModel
    @SwiftUI.Environment(\.dismiss) var dismiss
    
    init(account: Account) {
        _viewModel = StateObject(wrappedValue: AccountEditViewModel(account: account))
    }
    
    var body: some View {
        ZStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Modern Header
                    modernHeader
                        .padding(.horizontal)
                        .padding(.top, 16)
                    
                    // Form Card
                    VStack(spacing: 20) {
                        // ID Field
                        FormField(
                            title: "ID",
                            value: .constant(viewModel.account.id),
                            isDisabled: true
                        )
                        
                        // Created Date Field
                        FormField(
                            title: "Created Date",
                            value: .constant(viewModel.account.createdDate),
                            isDisabled: true
                        )
                        
                        // Name Field
                        FormField(
                            title: "Name",
                            value: $viewModel.name,
                            placeholder: "Enter account name"
                        )
                        
                        // Submit Button
                        Button {
                            Task {
                                await viewModel.submit()
                                if !viewModel.isLoading {
                                    dismiss()
                                }
                            }
                        } label: {
                            HStack {
                                if viewModel.isLoading {
                                    ProgressView().tint(.white)
                                } else {
                                    Text("Save")
                                        .font(.headline.weight(.semibold))
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(
                                LinearGradient(
                                    colors: viewModel.isFormValid ? [Color.blue, Color.purple] : [Color.gray],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(16)
                            .shadow(color: viewModel.isFormValid ? Color.blue.opacity(0.3) : Color.clear, radius: 8, x: 0, y: 4)
                        }
                        .disabled(viewModel.isLoading || !viewModel.isFormValid)
                        .onChange(of: viewModel.name) { _, _ in
                            viewModel.validateForm()
                        }
                    }
                    .padding(24)
                    .background(.ultraThinMaterial)
                    .cornerRadius(20)
                    .shadow(color: Color.black.opacity(0.1), radius: 20, x: 0, y: 10)
                    .padding(.horizontal)
                    
                    Spacer(minLength: 40)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Cancel") {
                    dismiss()
                }
            }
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
                
                Image(systemName: "pencil.circle.fill")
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
                Text("Edit Account")
                    .font(.title2.weight(.bold))
                    .foregroundColor(.primary)
                
                Text("Update account information")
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

#Preview {
    NavigationStack {
        AccountEditView(account: Account(id: "1", name: "Test Account", createdDate: "2024-01-01"))
    }
}

