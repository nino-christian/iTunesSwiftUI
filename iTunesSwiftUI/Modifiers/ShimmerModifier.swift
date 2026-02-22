//
//  ShimmerModifier.swift
//  iTunesSwiftUI
//
//  Created by Niño Christian on 2/21/26.
//

import SwiftUI

struct ShimmerModifier: ViewModifier {
    @State private var phase: CGFloat = 0
    let color: Color

    func body(content: Content) -> some View {
        content
            .overlay(
                GeometryReader { geometry in
                    LinearGradient(
                        gradient: Gradient(stops: [
                            .init(color: color.opacity(0.001), location: 0.0),
                            .init(color: color.opacity(0.15),  location: 0.2),
                            .init(color: color.opacity(0.25),  location: 0.4),
                            .init(color: color.opacity(0.8),   location: 0.5),
                            .init(color: color.opacity(0.25),  location: 0.6),
                            .init(color: color.opacity(0.15),  location: 0.8),
                            .init(color: color.opacity(0.001), location: 1.0)
                        ]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                    .blur(radius: 8)
                    .frame(width: geometry.size.width * 2.5)
                    .offset(x: -geometry.size.width * 1.25 + (geometry.size.width * 2.5 * phase))
                }
                .allowsHitTesting(false)
                .mask(content)
            )
            .onAppear {
                withAnimation(
                    .linear(duration: 1.8)
                        .repeatForever(autoreverses: false)
                ) {
                    phase = 1
                }
            }
    }
}

extension View {
    func shimmering(color: Color = .white) -> some View {
        modifier(ShimmerModifier(color: color))
    }
}
