//
//  Untitled.swift
//  TestPaywall
//
//  Created by MacZone on 22.12.2026.
//

import Foundation

enum LegalDocument: String, Hashable {
    case privacyPolicy = "privacy-policy"
    case termsOfUse = "terms-of-use"

    private static let urlScheme = "legal"

    var url: URL {
        URL(string: "\(Self.urlScheme)://\(rawValue)")!
    }

    init?(url: URL) {
        guard url.scheme == Self.urlScheme, let host = url.host() else { return nil }
        self.init(rawValue: host)
    }

    var title: String {
        switch self {
        case .privacyPolicy: "Privacy Policy"
        case .termsOfUse: "Terms of Use"
        }
    }

    var body: String {
        Array(repeating: Self.loremIpsum, count: 6).joined(separator: "\n\n")
    }

    private static let loremIpsum = """
    Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.
    """
}
