//
//  Untitled.swift
//  TestPaywall
//
//  Created by MacZone on 22.12.2026.
//

import Foundation

enum PaywallAlert {
    case purchaseSucceeded
    case purchaseFailed
    case alreadyPurchased
    case purchasesRestored
    case noPurchasesFound
    case restoreFailed
    case confirmDeletion

    var title: String {
        switch self {
        case .purchaseSucceeded: "Purchase Successful"
        case .purchaseFailed: "Purchase Failed"
        case .alreadyPurchased: "You Already Have a Plan"
        case .purchasesRestored: "Purchases Restored"
        case .noPurchasesFound: "No Purchases Found"
        case .restoreFailed: "Restore Failed"
        case .confirmDeletion: "Delete Active Purchases?"
        }
    }

    var message: String {
        switch self {
        case .purchaseSucceeded: "Your subscription is now active."
        case .alreadyPurchased: "You have already purchased this plan. Would you like to restore it?"
        case .purchasesRestored: "Your subscription has been restored."
        case .noPurchasesFound: "You haven't made any purchases yet."
        case .purchaseFailed, .restoreFailed: "Something went wrong. Please try again."
        case .confirmDeletion: "This will delete your active purchases and restore the initial state."
        }
    }
}
