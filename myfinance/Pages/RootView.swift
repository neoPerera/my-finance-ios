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
                Group {
                    if auth.isLoggedIn {
                        HomeView()
                            .environmentObject(auth)
                    } else {
                        LoginView()
                            .environmentObject(auth)
                    }
                }
            }
        }
    }
}

#Preview {
    RootView()
        .environmentObject(AuthManager())
}
