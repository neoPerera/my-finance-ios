
import Foundation
import SwiftUI

@MainActor
final class LoginViewModel: ObservableObject {
    @Published var username = ""
    @Published var password = ""
    @Published var errorMessage = ""
    @Published var isLoading = false
    
    private let authManager: AuthManagerProtocol
    
    init(authManager: AuthManagerProtocol) {
        self.authManager = authManager
    }
    
    func login() async {
        errorMessage = ""
        guard !username.isEmpty, !password.isEmpty else {
            errorMessage = "Please enter username & password"
            return
        }
        isLoading = true
        
        do {
            try await authManager.login(username: username, password: password)
        } catch {
            errorMessage = (error as? AuthError)?.errorDescription ?? "Login failed"
        }
        
        isLoading = false
    }
}

