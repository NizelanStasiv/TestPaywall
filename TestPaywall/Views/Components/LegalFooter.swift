//
//  Untitled.swift
//  TestPaywall
//
//  Created by MacZone on 22.12.2026.
//

import SwiftUI

struct LegalFooter: View {
    let onOpen: (URL) -> Bool

    var body: some View {
        ViewThatFits(in: .horizontal) {
            Text(intro + AttributedString(" ") + links)
            VStack(spacing: 2) {
                Text(intro)
                Text(links)
            }
            .minimumScaleFactor(0.3)
        }
        .lineLimit(1)
        .font(.footnote)
        .foregroundStyle(.white.opacity(0.8))
        .tint(.white)
        .environment(\.openURL, OpenURLAction { url in
            onOpen(url) ? .handled : .discarded
        })
    }

    private let intro = AttributedString("By continuing, you agree to our")

    private var links: AttributedString {
        link(to: .privacyPolicy)
            + AttributedString(" and ")
            + link(to: .termsOfUse)
    }

    private func link(to document: LegalDocument) -> AttributedString {
        var link = AttributedString(document.title)
        link.link = document.url
        link.underlineStyle = .single
        return link
    }
}
