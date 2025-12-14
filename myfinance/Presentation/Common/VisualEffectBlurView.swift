//
//  VisualEffectBlurView.swift
//  myfinance
//
//  Created by Chanuth Perera on 2025-12-09.
//

import SwiftUI

struct VisualEffectBlurView: UIViewRepresentable {
    let style: UIBlurEffect.Style

    func makeUIView(context: Context) -> UIVisualEffectView {
        return UIVisualEffectView(effect: UIBlurEffect(style: style))
    }

    func updateUIView(_ uiView: UIVisualEffectView, context: Context) {}
}

