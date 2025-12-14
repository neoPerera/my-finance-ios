import Foundation
import Combine

final class AuthManager: ObservableObject, AuthManagerProtocol {
    @Published private(set) var isLoggedIn: Bool = false
    
    private let apiService: APIServiceProtocol
    private let keychainService: KeychainService
    private let baseURL: String
    
    init(apiService: APIService = APIService.shared,
         keychain: KeychainService = KeychainService.shared,
         baseURL: String = AppConfig.apiBaseURL) {
        self.apiService = apiService
        self.keychainService = keychain
        self.baseURL = baseURL
        self.isLoggedIn = keychain.getToken() != nil
    }
    
    func login(username: String, password: String) async throws {
        struct LoginBody: Codable {
            let username: String
            let password: String
        }
        
        let url = "\(baseURL)api/main/login"
        let body = LoginBody(username: username, password: password)
        
        do {
            let response: LoginResponse = try await apiService.post(url, body: body)
            
            guard response.success else {
                throw AuthError.serverError(response.message)
            }
            
            keychainService.saveToken(response.token)
            await MainActor.run { self.isLoggedIn = true }
        } catch let apiError as APIError {
            switch apiError {
            case .unauthorized: throw AuthError.invalidCredentials
            case .serverError(let msg): throw AuthError.serverError(msg)
            default: throw apiError
            }
        } catch {
            throw AuthError.unknown
        }
    }
    
    func logout() {
        keychainService.clearToken()
        isLoggedIn = false
    }
    
    func validateUser() async {
        guard keychainService.getToken() != nil else {
            await MainActor.run { self.isLoggedIn = false }
            return
        }

        do {
            let response: ValidateJWTResponse = try await apiService.get("api/main/user/validatejwt")

            await MainActor.run {
                self.isLoggedIn = response.isValid
            }
        } catch {
            await MainActor.run { self.isLoggedIn = false }
        }
    }

}
