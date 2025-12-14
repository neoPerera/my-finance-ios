import Foundation
import SwiftUI
import Combine

@MainActor
final class ToastService: ToastServiceProtocol {
    @Published var showToast: Bool = false
    @Published var message: String = ""
    
    private var timer: Task<Void, Never>?

    func show(message: String, duration: Double = 3) {
        self.message = message
        self.showToast = true
        
        // Cancel previous timer if any
        timer?.cancel()
        
        timer = Task {
            try? await Task.sleep(nanoseconds: UInt64(duration * 1_000_000_000))
            withAnimation {
                self.showToast = false
            }
        }
    }
}
