// File: Models/FormItem.swift

import Foundation

struct FormItem: Codable, Identifiable {
    let id: String
    let name: String
    let menuId: String?
    let icon: String?
    let link: String
    let component: String
    let isMenu: Bool
    let active: Bool
    
    enum CodingKeys: String, CodingKey {
        case id = "str_form_id"
        case name = "str_form_name"
        case menuId = "str_menu_id"
        case icon = "str_icon"
        case link = "str_link"
        case component = "str_component"
        case isMenu = "str_isMenu"
        case active = "str_active"
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(String.self, forKey: .id)
        name = try container.decode(String.self, forKey: .name)
        menuId = try? container.decode(String.self, forKey: .menuId)
        icon = try? container.decode(String.self, forKey: .icon)
        link = try container.decode(String.self, forKey: .link)
        component = try container.decode(String.self, forKey: .component)
        isMenu = (try container.decode(String.self, forKey: .isMenu)) == "Y"
        active = (try container.decode(String.self, forKey: .active)) == "Y"
    }
}
