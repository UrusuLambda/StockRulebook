
import SwiftUI
import Foundation
import UIKit
import GoogleMobileAds
//import RevenueCat

// Helper function for debug mode (you can implement this based on your needs)
func isDebugMode() -> Bool {
    #if DEBUG
    return true
    #else
    return false
    #endif
}

// Helper function for interstitial ad display logic (every 3rd time)
func shouldShowInterstitialAd() -> Bool {
    let key = "interstitialAdCounter"
    var counter = UserDefaults.standard.integer(forKey: key)
    counter += 1
    UserDefaults.standard.set(counter, forKey: key)

    // Show on 1st time, then every 3rd time (3, 6, 9, 12...)
    return counter == 1 || (counter > 1 && counter % 3 == 0)
}

class Reward: NSObject, FullScreenContentDelegate, ObservableObject {
    @Published var rewardLoaded: Bool = false
    var rewardedAd: RewardedAd?
    public var callbackFunc : ( () -> Void)? = nil

    override init() {
        super.init()
    }

    // リワード広告の読み込み
    func LoadReward() {
        RewardedAd.load(with: isDebugMode() ? "ca-app-pub-3940256099942544/1712485313": "ca-app-pub-5308314393131886/7545088762", request: Request()) { (ad, error) in
            if let _ = error {
                print("😭: " + NSLocalizedString("読み込みに失敗しました", comment: ""))
                self.rewardLoaded = false
                return
            }
            print("😍: " + NSLocalizedString("読み込みに成功しました", comment: ""))
            self.rewardLoaded = true
            self.rewardedAd = ad
            self.rewardedAd?.fullScreenContentDelegate = self
        }
    }

    // リワード広告の表示
    func ShowReward(callback: (()->Void)?) {
        //let root = UIApplication.shared.windows.first?.rootViewController
        self.callbackFunc = callback
        if let ad = rewardedAd {
            ad.present(from: nil, userDidEarnRewardHandler: {
                print("😍: " + NSLocalizedString("報酬を獲得しました", comment: ""))
                self.rewardLoaded = false
                self.callbackFunc?()
                
                //広告を更新
                self.LoadReward()
            })
        } else {
            print("😭: " + NSLocalizedString("広告の準備ができていませんでした", comment: ""))
            self.rewardLoaded = false
            self.LoadReward()
        }
    }
}

class Interstitial: NSObject, FullScreenContentDelegate, ObservableObject {
    @Published var interstitialAdLoaded: Bool = false
    @Published var interstitialAdFailed: Bool = false

    public var callbackFunc : ( () -> Void)? = nil
    
    var interstitialAd: InterstitialAd?

    override init() {
        super.init()
    }

    // リワード広告の読み込み
    func loadInterstitial() {
        InterstitialAd.load(with:
                                isDebugMode() ? "ca-app-pub-3940256099942544/4411468910":
                                "ca-app-pub-5308314393131886/8607174402",
                            request: Request()) { (ad, error) in
            if let _ = error {
                print("😭: " + NSLocalizedString("読み込みに失敗しました", comment: ""))
                self.interstitialAdLoaded = false
                self.interstitialAdFailed = true
                return
            }
            print("😍: " + NSLocalizedString("読み込みに成功しました", comment: ""))
            self.interstitialAdLoaded = true
            self.interstitialAdFailed = false
            self.interstitialAd = ad
            self.interstitialAd?.fullScreenContentDelegate = self
        }
    }

    // インタースティシャル広告の表示
    func presentInterstitial(callback: (()->Void)?) {
        self.callbackFunc = callback
        
        // Get the topmost view controller
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first,
              let rootVC = window.rootViewController else {
            print("😭: Could not find root view controller")
            self.callbackFunc?()
            return
        }
        
        let topVC = getTopViewController(from: rootVC)
        print("🎯 Top view controller: \(type(of: topVC)), presentedViewController: \(topVC.presentedViewController?.description ?? "nil")")
        
        if let ad = interstitialAd {
            print("🎯 Presenting interstitial ad from: \(type(of: topVC))")
            ad.present(from: topVC)
            self.interstitialAdLoaded = false
        } else {
            print("😭: " + NSLocalizedString("広告の準備ができていませんでした", comment: ""))
            self.interstitialAdLoaded = false
            self.loadInterstitial()
            self.callbackFunc?()
        }
    }
    
    // Helper function to get the topmost view controller
    private func getTopViewController(from viewController: UIViewController) -> UIViewController {
        if let presented = viewController.presentedViewController {
            return getTopViewController(from: presented)
        } else if let navigationController = viewController as? UINavigationController {
            return navigationController.topViewController ?? navigationController
        } else if let tabBarController = viewController as? UITabBarController {
            return tabBarController.selectedViewController ?? tabBarController
        } else {
            return viewController
        }
    }
    // 失敗通知
    func ad(_ ad: FullScreenPresentingAd, didFailToPresentFullScreenContentWithError error: Error) {
        print(NSLocalizedString("インタースティシャル広告の表示に失敗しました", comment: ""))
        print("\(error.localizedDescription)")
        self.interstitialAdLoaded = false
        self.interstitialAdFailed = false
        self.loadInterstitial()
        callbackFunc?()
    }

    // 表示通知
    func adWillPresentFullScreenContent(_ ad: FullScreenPresentingAd) {
        print(NSLocalizedString("インタースティシャル広告を表示しました", comment: ""))
        self.interstitialAdLoaded = false
        self.interstitialAdFailed = false
    }

    // クローズ通知
    func adDidDismissFullScreenContent(_ ad: FullScreenPresentingAd) {
        print(NSLocalizedString("インタースティシャル広告を閉じました", comment: ""))
        self.interstitialAdLoaded = false
        self.interstitialAdFailed = false
        callbackFunc?()
    }
}

struct AdMobBannerView: UIViewRepresentable {
    func makeUIView(context: Context) -> BannerView {
        let banner = BannerView(adSize: AdSizeBanner) // インスタンスを生成
        // 諸々の設定をしていく
        if( isDebugMode() ){
            banner.adUnitID = "ca-app-pub-3940256099942544/2934735716"
        }else{
            banner.adUnitID = "ca-app-pub-5308314393131886/3797415445"
        }
        
        banner.rootViewController = UIApplication.shared.windows.first?.rootViewController
        banner.load(Request())
        return banner // 最終的にインスタンスを返す
    }

    func updateUIView(_ uiView: BannerView, context: Context) {
      // 特にないのでメソッドだけ用意
    }
}

struct RectangleAdMobBannerView: UIViewRepresentable {
    func makeUIView(context: Context) -> BannerView {
        let banner = BannerView(adSize: AdSizeMediumRectangle) // インスタンスを生成
        // 諸々の設定をしていく
        if( isDebugMode() ){
            banner.adUnitID = "ca-app-pub-3940256099942544/2934735716"
        }else{
            banner.adUnitID = "ca-app-pub-5308314393131886/3797415445"
        }
        
        banner.rootViewController = UIApplication.shared.windows.first?.rootViewController
        banner.load(Request())
        return banner // 最終的にインスタンスを返す
    }

    func updateUIView(_ uiView: BannerView, context: Context) {
      // 特にないのでメソッドだけ用意
    }
}
