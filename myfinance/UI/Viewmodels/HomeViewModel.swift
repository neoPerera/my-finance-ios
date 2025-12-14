//
//  HomeViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-07.
//


import Foundation
import Combine

final class HomeViewModel: ObservableObject {
    @Published var showSidebar: Bool = false
    @Published var selectedMenu: MenuItem = .dashboard
    
    private let authManager: AuthManagerProtocol
    
    init(authManager: AuthManagerProtocol) {
        self.authManager = authManager
    }
    
    func logout() {
        authManager.logout()
        withAnimation { showSidebar = false }
    }
    
    func selectMenu(_ menu: MenuItem) {
        selectedMenu = menu
        withAnimation { showSidebar = false }
    }
    
    func toggleSidebar() {
        withAnimation { showSidebar.toggle() }
    }
}
