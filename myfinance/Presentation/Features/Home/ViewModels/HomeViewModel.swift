//
//  HomeViewModel.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var menuItems: [MenuItem] = []
    @Published var nestedMenuItems: [NestedMenuItem] = []
    @Published var selectedMenuId: String?
    @Published var isLoading: Bool = false
    
    private let fetchMenuItemsUseCase: FetchMenuItemsUseCase
    private let logoutUseCase: LogoutUseCase
    private let authViewModel: AuthViewModel

    init(
        fetchMenuItemsUseCase: FetchMenuItemsUseCase,
        logoutUseCase: LogoutUseCase,
        authViewModel: AuthViewModel
    ) {
        self.fetchMenuItemsUseCase = fetchMenuItemsUseCase
        self.logoutUseCase = logoutUseCase
        self.authViewModel = authViewModel
    }

    func fetchMenu() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let items = try await fetchMenuItemsUseCase.execute()
            menuItems = items.filter { $0.isActive }
            
            // Build nested menu structure
            nestedMenuItems = buildNestedMenu(from: menuItems)

            // Default to Dashboard if nothing selected
            if selectedMenuId == nil,
               let dashboard = findMenuItem(component: "DashBoard", in: nestedMenuItems) {
                selectedMenuId = dashboard.id
            }
        }
        catch let apiError as APIError {
            ToastService.shared.show(message: apiError.errorDescription ?? "Unknown error", type: .error)
        }
        catch {
            ToastService.shared.show(message: "Failed to load menu: \(error.localizedDescription)", type: .error)
        }
    }
    
    // Recursive function to build nested menu structure
    private func buildNestedMenu(from items: [MenuItem]) -> [NestedMenuItem] {
        // Filter only menu items
        let menuItems = items.filter { $0.isMenu }
        
        // Recursive insert function (similar to React code)
        func insertIntoTree(_ tree: inout [NestedMenuItem], pathParts: [String], fullItem: MenuItem) {
            guard !pathParts.isEmpty else { return }
            
            let currentPart = pathParts[0]
            let nodeIndex = tree.firstIndex(where: { $0.name == currentPart })
            
            if nodeIndex == nil {
                // Create new parent node
                let newNode = NestedMenuItem(
                    id: "parent_\(currentPart)_\(UUID().uuidString)",
                    name: currentPart,
                    icon: nil,
                    link: "",
                    component: "",
                    children: [],
                    isMenu: true,
                    isActive: true
                )
                tree.append(newNode)
            }
            
            // Get the node index again (might have just been added)
            guard let index = tree.firstIndex(where: { $0.name == currentPart }) else { return }
            let node = tree[index]
            
            if pathParts.count == 1 {
                // Leaf node - add actual menu item as child
                let childItem = NestedMenuItem(
                    id: fullItem.id,
                    name: fullItem.name,
                    icon: fullItem.icon,
                    link: fullItem.link,
                    component: fullItem.component,
                    children: [],
                    isMenu: fullItem.isMenu,
                    isActive: fullItem.isActive
                )
                tree[index] = NestedMenuItem(
                    id: node.id,
                    name: node.name,
                    icon: node.icon,
                    link: node.link,
                    component: node.component,
                    children: node.children + [childItem],
                    isMenu: node.isMenu,
                    isActive: node.isActive
                )
            } else {
                // Continue building tree recursively
                var children = node.children
                insertIntoTree(&children, pathParts: Array(pathParts[1...]), fullItem: fullItem)
                tree[index] = NestedMenuItem(
                    id: node.id,
                    name: node.name,
                    icon: node.icon,
                    link: node.link,
                    component: node.component,
                    children: children,
                    isMenu: node.isMenu,
                    isActive: node.isActive
                )
            }
        }
        
        var tree: [NestedMenuItem] = []
        
        for item in menuItems {
            if let menuId = item.menuId, !menuId.isEmpty {
                // Has menuId - split by "/" and build nested structure
                let pathParts = menuId.split(separator: "/").map(String.init)
                insertIntoTree(&tree, pathParts: pathParts, fullItem: item)
            } else {
                // Root-level item (no menuId)
                let nestedItem = NestedMenuItem(
                    id: item.id,
                    name: item.name,
                    icon: item.icon,
                    link: item.link,
                    component: item.component,
                    children: [],
                    isMenu: item.isMenu,
                    isActive: item.isActive
                )
                tree.append(nestedItem)
            }
        }
        
        return tree
    }
    
    // Helper to find menu item by component in nested structure
    private func findMenuItem(component: String, in items: [NestedMenuItem]) -> MenuItem? {
        for item in items {
            if item.component == component && !item.isParent {
                return MenuItem(
                    id: item.id,
                    name: item.name,
                    menuId: nil,
                    icon: item.icon,
                    link: item.link,
                    component: item.component,
                    isMenu: item.isMenu,
                    isActive: item.isActive
                )
            }
            if let found = findMenuItem(component: component, in: item.children) {
                return found
            }
        }
        return nil
    }
    
    // Helper to find menu item by id in nested structure
    func findMenuItem(id: String, in items: [NestedMenuItem]) -> MenuItem? {
        for item in items {
            if item.id == id && !item.isParent {
                return MenuItem(
                    id: item.id,
                    name: item.name,
                    menuId: nil,
                    icon: item.icon,
                    link: item.link,
                    component: item.component,
                    isMenu: item.isMenu,
                    isActive: item.isActive
                )
            }
            if let found = findMenuItem(id: id, in: item.children) {
                return found
            }
        }
        return nil
    }

    func selectMenu(_ item: MenuItem) {
        selectedMenuId = item.id
    }
    
    func selectMenu(_ nestedItem: NestedMenuItem) {
        guard let menuItem = nestedItem.menuItem else { return }
        selectMenu(menuItem)
    }

    func logout() {
        logoutUseCase.execute()
        authViewModel.logout()
    }
}

