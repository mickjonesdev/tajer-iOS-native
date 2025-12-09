import Foundation

protocol CategoryFilterViewModelDelegate: AnyObject {
    func categoryList(_ viewModel: CategoryFilterViewModel, didGetResponseSuccessfully message: String)
    func categoryList(_ viewModel: CategoryFilterViewModel, didGetErrorWithMessage error: YKApiError)
}

class CategoryFilterViewModel {
    
    //MARK:- VARIABLE'S
    weak var delegate: CategoryFilterViewModelDelegate?
    
    lazy var manager: CategoryFilterManager = {
        let manager = CategoryFilterManager(withDelegate: self)
        return manager
    }()
   
    init(withDelegate: CategoryFilterViewModelDelegate) {
        self.delegate = withDelegate
    }
       
    func getCategoriesList(id: Int) {
        Utils.showLoading()
        manager.getCategoriesList(parentId: id)
    }
}

//MARK:- ContactUs Manager Delegate Methods

extension CategoryFilterViewModel: CategoryFilterManagerDelegate {
    
    func getCategory(_manager: CategoryFilterManager, didGetDataSuccessfully message: String) {
        self.delegate?.categoryList(self, didGetResponseSuccessfully: message)
    }
    
    func getCategory(_manager: CategoryFilterManager, didGetErrorWithMessage error: YKApiError) {
        self.delegate?.categoryList(self, didGetErrorWithMessage: error)
    }
}
