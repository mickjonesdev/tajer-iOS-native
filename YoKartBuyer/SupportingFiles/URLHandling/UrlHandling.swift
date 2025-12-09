//
//  UrlHandling.swift
//  YoKartBuyer
//
//  Created by Mac on 1/3/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit
import Alamofire
import SwiftyJSON

class UrlHandling : NSObject {
 
    static let shared = UrlHandling()
    var window: UIWindow?
    
    func universalUrlDetailsAPI(linkurl : String) {
        let parameterDictionary = ["url" : linkurl]
        let url = URL(string: "\(BASE_API_URL)/home/get-url-segments-detail")!
        var request = URLRequest(url: url)
        
        request.httpMethod = "POST"
        var output: String = ""
        for (key,value) in parameterDictionary {
            output +=  "\(key)=\(value)&"
        }
        output = String(output.dropLast())
        request.httpBody = output.data(using: .utf8)
        let session = URLSession.shared
        session.dataTask(with: request) { (data, response, error) in
            if let response = response {
                print(response)
            }
            if let data = data {
                do {
                    let json = try JSONSerialization.jsonObject(with: data, options: [])
                    print(json)
                    let jsonData = try JSON(data: data)
                    print(jsonData.dictionaryObject?.prettyPrintedJSON ?? "")
                    let status = jsonData["status"]
                    if status == "1" {
                        let responseData = jsonData["data"] ["urlSegmentsDetail"]
                        let ID = responseData["recordId"].string
                        let urlType = responseData["urlType"].string
                        let extraResponseData =  jsonData["data"] ["urlSegmentsDetail"]["extra"]
                        let collectionType = extraResponseData["collectionType"].string
                        let referralToken = extraResponseData["referralToken"].string
                        self.setUniversalLinkingRoot(id: ID ?? "", type: urlType ?? "", collectionType: collectionType ?? "", referalToken: referralToken ?? "")
                    }
                
                } catch {
                    print(error)
                }
            }
            }.resume()
       
     }
    
    func setUniversalLinkingRoot(id : String,type : String,collectionType : String, referalToken: String) {
        DispatchQueue.main.async {
            guard let topVC = Utils.topViewController() else { return }
                 if (topVC.isKind(of: SplashScreenVC.self)) {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        self.setUniversalLinkingRoot(id: id, type: type, collectionType: collectionType, referalToken: referalToken)
                       }
                }
                
                if let currentNav = topVC.navigationController {
                    if currentNav.isKind(of: UserAuthNavigation.self) {
                        currentNav.dismiss(animated: true) {
                            DispatchQueue.main.async {
                                self.setUniversalLinkingRoot(id: id, type: type, collectionType: collectionType, referalToken: referalToken)
                            }
                        }
                    }
                }
                let tabController = topVC.tabBarController
                tabController?.selectedIndex = 0
                let homeManinNavigation = tabController?.selectedViewController as? UINavigationController
                homeManinNavigation?.popToRootViewController(animated: false)
                print("---\(topVC)")
                
                switch type {
//                case "1":
//                    homeManinNavigation?.topViewController?.handleProductDetailPage(productId: id)
                 case "2": // Open ShopPage
                    homeManinNavigation?.topViewController?.handleShopDetailsPage(shopId: id, shopName: "")
                 
                 case "3": // Open Product Detail Page
                    homeManinNavigation?.topViewController?.handleProductDetailPage(productId: id)
                
                 case "4": //Open Category Type Products
                    Utils.topViewController()?.openAllProductListPage(type: .categoryList, id: id, title: "")
                 
                case "5": //Open Brands Type Products
                    Utils.topViewController()?.openAllProductListPage(type: .brandList, id: id, title: "")
                 
                 case "6": // Open Collection Page
                    switch collectionType {
                    case "1": // Product Listing Page
                        homeManinNavigation?.topViewController?.handleCollectionsPage(collectionID: id)
                    
                    case "2": // Category Listing Page
                        homeManinNavigation?.topViewController?.openCollectionCategotyListing(collectionId: id)
                    
                    case "3": // Shop Listing Page
                        homeManinNavigation?.topViewController?.openBrowseshopListingPage(notificationID: id)
                   
                    case "4": // Brands Listing Page
                        homeManinNavigation?.topViewController?.openBrandsListingPage(notificationID: id, isBrandType: true)
                   
                    default:
                        let tabController = topVC.tabBarController
                        tabController?.selectedIndex = 0
                    }
                
                case "7": // Open Contact Us page
                     homeManinNavigation?.topViewController?.handleContactusPage()
                    
                case "8": //Open Login Page
                    if UserDeafultData.loginToken == nil {
                       homeManinNavigation?.topViewController?.prsentUserLoginPage()
                    } else {
                    
                    }
                case "9": //Open Register Page
                    if UserDeafultData.loginToken == nil {
                        if referalToken != "" {
                            UserDeafultData.referalToken = referalToken
                        }
                        homeManinNavigation?.topViewController?.presentLoginPage()
                    } else {
                       
                    }
                case "11":
                    homeManinNavigation?.topViewController?.openBlogDetailsPage(blogID: id, blogName: "")
                    
                 
                default:
                    guard let topVC = Utils.topViewController() else { return }
                    let tabController = topVC.tabBarController
                    tabController?.selectedIndex = 0
                    let homeManinNavigation = tabController?.selectedViewController as? UINavigationController
                    homeManinNavigation?.popToRootViewController(animated: false)
                    
//                    if notificationurl != ""  {
//                        let urlString = BASE_API_URL.appending(notificationurl)
//                        if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
//                           UIApplication.shared.openURL(url)
//                        }
//                    }
                    
                 }
                
            }
     
    }

}
