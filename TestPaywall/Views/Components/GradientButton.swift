//
//  Untitled.swift
//  TestPaywall
//
//  Created by MacZone on 22.12.2026.
//

import SwiftUI

struct GradientButton: View {
    let title: String
    var systemImage: String?
    var isLoading = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                HStack(spacing: 8) {
                    if let systemImage {
                        // Fixed size: symbols do not shrink together with the title.
                        Image(systemName: systemImage)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 18, height: 18)
                    }
                    Text(title)
                        .lineLimit(1)
                        .minimumScaleFactor(0.4)
                }
                .font(.headline)
                .opacity(isLoading ? 0 : 1)
                if isLoading {
                    ProgressView()
                        .tint(.white)
                }
            }
            .padding(.horizontal, 20)
        }
        .buttonStyle(GradientButtonStyle())
        .accessibilityLabel(title)
        .accessibilityValue(isLoading ? "Loading" : "")
    }
}

private struct GradientButtonStyle: ButtonStyle {
    private static let height: CGFloat = 54

    func makeBody(configuration: Configuration) -> some View {
        let shape = RoundedRectangle(cornerRadius: Self.height / 2)

        configuration.label
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: Self.height)
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0.09, green: 0.64, blue: 0.29),
                        Color(red: 0.02, green: 0.35, blue: 0.24)
                    ],
                    // The button is wide and short, so corner-to-corner points would
                    // look almost horizontal. These give a visible ~45° slant.
                    startPoint: UnitPoint(x: 0.21, y: -1.39),
                    endPoint: UnitPoint(x: 0.79, y: 2.39)
                ),
                in: shape
            )
            .contentShape(shape)
            .opacity(configuration.isPressed ? 0.75 : 1)
    }
}
