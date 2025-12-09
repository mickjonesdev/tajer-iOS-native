//
//  YKFeatureCategoryManager.swift
//  YoKartBuyer
//
//  Created by Mac on 9/11/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

class YKFeatureCategoryManager {
    
      var featureCategoryListVM : FeatureCategoryModel?
    
    func featureCategory(collection_id: String,response: @escaping ResponseCallBack) {
        APIManager.featureCategory(collection_id: collection_id,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.featureCategoryParsing(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
    //MARK:- Feature Category List Parsing
    func featureCategoryParsing(responseDict : ResponseJSON){
        if let responseData = try? responseDict["data"].rawData() {
            do {
                featureCategoryListVM = try JSONDecoder().decode(FeatureCategoryModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
    }
}
