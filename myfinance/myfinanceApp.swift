//
//  myfinanceApp.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

@main
struct MyFinanceApp: App {
    private let dependencyContainer = DependencyContainer.shared
    
    var body: some Scene {
        WindowGroup {
            RootView(authViewModel: dependencyContainer.makeAuthViewModel())
        }
    }
}
