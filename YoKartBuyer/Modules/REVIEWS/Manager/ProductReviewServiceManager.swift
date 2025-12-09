import Foundation
import Foundation

protocol ProductReviewServiceManagerDelegate: class {
    func getReviewDetails(_manager: ProductReviewServiceManager, didRequestSuccessfully message: String)
    func getReviewDetails(_manager: ProductReviewServiceManager, didGetErrorWithMessage error: YKApiError)
    
    func submitReview(_manager: ProductReviewServiceManager, didSentRequestSuccessfully message: String)
    func submitReview(_manager: ProductReviewServiceManager, didGetErrorWithMessage error: YKApiError)
}

class ProductReviewServiceManager {
    
    //MARK:- Variables
   var writeReviewReqModel = WriteReviewReqModel()
   var reviewRatingModel : ReviewRatingModel?
   private weak var delegate: ProductReviewServiceManagerDelegate?
    init(withDelegate: ProductReviewServiceManagerDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- APIs Integrations
    
    func getReviewTypes(id: String) {
        APIHelper.makeAPIRequest(forAPI: .orderFeedbackForRating(orderId: id), responseType: ReviewRatingModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
            
            case .error(let error):
                self.delegate?.getReviewDetails(_manager: self, didGetErrorWithMessage: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.reviewRatingModel = response
                }
                self.delegate?.getReviewDetails(_manager: self, didRequestSuccessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    func submitReviewForm() { // Need to replace review api here
        APIHelper.makeAPIRequest(forAPI: .addReview(param:writeReviewReqModel), successCompletion: { [weak self](message) in
            guard let self = self else { return }
            self.delegate?.submitReview(_manager: self, didSentRequestSuccessfully: message ?? "")
        }) {[weak self] (error) in
            guard let self = self else { return }
            self.delegate?.submitReview(_manager: self, didGetErrorWithMessage: error)
        }
    }
}
