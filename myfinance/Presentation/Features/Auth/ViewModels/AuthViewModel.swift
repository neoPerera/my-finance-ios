//
//  AuthViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class AuthViewModel: ObservableObject {
    @Published private(set) var isLoggedIn: Bool = false
    
    private let validateTokenUseCase: ValidateTokenUseCase
    private let logoutUseCase: LogoutUseCase
    private let authRepository: AuthRepositoryProtocol
    
    init(
        validateTokenUseCase: ValidateTokenUseCase,
        logoutUseCase: LogoutUseCase,
        authRepository: AuthRepositoryProtocol
    ) {
        self.validateTokenUseCase = validateTokenUseCase
        self.logoutUseCase = logoutUseCase
        self.authRepository = authRepository
        self.isLoggedIn = authRepository.isAuthenticated
    }
    
    func validateUser() async {
        guard authRepository.isAuthenticated else {
            isLoggedIn = false
            return
        }

        do {
            let isValid = try await validateTokenUseCase.execute()
            isLoggedIn = isValid
        } catch {
            isLoggedIn = false
        }
    }
    
    func setLoggedIn(_ value: Bool) {
        isLoggedIn = value
    }
    
    func logout() {
        logoutUseCase.execute()
        isLoggedIn = false
    }
}

