//
//  NotFoundView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-06.
//

import SwiftUI

struct NotFoundView: View {
    var onBack: (() -> Void)? = nil
    
    var body: some View {
        ZStack {
            // Background material
            Color(.systemBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 32) {
                
                // Card-like container for 404 info
                VStack(spacing: 16) {
                    Text("404")
                        .font(.system(size: 80, weight: .bold))
                        .foregroundColor(.blue)
                    
                    Text("Page Not Found")
                        .font(.title3.weight(.semibold))
                        .foregroundColor(.primary)
                    
                    Text("Sorry, the page you are looking for does not exist.")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                }
                .padding()
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 3)
                
                // Go Back Button
                Button(action: {
                    onBack?()
                }) {
                    Text("Go Back")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: 200)
                        .padding()
                        .background(Color.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .shadow(color: Color.black.opacity(0.15), radius: 4, x: 0, y: 2)
                }
                
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    NotFoundView()
}

