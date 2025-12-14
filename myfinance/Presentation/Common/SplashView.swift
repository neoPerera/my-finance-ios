//
//  SplashView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var rotation: Double = 0

    var body: some View {
        ZStack {
            // Gradient background
            LinearGradient(
                colors: [
                    Color.blue.opacity(0.15),
                    Color.purple.opacity(0.1),
                    Color(.systemBackground)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 24) {
                ZStack {
                    // Animated background circle
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color.blue.opacity(0.2), Color.purple.opacity(0.2)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 140, height: 140)
                        .rotationEffect(.degrees(rotation))
                        .blur(radius: 20)
                    
                    // Icon
                    Image(systemName: "banknote.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.blue, .purple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }
                
                Text("MyFinance")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.blue, .purple],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                
                Text("Your Personal Finance Manager")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .opacity(isActive ? 1 : 0)
            .scaleEffect(isActive ? 1 : 0.8)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.6)) {
                isActive = true
            }
            withAnimation(.linear(duration: 3).repeatForever(autoreverses: false)) {
                rotation = 360
            }
        }
    }
}

