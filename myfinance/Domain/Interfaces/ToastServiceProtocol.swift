import Foundation
import SwiftUI
import Combine

@MainActor
protocol ToastServiceProtocol: ObservableObject {
    var showToast: Bool { get set }
    var message: String { get set }
    var type: ToastType { get set }

    func show(message: String, type: ToastType, duration: Double)
}
