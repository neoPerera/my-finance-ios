//
//  FormComponents.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct FormField: View {
    let title: String
    @Binding var value: String
    var placeholder: String = ""
    var keyboardType: UIKeyboardType = .default
    var isDisabled: Bool = false
    var onValueChange: ((String) -> Void)? = nil
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline.weight(.medium))
                .foregroundColor(.secondary)
            
            TextField(placeholder.isEmpty ? "Enter \(title.lowercased())" : placeholder, text: $value)
                .keyboardType(keyboardType)
                .padding(16)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)
                .disabled(isDisabled)
                .opacity(isDisabled ? 0.6 : 1.0)
                .onChange(of: value) { _, newValue in
                    onValueChange?(newValue)
                }
        }
    }
}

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
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.visible)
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
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.vertical, 12)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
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

