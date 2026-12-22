//
//  Untitled.swift
//  TestPaywall
//
//  Created by MacZone on 22.12.2026.
//

import SwiftUI

struct PaywallView: View {
    @State private var viewModel = PaywallViewModel()

    private let stateAnimation = Animation.smooth(duration: 0.45)

    var body: some View {
        NavigationStack(path: $viewModel.path) {
            GeometryReader { proxy in
                ScrollView {
                    content
                        .frame(maxWidth: .infinity, minHeight: proxy.size.height)
                        .animation(stateAnimation, value: viewModel.isSubscriptionActive)
                }
                .scrollBounceBehavior(.basedOnSize)
            }
            .overlay(alignment: .topTrailing) { trashButton }
            .background(PaywallBackground())
            .toolbarVisibility(.hidden, for: .navigationBar)
            .navigationDestination(for: LegalDocument.self) { document in
                LegalDocumentView(document: document)
            }
        }
        .tint(.white)
        .preferredColorScheme(.dark)
        .alert(
            viewModel.alert?.title ?? "",
            isPresented: $viewModel.isAlertPresented,
            presenting: viewModel.alert
        ) { alert in
            alertActions(for: alert)
        } message: { alert in
            Text(alert.message)
        }
    }

    @ViewBuilder
    private func alertActions(for alert: PaywallAlert) -> some View {
        switch alert {
        case .alreadyPurchased:
            Button("Cancel", role: .cancel) {}
            Button("Restore") { viewModel.confirmRestoreExistingPlan() }
        case .confirmDeletion:
            Button("Cancel", role: .cancel) {}
            Button("Confirm", role: .destructive) { viewModel.confirmPurchaseDeletion() }
        default:
            Button("OK", role: .cancel) {}
        }
    }

    private var trashButton: some View {
        ZStack {
            if viewModel.isSubscriptionActive {
                TrashButton(action: viewModel.requestPurchaseDeletion)
                    .padding(.top, 8)
                    .padding(.trailing, 24)
                    .transition(.opacity)
            }
        }
        .animation(stateAnimation, value: viewModel.isSubscriptionActive)
    }

    private var content: some View {
        VStack(spacing: 32) {
            Spacer(minLength: 0)
            header
            Spacer(minLength: 0)
            buttons
            LegalFooter(onOpen: viewModel.openLegalDocument(at:))
        }
        .frame(maxWidth: 480)
        .padding(24)
    }

    private var header: some View {
        VStack(spacing: 16) {
            Text(viewModel.title)
                .font(.largeTitle.bold())
                .foregroundStyle(.white)
                .accessibilityAddTraits(.isHeader)
            Text(viewModel.subtitle)
                .font(.title3)
                .foregroundStyle(.white.opacity(0.85))
        }
        .multilineTextAlignment(.center)
    }

    private var buttons: some View {
        VStack(spacing: 16) {
            GradientButton(
                title: viewModel.purchaseTitle,
                systemImage: viewModel.isSubscriptionActive ? "checkmark.circle.fill" : nil,
                isLoading: viewModel.isPurchasing
            ) {
                Task { await viewModel.purchase() }
            }
            .disabled(viewModel.isSubscriptionActive)
            .geometryGroup()
            .zIndex(1)

            if !viewModel.isSubscriptionActive {
                GradientButton(title: viewModel.restoreTitle) {
                    viewModel.restorePurchases()
                }
                .transition(.opacity)
            }
        }
        .disabled(viewModel.isPurchasing)
    }
}

#Preview {
    PaywallView()
}
