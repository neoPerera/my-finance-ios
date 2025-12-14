//
//  MenuIconMapper.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct MenuIconMapper {
    /// Maps component names to appropriate SF Symbol icons
    static func iconForComponent(_ component: String) -> String {
        switch component {
        case "DashBoard":
            return "chart.bar.fill"
        case "TransactionForm":
            return "plus.circle.fill"
        case "RefMasAccountsList":
            return "creditcard.fill"
        case "RefMasAccountsForm":
            return "plus.circle.fill"
        case "RefMasIncomeList":
            return "arrow.up.circle.fill"
        case "RefMasIncomeForm":
            return "plus.circle.fill"
        case "RefMasExpenseList":
            return "arrow.down.circle.fill"
        case "RefMasExpenseForm":
            return "plus.circle.fill"
        case "SettingsView":
            return "gearshape.fill"
        case "NotFound":
            return "exclamationmark.triangle.fill"
        default:
            return ""
        }
    }
    
    /// Maps menu names to appropriate SF Symbol icons (for parent folders and items)
    static func iconForMenuName(_ name: String) -> String {
        let lowercased = name.lowercased()
        
        // Check for form/add patterns first
        if lowercased.contains("add") || lowercased.contains("form") || lowercased.contains("new") {
            // Determine what type of form based on context
            if lowercased.contains("account") {
                return "plus.circle.fill"
            } else if lowercased.contains("income") {
                return "plus.circle.fill"
            } else if lowercased.contains("expense") {
                return "plus.circle.fill"
            } else if lowercased.contains("transaction") {
                return "plus.circle.fill"
            } else {
                return "plus.circle.fill"
            }
        }
        
        // Check for list patterns
        if lowercased.contains("list") || lowercased.contains("master") {
            if lowercased.contains("account") {
                return "list.bullet.rectangle.fill"
            } else if lowercased.contains("income") {
                return "list.bullet.rectangle.fill"
            } else if lowercased.contains("expense") {
                return "list.bullet.rectangle.fill"
            } else {
                return "list.bullet.rectangle.fill"
            }
        }
        
        // Check for specific item types
        if lowercased.contains("account") {
            return "creditcard.fill"
        } else if lowercased.contains("income") {
            return "arrow.up.circle.fill"
        } else if lowercased.contains("expense") {
            return "arrow.down.circle.fill"
        } else if lowercased.contains("transaction") {
            return "doc.text.fill"
        } else if lowercased.contains("reference") || lowercased.contains("ref") {
            return "book.fill"
        } else if lowercased.contains("dashboard") {
            return "chart.bar.fill"
        } else if lowercased.contains("setting") {
            return "gearshape.fill"
        } else {
            return "square.grid.2x2"
        }
    }
    
    /// Gets the appropriate icon for a menu item, using component first, then name, then fallback
    static func iconForMenuItem(component: String, name: String, providedIcon: String?) -> String {
        // API provides icons like "DashboardOutlined", "BookOutlined" which are NOT SF Symbols
        // So we ignore them and always use our mapping
        
        // Try component-based mapping first (most reliable)
        if !component.isEmpty {
            let componentIcon = iconForComponent(component)
            if !componentIcon.isEmpty {
                return componentIcon
            }
        }
        
        // Fall back to name-based mapping
        if !name.isEmpty {
            return iconForMenuName(name)
        }
        
        // Ultimate fallback
        return "square.grid.2x2"
    }
}

