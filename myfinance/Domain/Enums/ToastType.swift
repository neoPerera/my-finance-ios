import SwiftUI

enum ToastType {
    case success
    case error
    case warning

    var color: Color {
        switch self {
        case .success: return Color.green
        case .error: return Color.red
        case .warning: return Color.orange
        }
    }
}
