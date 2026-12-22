//
//  Untitled.swift
//  TestPaywall
//
//  Created by MacZone on 22.12.2026.
//

import Foundation
import Observation

@Observable
final class PaywallViewModel {
    private(set) var isPurchasing = false
    private(set) var isSubscriptionActive = false
    private(set) var alert: PaywallAlert?
    var isAlertPresented = false
    var path: [LegalDocument] = []

    private let plan: SubscriptionPlan
    private let service: PurchaseServicing

    init(
        plan: SubscriptionPlan = .monthly,
        service: PurchaseServicing = UserDefaultsPurchaseService()
    ) {
        self.plan = plan
        self.service = service
    }

    // MARK: - Content

    let restoreTitle = "Restore Purchases"

    var title: String {
        isSubscriptionActive ? "Welcome to the Community" : "Join Our Community"
    }

    var subtitle: String {
        isSubscriptionActive
            ? "Your extra cloud storage is ready to use"
            : "Get more cloud storage with a subscription"
    }

    var purchaseTitle: String {
        isSubscriptionActive ? "Subscription Active" : "Purchase \(plan.displayPrice)"
    }

    // MARK: - Actions

    func purchase() async {
        guard !isPurchasing, !isSubscriptionActive else { return }
        isPurchasing = true
        defer { isPurchasing = false }

        do {
            if try hasSavedPurchase() {
                show(.alreadyPurchased)
                return
            }
            try await service.purchase(plan)
            isSubscriptionActive = true
            show(.purchaseSucceeded)
        } catch {
            show(.purchaseFailed)
        }
    }

    func restorePurchases() {
        do {
            if try hasSavedPurchase() {
                isSubscriptionActive = true
                show(.purchasesRestored)
            } else {
                show(.noPurchasesFound)
            }
        } catch {
            show(.restoreFailed)
        }
    }

    func confirmRestoreExistingPlan() {
        isSubscriptionActive = true
    }

    func requestPurchaseDeletion() {
        show(.confirmDeletion)
    }

    func confirmPurchaseDeletion() {
        service.deletePurchases()
        isSubscriptionActive = false
    }

    func openLegalDocument(at url: URL) -> Bool {
        guard let document = LegalDocument(url: url) else { return false }
        path.append(document)
        return true
    }

    // MARK: - Helpers
    private func hasSavedPurchase() throws -> Bool {
        try service.restorePurchases().contains { $0.productID == plan.id }
    }

    private func show(_ alert: PaywallAlert) {
        self.alert = alert
        isAlertPresented = true
    }
}
