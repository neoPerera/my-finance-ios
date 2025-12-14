//
//  DashboardView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//
import SwiftUI
struct DashboardView: View {
    var body: some View {
        TabView {
            Tab("test",systemImage: "house"){
                Text("Hello, World! 3")
            }
            Tab("test 2",systemImage: "circle"){
                Text("Hello, World! 3")
            }
        }
    }
}

#Preview {
    DashboardView()
}
