//
//  ReviewWithImageViewModel.swift
//  YoKartBuyer
//
//  Created by iOS on 10/04/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import Foundation
protocol ReviewWithImageViewDelegate:AnyObject{
    func didUpdatTableView()
}
class ReviewWithImageViewModel{
    //typealias ResponseCallBack = ((Bool, String?, NSError?) -> ())
    var baseReviewDataModelWithImage:BaseReviewDataModel?
    var baseReviewDataModelWithOutImage:BaseReviewDataModel?
    var helpFulBaseReviewDataModel:HelpFulBaseReviewDataModel?
    weak var objReviewWithImageViewDelegate:ReviewWithImageViewDelegate?
    func getDetailWithImages(selprod_id:String,withImage:String,withoutImage:String,page:String,response: @escaping ResponseCallBack){
        APIManager.getReviewDetail(selprod_id: selprod_id, withImage: withImage, withoutImage: withoutImage, page: page) { responseDict in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                self.parseData(responseDict : responseData, withImage: withImage)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        } failureCallback: { errorReason, error in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }

    }
    //Parsing Data
    func parseData(responseDict : ResponseJSON,withImage:String){
        if let responseData = try? responseDict.rawData() {
            do {
                if withImage == "1"{
                    let baseReviewDataModel = try JSONDecoder().decode(BaseReviewDataModel.self, from: responseData)
                    if self.baseReviewDataModelWithImage == nil{
                        self.baseReviewDataModelWithImage = baseReviewDataModel
                    }else{
                        self.baseReviewDataModelWithImage?.data?.reviewsList?.append(contentsOf: baseReviewDataModel.data?.reviewsList ?? [])
                    }
                }else{
                    let baseReviewDataModel = try JSONDecoder().decode(BaseReviewDataModel.self, from: responseData)
                    if self.baseReviewDataModelWithOutImage == nil{
                        self.baseReviewDataModelWithOutImage = baseReviewDataModel
                    }else{
                        self.baseReviewDataModelWithOutImage?.data?.reviewsList?.append(contentsOf: baseReviewDataModel.data?.reviewsList ?? [])
                    }
                }
                 
            } catch let error {
                print(error)
            }
        }
    }
    func isHelpFulReview(reviewId : Int,isHelpful : Int,response: @escaping ResponseCallBack){
        APIManager.reviewHelpful(reviewId : reviewId,isHelpful : isHelpful,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            
            if success == "1"{
                self.parseHelpFullResponse(responseDict : responseData, reviewId: reviewId)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    //Parsing Data
    func parseHelpFullResponse(responseDict : ResponseJSON,reviewId:Int){
        if let responseData = try? responseDict.rawData() {
            do {
                let helpFulBaseReviewDataModel = try JSONDecoder().decode(HelpFulBaseReviewDataModel.self, from: responseData)
                if let index = self.baseReviewDataModelWithImage?.data?.reviewsList?.firstIndex(where: {$0.spreview_id == String(reviewId) }){
                    self.baseReviewDataModelWithImage?.data?.reviewsList?[index].helpful = helpFulBaseReviewDataModel.data?.helpful ?? "0"
                    self.baseReviewDataModelWithImage?.data?.reviewsList?[index].notHelpful = helpFulBaseReviewDataModel.data?.notHelpful ?? "0"
                }
                if let index = self.baseReviewDataModelWithOutImage?.data?.reviewsList?.firstIndex(where: {$0.spreview_id == String(reviewId) }){
                    self.baseReviewDataModelWithOutImage?.data?.reviewsList?[index].notHelpful = helpFulBaseReviewDataModel.data?.notHelpful ?? "0"
                    self.baseReviewDataModelWithOutImage?.data?.reviewsList?[index].helpful = helpFulBaseReviewDataModel.data?.helpful ?? "0"
                }
                
                self.objReviewWithImageViewDelegate?.didUpdatTableView()
            } catch let error {
                print(error)
            }
        }
    }
}
