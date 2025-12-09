import Foundation

protocol CategoryFilterManagerDelegate: class {
    func getCategory(_manager: CategoryFilterManager, didGetDataSuccessfully message: String)
    func getCategory(_manager: CategoryFilterManager, didGetErrorWithMessage error: YKApiError)
}

class CategoryFilterManager {
    
    //MARK:- Variables
   var categroyResponseModel: CategoryMainModel?
   private weak var delegate: CategoryFilterManagerDelegate?
    init(withDelegate: CategoryFilterManagerDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- APIs Integrations
    func getCategoriesList(parentId :Int) {
        APIHelper.makeAPIRequest(forAPI: .categoryData(parentId: parentId), responseType: CategoryMainModel.self) { [weak self] (response) in
            guard let `self` = self else { return }
            switch response {
                
            case .error(let error):
                self.delegate?.getCategory(_manager: self, didGetErrorWithMessage: error)
            case .success(let responseData, let responseMessage):
                guard let model = responseData else  { return }
                self.categroyResponseModel = model
                self.delegate?.getCategory(_manager: self, didGetDataSuccessfully: responseMessage?.localizedDescription ?? "")
            }
        }
    }
}
