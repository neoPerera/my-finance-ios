//
//  ToastView.swift
//  myfinance
//

import SwiftUI

/// A reusable toast/snackbar for showing messages
struct ToastView: View {
    let message: String
    let icon: String?
    let backgroundColor: Color
    
    var body: some View {
        HStack(spacing: 10) {
            if let icon = icon {
                Image(systemName: icon)
                    .foregroundColor(.white)
            }
            Text(message)
                .foregroundColor(.white)
                .multilineTextAlignment(.leading)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(backgroundColor)
        .cornerRadius(12)
        .shadow(radius: 4)
        .padding(.horizontal, 20)
        .transition(.move(edge: .top).combined(with: .opacity))
        .animation(.spring(), value: message)
    }
}

struct ToastModifier: ViewModifier {
    @Binding var isShowing: Bool
    let message: String
    let icon: String?
    let backgroundColor: Color
    let duration: Double

    func body(content: Content) -> some View {
        ZStack {
            content
            if isShowing {
                VStack {
                    ToastView(message: message, icon: icon, backgroundColor: backgroundColor)
                    Spacer()
                }
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
                        withAnimation { isShowing = false }
                    }
                }
            }
        }
    }
}

extension View {
    func toast(
        isShowing: Binding<Bool>,
        message: String,
        icon: String? = "exclamationm
