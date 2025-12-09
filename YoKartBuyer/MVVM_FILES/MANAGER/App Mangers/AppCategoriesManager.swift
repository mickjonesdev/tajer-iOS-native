//
//  AppCategoriesManager.swift
//  YoKartBuyer
//
//  Created by Mac on 6/24/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON

class AppCategoriesManager {
    var categoryResponseModel: CategoryDataModel?
    
    func getCategoryList(parentId: Int,response: @escaping ResponseCallBack) {
        APIManager.getCategoryList(parentId: parentId,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1" {
                self.categoryDataResponse(userData : responseData["data"])
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    func categoryDataResponse(userData : JSON){
        let currencySymbol = userData[APIKeys.kcurrencySymbol].string ?? ""
        let totalFavouriteItems = userData[APIKeys.ktotalFavouriteItems].string ?? ""
        let totalUnreadMessageCount = userData[APIKeys.ktotalUnreadMessageCount].string ?? ""
        let totalUnreadNotificationCount = userData[APIKeys.ktotalUnreadMessageCount].string ?? ""
        let cartItemsCount = userData[APIKeys.kcartItemsCount].string ?? ""
        var categotyList: [CategoryData]? = nil
        var constantData = MainModel()
        constantData = MainModel.init(currencySymbol: currencySymbol, totalFavouriteItems: totalFavouriteItems, totalUnreadMessageCount: totalUnreadMessageCount, totalUnreadNotificationCount: totalUnreadNotificationCount, cartItemsCount: cartItemsCount,privacyPolicyLink : "",faqLink : "")
        
        if let categoryData = try? userData["categories"].rawData() {
            do {
                categotyList = try JSONDecoder().decode([CategoryData].self, from: categoryData)
            } catch let error {
                print(error)
            }
        }
        categoryResponseModel = CategoryDataModel.init(data: constantData, categoryItems: categotyList)
    }
}
