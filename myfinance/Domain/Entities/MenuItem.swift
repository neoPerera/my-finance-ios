//
//  MenuItem.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct MenuItem: Identifiable {
    let id: String
    let name: String
    let menuId: String?
    let icon: String?
    let link: String
    let component: String
    let isMenu: Bool
    let isActive: Bool
}

