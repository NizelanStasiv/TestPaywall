//
//  Untitled.swift
//  TestPaywall
//
//  Created by MacZone on 22.12.2026.
//

import Foundation

protocol PurchaseServicing {
    func purchase(_ plan: SubscriptionPlan) async throws
    func restorePurchases() throws -> [Purchase]
    func deletePurchases()
}

final class UserDefaultsPurchaseService: PurchaseServicing {
    private let defaults: UserDefaults
    private let storageKey = "purchases"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    func purchase(_ plan: SubscriptionPlan) async throws {
        try await Task.sleep(for: .seconds(1.5))

        var purchases = try restorePurchases()
        purchases.removeAll { $0.productID == plan.id }
        purchases.append(Purchase(productID: plan.id, date: .now))
        defaults.set(try JSONEncoder().encode(purchases), forKey: storageKey)
    }

    func restorePurchases() throws -> [Purchase] {
        guard let data = defaults.data(forKey: storageKey) else { return [] }
        return try JSONDecoder().decode([Purchase].self, from: data)
    }

    func deletePurchases() {
        defaults.removeObject(forKey: storageKey)
    }
}
