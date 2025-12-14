//
//  EnvironmentBannerView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

/// A banner that displays the current environment in the top-right corner
/// Only shows when in Development/Testing mode
struct EnvironmentBannerView: View {
    @State private var currentEnvironment: AppEnvironment
    
    init() {
        _currentEnvironment = State(initialValue: EnvironmentManager.shared.currentEnvironment)
    }
    
    var body: some View {
        if currentEnvironment == .development {
            VStack {
                HStack {
                    Spacer()
                    Text("TESTING")
                        .font(.system(size: 10, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(
                            LinearGradient(
                                colors: [Color.red, Color.orange],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(8)
                        .shadow(color: Color.red.opacity(0.3), radius: 4, x: 0, y: 2)
                        .padding(.trailing, 16)
                        .padding(.top, 8)
                }
                Spacer()
            }
            .allowsHitTesting(false) // Don't block touches
            .onReceive(NotificationCenter.default.publisher(for: .environmentDidChange)) { notification in
                if let env = notification.userInfo?["environment"] as? AppEnvironment {
                    currentEnvironment = env
                }
            }
        }
    }
}

extension View {
    /// Adds an environment banner to the view
    func withEnvironmentBanner() -> some View {
        ZStack(alignment: .topTrailing) {
            self
            EnvironmentBannerView()
        }
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.1)
        Text("Content")
    }
    .withEnvironmentBanner()
}

