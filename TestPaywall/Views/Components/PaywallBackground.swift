//
//  Untitled.swift
//  TestPaywall
//
//  Created by MacZone on 22.12.2026.
//

import SwiftUI

struct PaywallBackground: View {
    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let side = min(size.width, size.height)

            ZStack {
                Color.black
                circle(diameter: side * 0.95)
                    .position(x: size.width * 0.1, y: size.height * 0.12)
                circle(diameter: side * 0.75)
                    .position(x: size.width * 0.95, y: size.height * 0.42)
                circle(diameter: side * 0.85)
                    .position(x: size.width * 0.2, y: size.height * 0.88)
            }
        }
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }

    private func circle(diameter: CGFloat) -> some View {
        Circle()
            .fill(
                LinearGradient(
                    colors: [
                        Color(red: 0.90, green: 0.10, blue: 0.12),
                        Color(red: 0.35, green: 0.00, blue: 0.05)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: diameter, height: diameter)
            .blur(radius: diameter * 0.18)
            .opacity(0.75)
    }
}

#Preview {
    PaywallBackground()
}
