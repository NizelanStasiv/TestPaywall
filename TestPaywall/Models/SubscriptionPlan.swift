//
//  Untitled.swift
//  TestPaywall
//
//  Created by MacZone on 22.12.2026.
//

import Foundation

struct SubscriptionPlan {
    let id: String
    let displayPrice: String

    static let monthly = SubscriptionPlan(
        id: "Test.Paywall.TestPaywall.monthly",
        displayPrice: "$9.99/month"
    )
}
