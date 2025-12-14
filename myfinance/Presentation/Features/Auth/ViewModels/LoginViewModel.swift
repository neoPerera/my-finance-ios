//
//  LoginViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class LoginViewModel: ObservableObject {
    @Published var username: String = ""
    @Published var password: String = ""
    @Published var errorMessage: String = ""
    @Published var isLoading: Bool = false
    
    private let loginUseCase: LoginUseCase
    private let validateTokenUseCase: ValidateTokenUseCase
    private let authRepository: AuthRepositoryProtocol
    private let authViewModel: AuthViewModel
    
    init(
        loginUseCase: LoginUseCase,
        validateTokenUseCase: ValidateTokenUseCase,
        authRepository: AuthRepositoryProtocol,
        authViewModel: AuthViewModel
    ) {
        self.loginUseCase = loginUseCase
        self.validateTokenUseCase = validateTokenUseCase
        self.authRepository = authRepository
        self.authViewModel = authViewModel
    }
    
    var isAuthenticated: Bool {
        return authRepository.isAuthenticated
    }
    
    func login() async {
        errorMessage = ""
        guard !username.isEmpty, !password.isEmpty else {
            errorMessage = "Please enter username & password"
            return
        }
        isLoading = true
        
        do {
            _ = try await loginUseCase.execute(username: username, password: password)
            // Update auth state after successful login
            authViewModel.setLoggedIn(true)
        }
        catch let apiError as APIError {
            ToastService.shared.show(message: apiError.errorDescription ?? "Unknown error", type: .error)
        }
        catch {
            errorMessage = (error as? AuthError)?.errorDescription ?? "Login failed"
        }
        
        isLoading = false
    }
}

