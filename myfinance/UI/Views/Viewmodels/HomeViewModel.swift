import Foundation
import Combine
import SwiftUI

@MainActor
final class HomeViewModel: ObservableObject {

    @Published var showSidebar: Bool = false
    @Published var selectedMenu: HomeMenuItem = .dashboard

    let auth: AuthManagerProtocol

    init(auth: AuthManagerProtocol) {
        self.auth = auth
    }

    func toggleSidebar() {
        withAnimation { showSidebar.toggle() }
    }

    func selectMenu(_ item: HomeMenuItem) {
        withAnimation {
            selectedMenu = item
            showSidebar = false
        }
    }

    func logout() {
        auth.logout()
    }
}
