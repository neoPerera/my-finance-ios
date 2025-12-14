//
//  EnvironmentSelectorView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

/// A view to manually select the environment (useful for testing)
/// This should only be available in Debug builds
struct EnvironmentSelectorView: View {
    @State private var selectedEnvironment: AppEnvironment
    @SwiftUI.Environment(\.dismiss) var dismiss
    
    init() {
        _selectedEnvironment = State(initialValue: EnvironmentManager.shared.currentEnvironment)
    }
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(AppEnvironment.allCases, id: \.self) { environment in
                        HStack {
                            Text(environment.displayName)
                            Spacer()
                            if selectedEnvironment == environment {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            selectedEnvironment = environment
                        }
                    }
                } header: {
                    Text("Select Environment")
                } footer: {
                    Text("Current API URL: \(selectedEnvironment.apiBaseURL)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Section {
                    Button("Reset to Default") {
                        EnvironmentManager.shared.resetToDefault()
                        selectedEnvironment = EnvironmentManager.shared.currentEnvironment
                    }
                    .foregroundColor(.orange)
                }
            }
            .navigationTitle("Environment")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        EnvironmentManager.shared.setEnvironment(selectedEnvironment)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

#Preview {
    EnvironmentSelectorView()
}

