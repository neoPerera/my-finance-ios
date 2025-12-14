//
//  ToastView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct ToastView: View {
    let message: String
    let type: ToastType
    
    private var icon: String {
        switch type {
        case .success: return "checkmark.circle.fill"
        case .error: return "xmark.circle.fill"
        case .warning: return "exclamationmark.triangle.fill"
        }
    }

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
            
            Text(message)
                .foregroundColor(.white)
                .font(.subheadline.weight(.medium))
                .multilineTextAlignment(.leading)
        }
        .padding(.vertical, 14)
        .padding(.horizontal, 20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: [type.color, type.color.opacity(0.8)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
        )
        .shadow(color: type.color.opacity(0.4), radius: 12, x: 0, y: 6)
        .padding(.horizontal, 16)
        .transition(.move(edge: .bottom).combined(with: .opacity))
    }
}

extension View {
    func toast(service: any ToastServiceProtocol) -> some View {
        ZStack {
            self
            if let toastService = service as? ToastService, toastService.showToast {
                VStack {
                    Spacer()
                    ToastView(message: toastService.message, type: toastService.type)
                }
                .animation(.easeInOut, value: toastService.showToast)
            }
        }
    }
}

