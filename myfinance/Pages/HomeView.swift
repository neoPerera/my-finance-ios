import SwiftUI

struct HomeView: View {
    @EnvironmentObject var auth: AuthManager
    
    @State private var showSidebar: Bool = false
    @State private var selectedMenu: MenuItem = .dashboard
    
    enum MenuItem: String, CaseIterable, Identifiable, Hashable {
        case dashboard = "Dashboard"
        case profile = "Profile"
        case settings = "Settings"
        
        var id: String { rawValue }
        var icon: String {
            switch self {
            case .dashboard: return "house.fill"
            case .profile: return "person.fill"
            case .settings: return "gearshape.fill"
            }
        }
    }
    
    var body: some View {
        ZStack {
            // Main content
            VStack(spacing: 0) {
                HStack {
                    Button(action: { withAnimation { showSidebar.toggle() } }) {
                        Image(systemName: "line.3.horizontal")
                            .imageScale(.large)
                    }
                    Spacer()
                    Text(selectedMenu.rawValue)
                        .font(.headline)
                    Spacer()
                }
                .padding()
                .background(Color(UIColor.systemBackground))
                Divider()
                
                contentView(for: selectedMenu)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(UIColor.secondarySystemBackground))
            }
            .disabled(showSidebar)
            .blur(radius: showSidebar ? 5 : 0)
            
            // Transparent overlay to detect taps outside drawer
            if showSidebar {
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation { showSidebar = false }
                    }
            }
            
            // Sidebar drawer
            HStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 0) {
                    Spacer().frame(height: 100) // Top padding
                    
                    // Menu items
                    ForEach(MenuItem.allCases) { item in
                        Button(action: {
                            selectedMenu = item
                            withAnimation { showSidebar = false }
                        }) {
                            HStack {
                                Image(systemName: item.icon)
                                Text(item.rawValue)
                                    .font(.headline)
                            }
                            .padding()
                            .foregroundColor(selectedMenu == item ? .blue : .primary)
                            .background(selectedMenu == item ? Color(UIColor.systemGray5) : Color.clear)
                        }
                    }
                    
                    Spacer() // Push logout to bottom
                    
                    // Logout at the bottom
                    Button(action: {
                        auth.logout()
                        withAnimation { showSidebar = false }
                    }) {
                        HStack {
                            Image(systemName: "arrowshape.turn.up.left.fill")
                            Text("Logout")
                                .font(.headline)
                        }
                        .padding()
                        .foregroundColor(.red)
                    }
                    .padding(.bottom, 30)
                }
                .frame(width: 250)
                .frame(maxHeight: .infinity, alignment: .top)
                .background(Color(UIColor.systemBackground))
                .offset(x: showSidebar ? 0 : -250)
                .shadow(radius: 5)
                
                Spacer()
            }
        }
    }
    
    @ViewBuilder
    private func contentView(for item: MenuItem) -> some View {
        switch item {
        case .dashboard: DashboardView()
        case .profile: ProfileView()
        case .settings: SettingsView()
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AuthManager())
}

