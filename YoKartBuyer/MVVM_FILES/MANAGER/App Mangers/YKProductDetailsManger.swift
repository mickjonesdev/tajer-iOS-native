//
//  YKProductDetailsManger.swift
//  YoKartBuyer
//
//  Created by Mac on 6/25/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import SwiftyJSON

class YKProductDetailsManger {
    //var productDetailsData : SingleProductModel?
    var productModelData : ProductModel?
    var productDetail : WishListProductsModel?
    var buyTogether:[WishListProductsModel]?
    var reviewImagesListArr :[ReviewImages] = []
    func productDetail(productId: String,page:Int,response: @escaping ResponseCallBack) {
        APIManager.productDetail(productId: productId, page: page,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
               self.productListData(responseDict : responseData)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    //Parsing Data
    func productListData(responseDict : ResponseJSON){
       if let responseData = try? responseDict["data"].rawData() {
           do {
               
               productModelData = try JSONDecoder().decode(ProductModel.self, from: responseData)
           let productDetail = try JSONDecoder().decode(ProductModel.self, from: responseData)
               if let data = productDetail.data{
                   for item in data{
                       if item.type == "2"{
                           if let productImageArr = item.content?.productImagesArr{
                               for item2 in productImageArr{
                                   print(item2.afile_id)
                               }
                           }
                       }else if item.type == "3"{
                           if let optionRowsArr = item.content?.optionRows{
                               for item3 in optionRowsArr{
                                   print(item3.option_id)
                               }
                           }

                       }else if item.type == "1"{
                           if let productDetail = item.content?.procuctDetail{
                               self.productDetail = productDetail
                               print(productDetail.brand_name)
                           }

                       }else if item.type == "6"{
                           if let buyTogather = item.content?.buyTogether{
                               self.buyTogether = buyTogather
                           }

                       }else if item.type == "9"{
                           if let reviewData = item.content?.reviewData{
                               self.reviewImagesListArr.removeAll()
                               for item in reviewData.withImagesDict?.imageReviewsList ?? []{
                                   self.reviewImagesListArr.append(contentsOf: item.reviewImagesListArr ?? [])
                               }
                               
                           }

                       }
                   }
               }
               
           } catch let error {
               print(error)
               }
           }
       }
   }
