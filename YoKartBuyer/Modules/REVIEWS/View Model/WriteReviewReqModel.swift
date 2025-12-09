import Foundation
import UIKit
import SwiftyJSON
import Moya

class RatingReqModel {
    var rating:Int?
    var id: String
    
    init(id: String, rating:Int) {
        self.rating = rating
        self.id = id
    }
}

class WriteReviewReqModel {
    
    var orderId: Int?
    var productRating: RatingReqModel?
    var title : String?
    var descriptionn : String?
    var agreeToTerms : Int?
    var productImages: [UIImage] = []
    var sellerRating: RatingReqModel?
    var shippingRating: RatingReqModel?
    var otherRatings: [RatingReqModel] = []
   
    
    //MARK:- GENERAL METHOd
    func reqParameters() -> [String: Any] {
        var parameterDict  = [String : Any]()
        parameterDict["review_rating[\(productRating?.id ?? "")]"] = productRating?.rating
        parameterDict["review_rating[\(sellerRating?.id ?? "")]"] = sellerRating?.rating
        parameterDict["review_rating[\(shippingRating?.id ?? "")]"] = shippingRating?.rating
        
        for otherRating in otherRatings {
            parameterDict["review_rating[\(otherRating.id)]"] = otherRating.rating
        }
        
        parameterDict["op_id"] = orderId
        parameterDict["spreview_title"] = title
        parameterDict["spreview_description"] = descriptionn
        parameterDict["agree"] = agreeToTerms
        parameterDict["spreview_image[]"] = productImages
        
//        var formData = [MultipartFormData]()
//        for (index, image) in self.productImages.enumerated() {
//            formData.append(MultipartFormData(provider: .data(image.jpegData(compressionQuality: 0.2)!), name: "spreview_image", fileName: "image-\(index).jpeg", mimeType: "image/jpeg"))
//        }
//        print(formData)
//        parameterDict["spreview_image[]"] = Array(formData)

        return parameterDict
    }
    func validateForm() throws {
        
        var multipleError = [WriteReviewValidationError]()
        
        if ((self.title?.emptyIsNIL) == nil) {
            
            multipleError.append(.titleRequired)
        }
        
        if ((self.descriptionn?.emptyIsNIL) == nil) {
            
            multipleError.append(.desRequired)
        }
        
        
        
        if agreeToTerms == 0  {
            multipleError.append(.termsAndConditionsRequired)
        }
        
        if multipleError.count > 0 {
            throw WriteReviewValidationError.multiple(multipleError)
            
        }
    }
    
}
    
