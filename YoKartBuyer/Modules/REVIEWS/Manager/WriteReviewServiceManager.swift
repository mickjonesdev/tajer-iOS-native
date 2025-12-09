import Foundation

protocol WriteReviewServiceManagerDelegate: AnyObject {
    func submitReview(_manager: WriteReviewServiceManager, didSentRequestSuccessfully message: String)
    func submitReview(_manager: WriteReviewServiceManager, didGetErrorWithMessage error: YKApiError)
}

class WriteReviewServiceManager {
    
    //MARK:- Variables
    var writeReviewReqModel = WriteReviewReqModel()
   private weak var delegate: WriteReviewServiceManagerDelegate?
    init(withDelegate: WriteReviewServiceManagerDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- APIs Integrations
    
    func submitReviewForm() { // Need to replace review api here
        APIHelper.makeAPIRequest(forAPI: .addReview(param: writeReviewReqModel), successCompletion: { [weak self](message) in
            guard let self = self else { return }
            self.delegate?.submitReview(_manager: self, didSentRequestSuccessfully: message ?? "")
        }) {[weak self] (error) in
            guard let self = self else { return }
            self.delegate?.submitReview(_manager: self, didGetErrorWithMessage: error)
        }
    }
    
}
