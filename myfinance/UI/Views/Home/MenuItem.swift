import Foundation
import SwiftUI

enum MenuItem: String, CaseIterable, Identifiable, Hashable {
    case dashboard = "Dashboard"
    case profile = "Profile"
    case settings = "Settings"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .dashboard: return "house.fill"
        case .profile: return "person.fill"
        case .settings: return "gearshape.fill"
        }
    }
}
