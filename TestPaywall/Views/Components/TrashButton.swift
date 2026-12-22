//
//  Untitled.swift
//  TestPaywall
//
//  Created by MacZone on 22.12.2026.
//

import SwiftUI

struct TrashButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "trash.fill")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(.red)
                .frame(width: 32, height: 32)
                .background(.white.opacity(0.2), in: Circle())
                // Looks 32×32 but keeps the recommended 44×44 touch area.
                .contentShape(Rectangle().inset(by: -6))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Delete Purchases")
    }
}
