//
//  MenuItemDTO.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct MenuItemDTO: Codable {
    let strFormId: String
    let strFormName: String
    let strMenuId: String?
    let strIcon: String?
    let strLink: String
    let strComponent: String
    let strIsMenu: String
    let strActive: String
    
    enum CodingKeys: String, CodingKey {
        case strFormId = "str_form_id"
        case strFormName = "str_form_name"
        case strMenuId = "str_menu_id"
        case strIcon = "str_icon"
        case strLink = "str_link"
        case strComponent = "str_component"
        case strIsMenu = "str_isMenu"
        case strActive = "str_active"
    }
}

