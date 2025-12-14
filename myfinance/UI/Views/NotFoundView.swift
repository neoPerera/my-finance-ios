//
//  NotFoundView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-09.
//

import SwiftUI

struct NotFoundView: View {
    
    var onBack: (() -> Void)? = nil
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            VStack(spacing: 16) {
                Text("404")
                    .font(.system(size: 80, weight: .bold))
                    .foregroundColor(.blue)
                
                Text("Page Not Found")
                    .font(.title2)
                    .foregroundColor(.primary)
                
                Text("Sorry, the page you are looking for does not exist.")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            
            Button(action: {
                onBack?()
            }) {
                Text("Go Back")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: 200)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(12)
                    .shadow(radius: 5)
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
        .edgesIgnoringSafeArea(.all)
    }
}

#Preview {
    NotFoundView()
}
