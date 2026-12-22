//
//  Untitled.swift
//  TestPaywall
//
//  Created by MacZone on 22.12.2026.
//

import SwiftUI

struct LegalDocumentView: View {
    let document: LegalDocument

    var body: some View {
        ScrollView {
            Text(document.body)
                .font(.body)
                .foregroundStyle(.white)
                .textSelection(.enabled)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(24)
        }
        .scrollEdgeEffectHidden(true, for: .top)
        .overlay(alignment: .top) { topShade }
        .background(Color.black.ignoresSafeArea())
        .navigationTitle(document.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var topShade: some View {
        VStack(spacing: 0) {
            Color.clear
                .frame(height: 0)
                .background(.black, ignoresSafeAreaEdges: .top)
            LinearGradient(colors: [.black, .clear], startPoint: .top, endPoint: .bottom)
                .frame(height: 20)
        }
        .allowsHitTesting(false)
    }
}

#Preview {
    NavigationStack {
        LegalDocumentView(document: .privacyPolicy)
    }
    .preferredColorScheme(.dark)
}
