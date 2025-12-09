import Foundation

protocol ProductMapManagerDelegate: class {
    func getFilters(_manager: ProductMapManager, didGetListSuccessfully message: String)
    func getFilters(_manager: ProductMapManager, didGetErrorWithMessage error: YKApiError)
    
    func productListing(_manager: ProductMapManager, didGetError error: YKApiError)
    func productListing(_manager: ProductMapManager, didGetSuccessProductListing message: String)
}

class ProductMapManager {
    
    //MARK:- Variables
    private weak var delegate: ProductMapManagerDelegate?
    var productFilter = ProductListingFilterModel()
    var getFilterReqModel = GetFiltersReqModel()
    var filtersDataModel: GetFilterDataModel?
    var productDataModel: WishListModel?
    var apiInProgress: Bool = false
    
    init(withDelegate: ProductMapManagerDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- APIs Integrations
    func getFiltersList() {
        APIHelper.makeAPIRequest(forAPI: .getFilters(withParam: getFilterReqModel), responseType: GetFilterDataModel.self) { [weak self](response) in
            guard let `self` = self else { return }
            switch response {
            case .error(let error):
                self.delegate?.getFilters(_manager: self, didGetErrorWithMessage: error)
            case .success(let responseData, let responseMessage):
                if let response = responseData {
                    self.filtersDataModel = response
                }
                self.delegate?.getFilters(_manager: self, didGetListSuccessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
    
    func getFilteredProducts() {
        guard !apiInProgress else { return }
        apiInProgress = true
        APIHelper.makeAPIRequest(forAPI: .getFilterProducts(withFilter: productFilter), responseType: WishListModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            self.apiInProgress = false
            switch response {
            case .error(let error):
                self.delegate?.productListing(_manager: self, didGetError: error)
            case .success(let responseData, let responseMessage):
                if let productsModel = responseData {
                    self.productDataModel = productsModel
                }
                self.delegate?.productListing(_manager: self, didGetSuccessProductListing: responseMessage ?? "")
            }
        }
    }
}
