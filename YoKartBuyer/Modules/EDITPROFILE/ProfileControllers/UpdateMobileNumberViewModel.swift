import Foundation

protocol UpdateMobileNumberViewModelDelegate: class {
    func getOtp(_manager: UpdateMobileNumberViewModel, didVerifiedUserSucessfully message: String)
    func getOtp(_manager: UpdateMobileNumberViewModel, didGetError error: YKApiError)
}

extension UpdateMobileNumberViewModelDelegate {
    func updateFirebaseToken(_manager: UpdateMobileNumberViewModel, updatedSuccessfully message: String) {}
    func updateEmail(_manager: UpdateMobileNumberViewModel, updatedSuccessfully message: String) {}
}

class UpdateMobileNumberViewModel {
    
    
    //MARK:- VARIABLE'S
    weak var delegate: UpdateMobileNumberViewModelDelegate?
    
    lazy var controller: UpdateMobileNumberManager = {
        let manager = UpdateMobileNumberManager(withDelegate: self)
        return manager
    }()
        
    init(withDelegate: UpdateMobileNumberViewModelDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- update number
    func getOtp() {
        Utils.showLoading()
        controller.getOtp()
    }
    
    func updateFirebaseToken() {
        Utils.showLoading()
        controller.UpdateFireBaseToken()
    }
    
    func verifyEmail() {
        Utils.showLoading()
        controller.VerifyEmail()
    }
}

//MARK:- ContactUs Manager Delegate Methods

extension UpdateMobileNumberViewModel: UpdateMobileNumberManagerDelegate {
    
    func updateFirebaseToken(_manager: UpdateMobileNumberManager, updatedSuccessfully message: String) {
        self.delegate?.updateFirebaseToken(_manager: self, updatedSuccessfully: message)
    }
    
    func updateEmail(_manager: UpdateMobileNumberManager, updatedSuccessfully message: String) {
        self.delegate?.updateEmail(_manager: self, updatedSuccessfully: message)
    }
    
    func getOtp(_manager: UpdateMobileNumberManager, didVerifiedUserSucessfully message: String) {
        self.delegate?.getOtp(_manager: self, didVerifiedUserSucessfully: message)
    }
    
    func getOtp(_manager: UpdateMobileNumberManager, didGetError error: YKApiError) {
        self.delegate?.getOtp(_manager: self, didGetError: error)
    }
}

