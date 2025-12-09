//
//  NotificationHandler.swift
//  YoKartBuyer
//
//  Created by Mac on 1/6/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit


class NotificationHandler : NSObject {
    
    static let shared = NotificationHandler()
    
    func customNotificationHandling(notificationType : String,notificationurl : String,notificationId : String,notificationUrlType : Int,collectionType : Int) {
        DispatchQueue.main.async {
            guard let topVC = Utils.topViewController() else { return }
             if (topVC.isKind(of: SplashScreenVC.self)) {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    self.customNotificationHandling(notificationType: notificationType, notificationurl: notificationurl, notificationId: notificationId, notificationUrlType: notificationUrlType, collectionType: collectionType)
                   }
            }
            
            if let currentNav = topVC.navigationController {
                if currentNav.isKind(of: UserAuthNavigation.self) {
                    currentNav.dismiss(animated: true) {
                        DispatchQueue.main.async {
                            self.customNotificationHandling(notificationType: notificationType, notificationurl: notificationurl, notificationId: notificationId, notificationUrlType: notificationUrlType, collectionType: collectionType)
                        }
                    }
                }
            }
            let tabController = topVC.tabBarController
            tabController?.selectedIndex = 0
            let homeManinNavigation = tabController?.selectedViewController as? UINavigationController
            homeManinNavigation?.popToRootViewController(animated: false)
            print("---\(topVC)")
            
            switch notificationUrlType {
             case 2: // Open ShopPage
                homeManinNavigation?.topViewController?.handleShopDetailsPage(shopId: notificationId, shopName: "")
             
             case 3: // Open Product Detail Page
                homeManinNavigation?.topViewController?.handleProductDetailPage(productId: notificationId)
            
             case 4: //Open Category Type Products
                Utils.topViewController()?.openAllProductListPage(type: .categoryList, id: notificationId, title: "")
             
             case 5: //Open Brands Type Products
                Utils.topViewController()?.openAllProductListPage(type: .brandList, id: notificationId, title: "")

             case 6: // Open Collection Page
                switch collectionType {
                case 1: // Product Listing Page
                    homeManinNavigation?.topViewController?.handleCollectionsPage(collectionID: notificationId)
                
                case 2: // Category Listing Page
                    homeManinNavigation?.topViewController?.openCollectionCategotyListing(collectionId: notificationId)
                
                case 3: // Shop Listing Page
                    homeManinNavigation?.topViewController?.openBrowseshopListingPage(notificationID: notificationId)
               
                case 4: // Brands Listing Page
                    homeManinNavigation?.topViewController?.openBrandsListingPage(notificationID: notificationId, isBrandType: true)
               
                default:
                    let tabController = topVC.tabBarController
                    tabController?.selectedIndex = 0
                }
            
            case 7: // Open Contact Us page
                 homeManinNavigation?.topViewController?.handleContactusPage()
                
            case 8: //Open Register Page
                if UserDeafultData.loginToken == nil {
                    homeManinNavigation?.topViewController?.presentLoginPage()
                }
                
            case 9:  //Open Login Page
                if UserDeafultData.loginToken == nil {
                    homeManinNavigation?.topViewController?.prsentUserLoginPage()
                }
                
            case 11:
                homeManinNavigation?.topViewController?.openBlogDetailsPage(blogID: notificationId, blogName: "")
                
             
            default:
                guard let topVC = Utils.topViewController() else { return }
                let tabController = topVC.tabBarController
                tabController?.selectedIndex = 0
                let homeManinNavigation = tabController?.selectedViewController as? UINavigationController
                homeManinNavigation?.popToRootViewController(animated: false)
                
                if notificationurl != ""  {
                    let urlString = BASE_API_URL.appending(notificationurl)
                    if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
                        UIApplication.shared.open(url, options: [:])
                    }
                }
                
             }
            
        }
    }
    
    func notificationHandle() {
        DispatchQueue.main.async {
            guard let topVC = Utils.topViewController() else { return }
            if (topVC.isKind(of: SplashScreenVC.self)) {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    self.notificationHandle()
               }
            }
            let tabController = topVC.tabBarController
            tabController?.selectedIndex = 0
            let homeManinNavigation = tabController?.selectedViewController as? UINavigationController
            homeManinNavigation?.popToRootViewController(animated: false)
            homeManinNavigation?.topViewController?.handleNotificationPage()
        }
    }
    
    func customNotificationInAppHandling(notificationType : String,notificationurl : String,notificationId : String,notificationUrlType : Int,collectionType : Int) {
        guard let topVC = Utils.topViewController() else { return }
        switch notificationUrlType {
         case 2: // Open ShopPage
            // Utils.topViewController()?.handleShopDetailsPage(shopId: notificationId)
            topVC.handleShopDetailsPage(shopId: notificationId, shopName: "")
         
         case 3: // Open Product Detail Page
             //Utils.topViewController()?.handleProductDetailPage(productId: notificationId)
            topVC.handleProductDetailPage(productId: notificationId)
        
         case 4: //Open Category Type Products
             topVC.openAllProductListPage(type: .categoryList, id: notificationId, title: "")
         
         case 5: //Open Brands Type Products
            topVC.openAllProductListPage(type: .brandList, id: notificationId, title: "")
         
         case 6: // Open Collection Page
            switch collectionType {
            case 1: // Product Listing Page
                //topVC.handleCollectionsPage(collectionID: notificationId)
                topVC.productLayoutCollectionList(collectionId: notificationId, collectionName: "")
            
            case 2: // Category Listing Page
                topVC.openCollectionCategotyListing(collectionId: notificationId)
            
            case 3: // Shop Listing Page
                topVC.openBrowseshopListingPage(notificationID: notificationId)
           
            case 4: // Brands Listing Page
                topVC.openBrandsListingPage(notificationID: notificationId, isBrandType: true)
           
            default:
                let tabController = topVC.tabBarController
                tabController?.selectedIndex = 0
            }
        
        case 7: // Open Contact Us page
             topVC.handleContactusPage()
            
        case 8: //Open Register Page
            if UserDeafultData.loginToken == nil {
                topVC.prsentUserLoginSignUpPage()
            } else {
            
            }
        case 9:  //Open Login Page
            if UserDeafultData.loginToken == nil {
                topVC.prsentUserLoginPage()
            } else {
               
            }
        case 11:
            topVC.openBlogDetailsPage(blogID: notificationId, blogName: "")
            
            
         
        default:
            guard let _ = Utils.topViewController() else { return }
            
            if notificationurl != ""  {
                
                if notificationurl.contains("https:") {
                    //  let urlString = BASE_API_URL.appending(notificationurl)
                      if let url = URL(string: notificationurl), UIApplication.shared.canOpenURL(url) {
                          UIApplication.shared.open(url, options: [:])
                      }
                } else{
                     let urlString = BASE_API_URL.appending(notificationurl)
                      if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
                          UIApplication.shared.open(url, options: [:])
                      }
                }
            }
         }
    }
}

