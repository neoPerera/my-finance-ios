import SwiftUI

struct RootView: View {
    @EnvironmentObject var auth: AuthManager
    @State private var showSplash = true

    var body: some View {
        ZStack {
            if showSplash {
                SplashView()
                    .task {
                        await auth.validateUser()
                        showSplash = false
                    }
            } else {
                if auth.isLoggedIn {
                    HomeView() // inherits environment object
                } else {
                    LoginView(authManager: auth)// no initializer needed
                }
            }
        }
    }
}

#Preview {
    RootView()
        .environmentObject(AuthManager()) // ✅ provide environment object here
}
