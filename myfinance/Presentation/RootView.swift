//
//  RootView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct RootView: View {
    @StateObject private var authViewModel: AuthViewModel
    @State private var showSplash = true
    @StateObject private var toastService = ToastService.shared
    
    init(authViewModel: AuthViewModel) {
        _authViewModel = StateObject(wrappedValue: authViewModel)
    }

    var body: some View {
        ZStack {
            if showSplash {
                SplashView()
                    .task {
                        await authViewModel.validateUser()
                        showSplash = false
                    }
            } else {
                if authViewModel.isLoggedIn {
                    HomeView(viewModel: DependencyContainer.shared.makeHomeViewModel())
                } else {
                    LoginView(viewModel: DependencyContainer.shared.makeLoginViewModel())
                }
            }
          }
          .toast(service: toastService)
          .withEnvironmentBanner()
      }
}

#Preview {
    let container = DependencyContainer.shared
    RootView(authViewModel: container.makeAuthViewModel())
}

