//
//  MenuItemMapper.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import Foundation

struct MenuItemMapper {
    static func toDomain(_ dto: MenuItemDTO) -> MenuItem {
        return MenuItem(
            id: dto.strFormId,
            name: dto.strFormName,
            menuId: dto.strMenuId,
            icon: dto.strIcon,
            link: dto.strLink,
            component: dto.strComponent,
            isMenu: dto.strIsMenu.uppercased() == "Y",
            isActive: dto.strActive.uppercased() == "Y"
        )
    }
    
    static func toDomain(_ dtos: [MenuItemDTO]) -> [MenuItem] {
        return dtos.map { toDomain($0) }
    }
}

