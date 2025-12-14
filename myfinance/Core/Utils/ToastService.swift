//
//  ToastService.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-09.
//

import Foundation
import SwiftUI
import Combine

protocol ToastServiceProtocol: ObservableObject {
    var showToast: Bool { get set }
    var message: String { get set }
    var type: ToastType { get set }

    func show(message: String, type: ToastType, duration: Double)
}

@MainActor
final class ToastService: ToastServiceProtocol {
    static let shared = ToastService()

    @Published var showToast: Bool = false
    @Published var message: String = ""
    @Published var type: ToastType = .success

    private var timer: Task<Void, Never>?

    private init() {}

    func show(message: String, type: ToastType = .success, duration: Double = 3) {
        // Cancel previous timer
        timer?.cancel()

        // Hide current toast first if visible
        if showToast {
            withAnimation {
                showToast = false
            }
        }

        // Small delay to ensure SwiftUI registers the hide animation
        Task {
            try? await Task.sleep(nanoseconds: 100_000_000) // 0.1s

            await MainActor.run {
                self.message = message
                self.type = type
                withAnimation {
                    self.showToast = true
                }
            }

            // Auto-hide after duration
            timer = Task {
                try? await Task.sleep(nanoseconds: UInt64(duration * 1_000_000_000))
                await MainActor.run {
                    withAnimation {
                        self.showToast = false
                    }
                }
            }
        }
    }
}

