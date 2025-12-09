import Foundation

protocol ConatctUsManagerDelegate: AnyObject {
    func contactUsManger(_manager: YKContactUsManager, didSentContactRequestSuccessfully message: String)
    func conatctUsManager(_manager: YKContactUsManager, didGetErrorWithMessage error: YKApiError)
}

class YKContactUsManager {
    
    //MARK:- Variables
    
   private weak var delegate: ConatctUsManagerDelegate?
    
   var contactformModel : ContactUsModel = ContactUsModel()
    
    init(withDelegate: ConatctUsManagerDelegate) {
        self.delegate = withDelegate
    }
    
    //MARK:- APIs Integrations
    
    func submitContactUsForm() {
        YKNetworkHelper().makeAPIRequest(forAPI: .submitContactUsForm(contactUsModel: contactformModel), successCompletion: { [weak self](message) in
            guard let self = self else { return }
            self.delegate?.contactUsManger(_manager: self, didSentContactRequestSuccessfully: message ?? "")
        }) {[weak self] (error) in
            guard let self = self else { return }
            self.delegate?.conatctUsManager(_manager: self, didGetErrorWithMessage: error)
        }
    }
    
}
