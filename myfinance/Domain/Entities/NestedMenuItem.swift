//
//  NestedMenuItem.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct NestedMenuItem: Identifiable {
    let id: String
    let name: String
    let icon: String?
    let link: String
    let component: String
    let children: [NestedMenuItem]
    let isMenu: Bool
    let isActive: Bool
    
    // Helper to check if this is a parent (has children)
    var isParent: Bool {
        return !children.isEmpty
    }
    
    // Helper to get the actual menu item if this is a leaf node
    var menuItem: MenuItem? {
        guard !isParent else { return nil }
        return MenuItem(
            id: id,
            name: name,
            menuId: nil,
            icon: icon,
            link: link,
            component: component,
            isMenu: isMenu,
            isActive: isActive
        )
    }
}

