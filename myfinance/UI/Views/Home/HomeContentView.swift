import SwiftUI

struct HomeContentView: View {
    @ObservedObject var vm: HomeViewModel
    
    var body: some View {
        switch vm.selectedMenu {
        case .dashboard: DashboardView()
        case .profile: ProfileView()
        case .settings: SettingsView()
        }
    }
}
