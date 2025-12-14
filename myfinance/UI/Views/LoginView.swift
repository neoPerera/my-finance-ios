import SwiftUI

struct LoginView: View {
    @StateObject private var vm: LoginViewModel
    
    init(authManager: AuthManagerProtocol) {
        _vm = StateObject(wrappedValue: LoginViewModel(authManager: authManager))
    }
    
    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                
                // App Name
                Text("MyFinance")
                    .font(.system(size: 36, weight: .bold))
                    .padding(.top, 30)
                
                Spacer(minLength: 10)
                
                // Username field
                VStack(alignment: .leading, spacing: 8) {
                    Text("Username")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    TextField("Enter username", text: $vm.username)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                        .textInputAutocapitalization(.never)
                }
                
                // Password field
                VStack(alignment: .leading, spacing: 8) {
                    Text("Password")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    SecureField("Enter password", text: $vm.password)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                }
                
                // Error
                if !vm.errorMessage.isEmpty {
                    Text(vm.errorMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                        .padding(.top, -10)
                }
                
                // Login Button
                Button {
                    Task { await vm.login() }
                } label: {
                    HStack {
                        if vm.isLoading {
                            ProgressView().tint(.white)
                        } else {
                            Text("Login")
                                .font(.headline)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .disabled(vm.isLoading)
                
                Spacer()
            }
            .padding(.horizontal)
        }
    }
}

#Preview("Dark Mode")  {
    let authManager = AuthManager()
    LoginView(authManager: authManager)
}
