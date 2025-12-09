import Foundation

var isSellerRatingEnabled: Bool = false
var isShippingRatingEnabled: Bool = false
var isOtherRatingEnabled: Bool = false

protocol ProductReviewsViewModelDelegate: class {
    func getReviewDetails(_ viewModel: ProductReviewsViewModel, didRequestSuccessfully message: String)
    func getReviewDetails(_ viewModel: ProductReviewsViewModel, didGetErrorWithMessage error: YKApiError)
    func submitReview(_manager: ProductReviewsViewModel, didSentRequestSuccessfully message: String)
    func submitReview(_manager: ProductReviewsViewModel, didGetErrorWithMessage error: YKApiError)
}

class ProductReviewsViewModel {
    
    //MARK:- VARIABLE'S
    weak var delegate: ProductReviewsViewModelDelegate?
    var subCategoryModel: [RateSubCategoryVM]?
    
    lazy var manager: ProductReviewServiceManager = {
        let manager = ProductReviewServiceManager(withDelegate: self)
        return manager
    }()
    
    init(withDelegate: ProductReviewsViewModelDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- Set ContactView ModelData
    func getReviewDetails(opId: String) {
        Utils.showLoading()
        manager.getReviewTypes(id: opId)
    }
    
    func submitReviewForm() {
        Utils.showLoading()
        manager.submitReviewForm()
    }
    
    func updateView() {
        if let ratingModel = self.manager.reviewRatingModel?.otherRating {
            isOtherRatingEnabled = true
            subCategoryModel = ratingModel.map({RateSubCategoryVM(model: $0)})
        }
        
        if let _ = self.manager.reviewRatingModel?.shopRating {
            isSellerRatingEnabled = true
        }
        
        if let _ = self.manager.reviewRatingModel?.deliveryRating {
            isShippingRatingEnabled = true
        }
    }
}

extension ProductReviewsViewModel: ProductReviewServiceManagerDelegate {
    
    func getReviewDetails(_manager: ProductReviewServiceManager, didRequestSuccessfully message: String) {
        updateView()
        self.delegate?.getReviewDetails(self, didRequestSuccessfully: message)
    }
    
    func getReviewDetails(_manager: ProductReviewServiceManager, didGetErrorWithMessage error: YKApiError) {
        self.delegate?.getReviewDetails(self, didGetErrorWithMessage: error)
    }
    
    func submitReview(_manager: ProductReviewServiceManager, didSentRequestSuccessfully message: String) {
        self.delegate?.submitReview(_manager: self, didSentRequestSuccessfully: message)
    }
    
    func submitReview(_manager: ProductReviewServiceManager, didGetErrorWithMessage error: YKApiError) {
        self.delegate?.submitReview(_manager: self, didGetErrorWithMessage: error)
    }
}
