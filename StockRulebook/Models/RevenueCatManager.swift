//
//  RevenueCatManager.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/26.
//

import Foundation
import RevenueCat

class RevenueCatManager: ObservableObject {
    static let shared = RevenueCatManager()

    @Published var isPremium = false
    @Published var offerings: Offerings?

    private init() {}

    func configure() {
        // TODO: Replace with your actual RevenueCat API key
        Purchases.logLevel = .debug
        Purchases.configure(withAPIKey: "appl_RgsofxLUwzalEAMrBmOgKRJSWEZ")
        print("🔧 RevenueCat configured with API key")

        checkSubscriptionStatus()
        fetchOfferings()
    }

    func checkSubscriptionStatus() {
        print("📊 Checking subscription status...")
        Purchases.shared.getCustomerInfo { [weak self] customerInfo, error in
            guard let customerInfo = customerInfo, error == nil else {
                print("❌ Failed to get customer info: \(String(describing: error))")
                return
            }

            print("✅ Customer info retrieved successfully")
            print("📦 All entitlements: \(customerInfo.entitlements.all.keys)")

            if let proEntitlement = customerInfo.entitlements["Pro"] {
                print("🎯 Pro entitlement found:")
                print("   - isActive: \(proEntitlement.isActive)")
                print("   - identifier: \(proEntitlement.identifier)")
                print("   - productIdentifier: \(proEntitlement.productIdentifier)")
                print("   - willRenew: \(proEntitlement.willRenew)")
                print("   - periodType: \(proEntitlement.periodType)")
            } else {
                print("⚠️ Pro entitlement NOT found")
            }

            DispatchQueue.main.async {
                let newPremiumStatus = customerInfo.entitlements["Pro"]?.isActive == true
                print("🔄 Setting isPremium to: \(newPremiumStatus)")
                self?.isPremium = newPremiumStatus
                print("✓ isPremium updated to: \(self?.isPremium ?? false)")
            }
        }
    }

    func fetchOfferings() {
        print("💰 Fetching offerings...")
        Purchases.shared.getOfferings { [weak self] offerings, error in
            guard let offerings = offerings, error == nil else {
                print("❌ Failed to fetch offerings: \(String(describing: error))")
                return
            }

            print("✅ Offerings fetched successfully")
            print("📋 Current offering: \(offerings.current?.identifier ?? "none")")
            print("📦 Available packages: \(offerings.current?.availablePackages.map { $0.identifier } ?? [])")
            if let monthly = offerings.current?.monthly {
                print("💳 Monthly package: \(monthly.storeProduct.localizedPriceString)")
            }

            DispatchQueue.main.async {
                self?.offerings = offerings
                print("✓ Offerings stored")
            }
        }
    }

    func purchase(package: Package, completion: @escaping (Bool, Error?) -> Void) {
        print("💳 Starting purchase for package: \(package.identifier)")
        Purchases.shared.purchase(package: package) { [weak self] transaction, customerInfo, error, userCancelled in
            if let error = error {
                if userCancelled {
                    print("🚫 Purchase cancelled by user")
                } else {
                    print("❌ Purchase failed with error: \(error.localizedDescription)")
                    completion(false, error)
                }
                return
            }

            print("✅ Purchase completed successfully")
            if let customerInfo = customerInfo {
                print("📦 All entitlements after purchase: \(customerInfo.entitlements.all.keys)")
                if let proEntitlement = customerInfo.entitlements["Pro"] {
                    print("🎯 Pro entitlement status:")
                    print("   - isActive: \(proEntitlement.isActive)")
                    print("   - productIdentifier: \(proEntitlement.productIdentifier)")
                }
            }

            DispatchQueue.main.async {
                let newPremiumStatus = customerInfo?.entitlements["Pro"]?.isActive == true
                print("🔄 Setting isPremium to: \(newPremiumStatus) after purchase")
                self?.isPremium = newPremiumStatus
                print("✓ isPremium is now: \(self?.isPremium ?? false)")
                completion(true, nil)
            }
        }
    }

    func restorePurchases(completion: @escaping (Bool, Error?) -> Void) {
        print("🔄 Restoring purchases...")
        Purchases.shared.restorePurchases { [weak self] customerInfo, error in
            if let error = error {
                print("❌ Restore failed with error: \(error.localizedDescription)")
                completion(false, error)
                return
            }

            print("✅ Restore completed successfully")
            if let customerInfo = customerInfo {
                print("📦 All entitlements after restore: \(customerInfo.entitlements.all.keys)")
                if let proEntitlement = customerInfo.entitlements["Pro"] {
                    print("🎯 Pro entitlement status:")
                    print("   - isActive: \(proEntitlement.isActive)")
                    print("   - productIdentifier: \(proEntitlement.productIdentifier)")
                }
            }

            DispatchQueue.main.async {
                let newPremiumStatus = customerInfo?.entitlements["Pro"]?.isActive == true
                print("🔄 Setting isPremium to: \(newPremiumStatus) after restore")
                self?.isPremium = newPremiumStatus
                print("✓ isPremium is now: \(self?.isPremium ?? false)")
                completion(true, nil)
            }
        }
    }
}
