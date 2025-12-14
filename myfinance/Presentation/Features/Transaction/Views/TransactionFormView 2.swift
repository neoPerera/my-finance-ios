//
//  TransactionFormView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct TransactionFormView: View {
    @StateObject private var viewModel: TransactionFormViewModel
    @SwiftUI.Environment(\.dismiss) var dismiss
    @FocusState private var focusedField: Field?
    
    enum Field {
        case amount, name
    }
    
    init(viewModel: TransactionFormViewModel? = nil) {
        if let viewModel = viewModel {
            _viewModel = StateObject(wrappedValue: viewModel)
        } else {
            _viewModel = StateObject(wrappedValue: DependencyContainer.shared.makeTransactionFormViewModel())
        }
    }
    
    var body: some View {
        ZStack {
            if viewModel.isLoading && viewModel.transactionTypes.isEmpty {
                ProgressView()
            } else {
                ScrollView {
                    VStack(spacing: 24) {
                        // Modern Header
                        modernHeader
                            .padding(.horizontal)
                            .padding(.top, 16)
                        
                        // Basic Information Section
                        formSection(title: "Basic Information", icon: "info.circle.fill") {
                            // ID Field
                            FormField(
                                title: "Transaction ID",
                                value: $viewModel.id,
                                isDisabled: true
                            )
                            
                            // Amount Field
                            FormField(
                                title: "Amount",
                                value: $viewModel.amount,
                                keyboardType: .decimalPad,
                                onValueChange: { newValue in
                                    viewModel.formatAmount(newValue)
                                }
                            )
                            
                            // Reason Field
                            FormField(
                                title: "Reason",
                                value: $viewModel.name,
                                placeholder: "Enter transaction reason"
                            )
                        }
                        
                        // Account Information Section
                        formSection(title: "Account Details", icon: "creditcard.fill") {
                            // Account Selection
                            SelectField(
                                title: "Primary Account",
                                selectedValue: $viewModel.selectedAccount,
                                options: viewModel.accounts,
                                placeholder: "Select an account",
                                onSelect: { value in
                                    viewModel.onAccountSelected(value)
                                }
                            )
                            
                            // Double Entry Toggle
                            modernToggleField(
                                title: "Double Entry",
                                description: "Enable to add a second account",
                                isOn: $viewModel.isDoubleEntry,
                                onToggle: { value in
                                    viewModel.onDoubleEntryToggled(value)
                                }
                            )
                            
                            // Second Account (conditional with animation)
                            if viewModel.isDoubleEntry {
                                SelectField(
                                    title: "Second Account",
                                    selectedValue: $viewModel.selectedAccount2,
                                    options: viewModel.filteredAccounts2,
                                    placeholder: "Select second account",
                                    onSelect: { value in
                                        viewModel.selectedAccount2 = value
                                    }
                                )
                                .transition(.asymmetric(
                                    insertion: .move(edge: .top).combined(with: .opacity),
                                    removal: .move(edge: .top).combined(with: .opacity)
                                ))
                            }
                        }
                        
                        // Transaction Details Section
                        formSection(title: "Transaction Details", icon: "doc.text.fill") {
                            // Transaction Type Selection
                            SelectField(
                                title: "Transaction Type",
                                selectedValue: $viewModel.selectedTransactionType,
                                options: viewModel.transactionTypes,
                                placeholder: "Select transaction type",
                                onSelect: { value in
                                    Task {
                                        await viewModel.onTransactionTypeSelected(value)
                                    }
                                }
                            )
                            
                            // Category Selection
                            SelectField(
                                title: "Category",
                                selectedValue: $viewModel.selectedCategory,
                                options: viewModel.categories,
                                placeholder: "Select a category",
                                isDisabled: viewModel.isCategoryDisabled,
                                onSelect: { value in
                                    viewModel.selectedCategory = value
                                }
                            )
                        }
                        
                        // Submit Button
                        submitButton
                            .padding(.horizontal)
                            .padding(.bottom, 40)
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
            if viewModel.transactionTypes.isEmpty {
                Task {
                    await viewModel.loadInitialData()
                    viewModel.validateForm()
                }
            } else {
                viewModel.validateForm()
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
                
                Image(systemName: "plus.circle.fill")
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
                Text("New Transaction")
                    .font(.title2.weight(.bold))
                    .foregroundColor(.primary)
                
                Text("Create a new financial transaction")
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
    
    // Form Section Builder
    @ViewBuilder
    private func formSection<Content: View>(title: String, icon: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            // Section Header
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.blue, .purple],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                
                Text(title)
                    .font(.headline.weight(.semibold))
                    .foregroundColor(.primary)
                
                Spacer()
            }
            .padding(.horizontal, 4)
            
            // Section Content
            VStack(spacing: 16) {
                content()
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(.ultraThinMaterial)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.gray.opacity(0.1), lineWidth: 1)
            )
        }
        .padding(.horizontal)
    }
    
    // Modern Toggle Field
    @ViewBuilder
    private func modernToggleField(title: String, description: String, isOn: Binding<Bool>, onToggle: @escaping (Bool) -> Void) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.subheadline.weight(.medium))
                        .foregroundColor(.primary)
                    
                    Text(description)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Toggle("", isOn: isOn)
                    .toggleStyle(SwitchToggleStyle(tint: .blue))
                    .onChange(of: isOn.wrappedValue) { _, newValue in
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            onToggle(newValue)
                        }
                    }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.secondarySystemBackground))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(isOn.wrappedValue ? Color.blue.opacity(0.3) : Color.gray.opacity(0.2), lineWidth: 1)
                )
        )
    }
    
    // Submit Button
    private var submitButton: some View {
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
            HStack(spacing: 12) {
                if viewModel.isLoading {
                    ProgressView().tint(.white)
                } else {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 20, weight: .semibold))
                    Text("Submit Transaction")
                        .font(.headline.weight(.semibold))
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(
                LinearGradient(
                    colors: viewModel.isFormValid ? [Color.blue, Color.purple] : [Color.gray.opacity(0.5)],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .foregroundColor(.white)
            .cornerRadius(16)
            .shadow(color: viewModel.isFormValid ? Color.blue.opacity(0.4) : Color.clear, radius: 12, x: 0, y: 6)
        }
        .disabled(viewModel.isLoading || !viewModel.isFormValid)
        .scaleEffect(viewModel.isFormValid ? 1.0 : 0.98)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: viewModel.isFormValid)
        .onChange(of: viewModel.id) { _, _ in
            viewModel.validateForm()
        }
        .onChange(of: viewModel.amount) { _, _ in
            viewModel.validateForm()
        }
        .onChange(of: viewModel.name) { _, _ in
            viewModel.validateForm()
        }
        .onChange(of: viewModel.selectedTransactionType) { _, _ in
            viewModel.validateForm()
        }
        .onChange(of: viewModel.selectedCategory) { _, _ in
            viewModel.validateForm()
        }
        .onChange(of: viewModel.selectedAccount) { _, _ in
            viewModel.validateForm()
        }
        .onChange(of: viewModel.isDoubleEntry) { _, _ in
            viewModel.validateForm()
        }
        .onChange(of: viewModel.selectedAccount2) { _, _ in
            viewModel.validateForm()
        }
    }
}

// MARK: - Form Field Components
// FormField is now in Presentation/Common/FormComponents.swift

struct SelectField: View {
    let title: String
    @Binding var selectedValue: String
    let options: [SelectOption]
    let placeholder: String
    var isDisabled: Bool = false
    let onSelect: (String) -> Void
    
    @State private var showPicker = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline.weight(.medium))
                .foregroundColor(.secondary)
            
            Button {
                showPicker = true
            } label: {
                HStack(spacing: 12) {
                    Text(selectedValue.isEmpty ? placeholder : (options.first(where: { $0.value == selectedValue })?.label ?? selectedValue))
                        .font(.body)
                        .foregroundColor(selectedValue.isEmpty ? .secondary : .primary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Image(systemName: "chevron.down")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.secondary)
                        .rotationEffect(.degrees(showPicker ? 180 : 0))
                        .animation(.easeInOut(duration: 0.2), value: showPicker)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.secondarySystemBackground))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(selectedValue.isEmpty ? Color.gray.opacity(0.2) : Color.blue.opacity(0.3), lineWidth: 1)
                        )
                )
            }
            .disabled(isDisabled)
            .opacity(isDisabled ? 0.6 : 1.0)
        }
        .sheet(isPresented: $showPicker) {
            SelectPickerView(
                title: title,
                options: options,
                selectedValue: $selectedValue,
                onSelect: { value in
                    selectedValue = value
                    onSelect(value)
                    showPicker = false
                }
            )
        }
    }
}

struct ToggleField: View {
    let title: String
    @Binding var isOn: Bool
    let onToggle: (Bool) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline.weight(.medium))
                .foregroundColor(.secondary)
            
            Toggle("", isOn: $isOn)
                .toggleStyle(SwitchToggleStyle(tint: .blue))
                .onChange(of: isOn) { _, newValue in
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        onToggle(newValue)
                    }
                }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.secondarySystemBackground))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(isOn ? Color.blue.opacity(0.3) : Color.gray.opacity(0.2), lineWidth: 1)
                )
        )
    }
}

struct SelectPickerView: View {
    let title: String
    let options: [SelectOption]
    @Binding var selectedValue: String
    let onSelect: (String) -> Void
    
    @State private var searchText = ""
    @SwiftUI.Environment(\.dismiss) var dismiss
    
    var filteredOptions: [SelectOption] {
        if searchText.isEmpty {
            return options
        }
        return options.filter { $0.label.localizedCaseInsensitiveContains(searchText) }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Search Bar
                HStack(spacing: 12) {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.secondary)
                        .padding(.leading, 12)
                    
                    TextField("Search", text: $searchText)
                        .padding(.vertical, 12)
                        .padding(.trailing, 12)
                }
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)
                .padding(.horizontal)
                .padding(.top, 8)
                
                // Options List
                if filteredOptions.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 40))
                            .foregroundColor(.secondary.opacity(0.5))
                        Text("No results found")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(.top, 60)
                } else {
                    List(filteredOptions) { option in
                        Button {
                            onSelect(option.value)
                        } label: {
                            HStack(spacing: 12) {
                                Text(option.label)
                                    .font(.body)
                                    .foregroundColor(.primary)
                                
                                Spacer()
                                
                                if selectedValue == option.value {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.blue)
                                        .font(.system(size: 20))
                                }
                            }
                            .padding(.vertical, 4)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    TransactionFormView()
}

