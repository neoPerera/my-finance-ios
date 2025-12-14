//
//  ExpenseFormView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct ExpenseFormView: View {
    @StateObject private var viewModel: ExpenseFormViewModel
    @SwiftUI.Environment(\.dismiss) var dismiss
    
    init(viewModel: ExpenseFormViewModel? = nil) {
        if let viewModel = viewModel {
            _viewModel = StateObject(wrappedValue: viewModel)
        } else {
            _viewModel = StateObject(wrappedValue: DependencyContainer.shared.makeExpenseFormViewModel())
        }
    }
    
    var body: some View {
        ZStack {
            if viewModel.isLoading && viewModel.id.isEmpty {
                ProgressView()
            } else {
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
                                value: $viewModel.id,
                                isDisabled: true
                            )
                            
                            // Name Field
                            FormField(
                                title: "Name",
                                value: $viewModel.name,
                                placeholder: "Enter expense name"
                            )
                            
                            // Submit Button
                            Button {
                                Task {
                                    await viewModel.submit()
                                    // Wait a bit to ensure the API call completes
                                    try? await Task.sleep(nanoseconds: 100_000_000) // 0.1 seconds
                                    if !viewModel.isLoading {
                                        dismiss()
                                    }
                                }
                            } label: {
                                HStack {
                                    if viewModel.isLoading {
                                        ProgressView().tint(.white)
                                    } else {
                                        Text("Submit")
                                            .font(.headline.weight(.semibold))
                                    }
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(
                                    LinearGradient(
                                        colors: viewModel.isFormValid ? [Color.red, Color.orange] : [Color.gray],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .foregroundColor(.white)
                                .cornerRadius(16)
                                .shadow(color: viewModel.isFormValid ? Color.red.opacity(0.3) : Color.clear, radius: 8, x: 0, y: 4)
                            }
                            .disabled(viewModel.isLoading || !viewModel.isFormValid)
                            .onChange(of: viewModel.id) { _, _ in
                                viewModel.validateForm()
                            }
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
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
        .onAppear {
            if viewModel.id.isEmpty {
                Task {
                    await viewModel.loadSequence()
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
                Text("Expense Master Form")
                    .font(.title2.weight(.bold))
                    .foregroundColor(.primary)
                
                Text("Add a new expense category")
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

#Preview {
    NavigationStack {
        ExpenseFormView()
    }
}

