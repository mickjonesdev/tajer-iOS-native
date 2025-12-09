//
//  AppDelegate.swift
//  YoKartBuyer
//
//  Created by Mac on 6/3/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import GoogleSignIn
import IQKeyboardManagerSwift
import UserNotifications
import Firebase
import FirebaseMessaging
import AuthenticationServices
import SwiftyJSON
import GoogleMaps
import GooglePlaces
import Stripe
import FBSDKLoginKit
import FBSDKCoreKit
import SDWebImage
import OneSignalFramework


let FACEBOOK_APP_ID = "354783852754694"
let GOOGLE_SIGNIN_CLIENT_ID = "584059993524-mlinle1lfckp32is2rpn1tnn15dav80a.apps.googleusercontent.com"


@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate,UNUserNotificationCenterDelegate{
    
    var window: UIWindow?
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        UserDefaults.standard.set(false, forKey: "_UIConstraintBasedLayoutLogUnsatisfiable")
        ApplicationDelegate.shared.application(
                    application,
                    didFinishLaunchingWithOptions: launchOptions
                )
        FirebaseApp.configure()
        AppStoreUpdate.shared.showAppStoreVersionUpdateAlert(isForceUpdate: true)
        LocalizableManager.shared.syncLocaliseData()
        DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(5), execute: {
            if #available(iOS 15, *) {
                let appearance = UINavigationBarAppearance()
                appearance.configureWithOpaqueBackground()
                appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
                appearance.backgroundColor = .white
                appearance.shadowImage = UIImage()
                appearance.shadowColor = .white
                UINavigationBar.appearance().isTranslucent = false
                UINavigationBar.appearance().barTintColor = .white//UIColor.appThemeNavigationColor
                UINavigationBar.appearance().standardAppearance = appearance
                UINavigationBar.appearance().scrollEdgeAppearance = appearance
            }
            UINavigationBar.appearance().backgroundColor = .white//UIColor.appThemeNavigationColor
            UINavigationBar.appearance().isTranslucent = false
            UINavigationBar.appearance().barTintColor = .white//UIColor.appThemeNavigationColor
            
        })
        //UITabBar.appearance().unselectedItemTintColor = UIColor.appThemeNavigationColor
        
        Settings.appID = FACEBOOK_APP_ID
        UNUserNotificationCenter.current().delegate = self

        if #available(iOS 10.0, *) {
            let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
            UNUserNotificationCenter.current().requestAuthorization(options: authOptions) { granted, error in
                DispatchQueue.main.async {
                    if granted {
                        application.registerForRemoteNotifications()
                    } else {
                        print("Notifications not allowed.")
                    }
                }
            }
            // ✅ Messaging delegate set immediately after request setup
            Messaging.messaging().delegate = self
            
        } else {
            let settings: UIUserNotificationSettings =
                UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
            application.registerUserNotificationSettings(settings)
            application.registerForRemoteNotifications()
        }
        //MARK:- Google Key Info
        let kGoogleAPIKey = "AIzaSyBi-J6fhaXVzK2k3sTc1wvq5Z7k_etYr2c"//"AIzaSyDu8Jcaz3rWu-e9I8xP2y2hSWnXYnW6IfY" // "AIzaSyBUqGzdCeuWKY1iQ4Py6eAG8-gbs4aCItk"
        GMSServices.provideAPIKey(kGoogleAPIKey)
        GMSPlacesClient.provideAPIKey(kGoogleAPIKey)
       
//        GIDSignIn.sharedInstance().clientID =  "290908768625-1klvktiov5bmilsuujgeoi26ssteqema.apps.googleusercontent.com" //"643699926404-0304pr0nrcdf5knotj2h3vc4i9br916u.apps.googleusercontent.com"
//        let kGoogleAPIKey =  "AIzaSyCcB0eQ9UCvHRV4l70_-omHuIovKC1FtbY" // "AIzaSyDu8J
      
        //MARK:- Keyboard Manger
        IQKeyboardManager.shared.enable = true
        IQKeyboardManager.shared.shouldResignOnTouchOutside = true
       //  IQKeyboardManager.shared.enableAutoToolbar = false
        
        //MARK:-Localization
        Locale.setupInitialLanguage()
        
        //MARK:- Strip Key
        StripeAPI.defaultPublishableKey  = "pk_test_fF9QOYb9bHwdjwoz9eorNYg600ZLhj3Rv8"
        STPPaymentConfiguration.shared.appleMerchantIdentifier = "merchant.com.ablysoft.YoKartV9Buyer"
        
        //MARK:- Remove Cache Memory
        SDImageCache.shared.clearMemory()
        SDImageCache.shared.clearDisk()
        //https://xd.adobe.com/view/119756f5-8091-4013-8539-fad71de00a15-44c4/screen/b1aec9c3-91f4-4d1a-b59a-6f4e74a7394e/
        // Remove this method to stop OneSignal Debugging
          OneSignal.Debug.setLogLevel(.LL_VERBOSE)
          
        
          // OneSignal initialization
          OneSignal.initialize("5652c9b5-8841-4a8e-8961-6e0cea0dfcf2", withLaunchOptions: launchOptions)
        OneSignal.Notifications.addClickListener(self)

        // requestPermission will show the native iOS notification permission prompt.
          // We recommend removing the following code and instead using an In-App Message to prompt for notification permission
          OneSignal.Notifications.requestPermission({ accepted in
            print("User accepted notifications: \(accepted)")
          }, fallbackToSettings: true)
          
         return true
    }
    
    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        
        let str_URL = url.absoluteString as NSString
        if str_URL.contains("fb\(FACEBOOK_APP_ID)"){
            return ApplicationDelegate.shared.application(
                app,
                open: (url as URL?)!,
                sourceApplication: options[UIApplication.OpenURLOptionsKey.sourceApplication] as? String,
                annotation: options[UIApplication.OpenURLOptionsKey.annotation])
        }
        return true
    }
    
    
    //  @available(iOS 10.0, *)
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        print("Handle push from background or closed\(response.notification.request.content.userInfo)")
        let userInfo : [AnyHashable : Any] = response.notification.request.content.userInfo
        let userInfoData = userInfo.toData
        print(userInfoData)
        guard let json = try? JSON(data: userInfoData) else { return }
        print(json)
        let customPush = json["isCustomPushNotification"].string
        if customPush == "1" {
            var recordID = ""
            let urlDetailsData = json["urlDetail"].string
            guard let urlObject = urlDetailsData?.convertToDictionary() else { return }
            recordID = urlObject["recordId"] as? String ?? "0"
            if let recordId = urlObject["recordId"] as? Int   {
                recordID = "\(recordId)"
            }
                let urlType = urlObject["urlType"] as? Int ?? 0
                let url     = urlObject["url"] as? String ?? ""
                let extra = urlObject["extra"] as? NSDictionary
                let collectionType = extra?["collectionType"] as? Int ?? 0
                NotificationHandler.shared.customNotificationHandling(notificationType: "", notificationurl: url, notificationId: recordID, notificationUrlType: urlType, collectionType: collectionType )
            
        }
        else {
//            DispatchQueue.main.async {
                    if let jsonType = json["type"].string, jsonType == "TXN" {
                        goToMainWalletTransaction()
                    }
            
        }
//        else {
//            let urls = findURLs(in: json)
//            print("Detected URLs: \(urls.first ?? "")")
//
//            if UserDeafultData.loginToken != nil {
//                DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: {
//                    UrlHandling.shared.universalUrlDetailsAPI(linkurl: urls.first ?? "")
//                })
//                return
//            }
//        }
        completionHandler()
    }
    
    func goToMainWalletTransaction() {
        DispatchQueue.main.async {
            guard let topVC = Utils.topViewController() else { return }
            if (topVC.isKind(of: SplashScreenVC.self)) {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    self.goToMainWalletTransaction()
                }
            }
            else {
                let storyboard = AppStoryboard.UserWallet.instance
                let walletVC = storyboard.instantiateViewController(withIdentifier: "MainWalletTranstionVC") as!  MainWalletTranstionVC
                walletVC.hidesBottomBarWhenPushed = true
                Utils.topViewController()?.navigationController?.pushViewController(walletVC, animated: true)
            }
        }
    }
    
    func findURLs(in json: JSON) -> [String] {
        var urls = [String]()
        
        switch json.type {
        case .string:
            let value = json.stringValue
            if value.starts(with: "http://") || value.starts(with: "https://") {
                urls.append(value)
            }
        case .dictionary:
            for (_, subJson) in json.dictionaryValue {
                urls.append(contentsOf: findURLs(in: subJson))
            }
        case .array:
            for subJson in json.arrayValue {
                urls.append(contentsOf: findURLs(in: subJson))
            }
        default:
            break
        }
        
        return urls
    }

    
    func loadJson(filename fileName: String) -> ProductModel? {
        if let url = Bundle.main.url(forResource: fileName, withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                let jsonData = try decoder.decode(ProductModel.self, from: data)
                return jsonData
            } catch {
                print("error:\(error)")
            }
        }
        return nil
    }
    @available(iOS 10.0, *)
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: (UNNotificationPresentationOptions) -> Void){
        completionHandler([.banner, .list, .sound, .badge])
        let userInfo = notification.request.content.userInfo
        print(userInfo)
        
    }
    
    
    func applicationWillResignActive(_ application: UIApplication) {
        
    }
    
    func applicationDidEnterBackground(_ application: UIApplication) {
        
    }
    
    func applicationWillEnterForeground(_ application: UIApplication) {
        
        // Called as part of the transition from the background to the active state; here you can undo many of the changes made on entering the background.
    }
    
    func applicationDidBecomeActive(_ application: UIApplication) {
        AppStoreUpdate.shared.showAppStoreVersionUpdateAlert(isForceUpdate: true)
        application.applicationIconBadgeNumber = 0
    }
    
    func applicationWillTerminate(_ application: UIApplication) {
        // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
    }
    

    func application(_ application: UIApplication,
              continue userActivity: NSUserActivity,
              restorationHandler: @escaping ([UIUserActivityRestoring]?) -> Void) -> Bool {
        guard let url = userActivity.webpageURL else { return false }
        
        print("Universal Link---- \(url)")
        //setRootView()
        let utlStr = url.absoluteString
        if utlStr.contains("guest-user/user-check-email-verification") {
            Utils.topViewController()?.tabBarController?.selectedIndex = 0
            Utils.topViewController()?.navigationController?.popToRootViewController(animated: false)
            Utils.showLoading(forTargetVC: Utils.topViewController()?.tabBarController)
            DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: {
                Utils.hideLoading(forTargetVC: Utils.topViewController()?.tabBarController)
            })
            let verifier = UserVerifier()
            verifier.verify(url: utlStr) { token in
                if let token = token {
                    print("✅ Token received: \(token)")
                    UserDeafultData.loginToken = token
                } else {
                    print("❌ No token found")
                }
            }
            return true
            
        }
        else {
            UrlHandling.shared.universalUrlDetailsAPI(linkurl: utlStr)
            return true
        }
    }
 
    
    //MARK:- Set Root
    
    func setMainRootView() {
        var myStroyboard = UIStoryboard()
        myStroyboard = UIStoryboard.init(name: "Main", bundle: nil)
        let mainViewController = myStroyboard.instantiateViewController(withIdentifier: "MainTabBarVC") as! MainTabBarVC
        self.window?.rootViewController = mainViewController
        self.window?.makeKeyAndVisible()
    }
}

extension AppDelegate : MessagingDelegate {
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        print("FCM token: \(String(describing: fcmToken))")
        UserDeafultData.firebaseToken = fcmToken
    }
    
    func messaging(_ messaging: Messaging, didReceive remoteMessage: MessagingDelegate) {
        print("Received data message: \(remoteMessage)")
        
    }
    
    
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable: Any], fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
        Messaging.messaging().appDidReceiveMessage(userInfo)
        print(userInfo)
        completionHandler(UIBackgroundFetchResult.newData)
    }
    
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any]) {
        print(userInfo)
        
    }
    
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        
    }
    
    func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
       // print(error)
    }
    
}

extension AppDelegate : OSNotificationClickListener {
    func onClick(event: OSNotificationClickEvent) {
        print("Notification clicked: \(event.jsonRepresentation())")
        let json = event.jsonRepresentation()
        // Convert dictionary to Data
        guard let data = try? JSONSerialization.data(withJSONObject: json, options: []) else { return }
        guard let json = try? JSON(data: data) else { return }

        let urls = findURLs(in: json)
        print("urls: \(urls)")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3, execute: {
                UrlHandling.shared.universalUrlDetailsAPI(linkurl: urls.first ?? "")
            })
    }
}

