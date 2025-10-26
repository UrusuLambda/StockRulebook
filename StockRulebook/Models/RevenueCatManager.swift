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

        checkSubscriptionStatus()
        fetchOfferings()
    }

    func checkSubscriptionStatus() {
        Purchases.shared.getCustomerInfo { [weak self] customerInfo, error in
            guard let customerInfo = customerInfo, error == nil else {
                print("Failed to get customer info: \(String(describing: error))")
                return
            }

            DispatchQueue.main.async {
                self?.isPremium = customerInfo.entitlements["Pro"]?.isActive == true
            }
        }
    }

    func fetchOfferings() {
        Purchases.shared.getOfferings { [weak self] offerings, error in
            guard let offerings = offerings, error == nil else {
                print("Failed to fetch offerings: \(String(describing: error))")
                return
            }

            DispatchQueue.main.async {
                self?.offerings = offerings
            }
        }
    }

    func purchase(package: Package, completion: @escaping (Bool, Error?) -> Void) {
        Purchases.shared.purchase(package: package) { [weak self] transaction, customerInfo, error, userCancelled in
            if let error = error {
                if !userCancelled {
                    completion(false, error)
                }
                return
            }

            DispatchQueue.main.async {
                self?.isPremium = customerInfo?.entitlements["Pro"]?.isActive == true
                completion(true, nil)
            }
        }
    }

    func restorePurchases(completion: @escaping (Bool, Error?) -> Void) {
        Purchases.shared.restorePurchases { [weak self] customerInfo, error in
            if let error = error {
                completion(false, error)
                return
            }

            DispatchQueue.main.async {
                self?.isPremium = customerInfo?.entitlements["Pro"]?.isActive == true
                completion(true, nil)
            }
        }
    }
}
