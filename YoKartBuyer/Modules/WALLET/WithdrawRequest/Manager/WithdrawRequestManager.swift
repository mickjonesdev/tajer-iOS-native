import Foundation
import SwiftyJSON
import Moya

protocol WithdrawRequestManagerDelegate : AnyObject {
    
    func withdrawRequest(_ manager : WithdrawRequestManager, didSucessWithMessage message: String)
    func withdrawRequest(_ manager: WithdrawRequestManager, didGetError error: YKApiError)
    
    func getProfileInfo(_ manager : WithdrawRequestManager, didSucessWithMessage message: String, profileData : UserProfileMainDataModel)
    func getProfileInfo(_ manager: WithdrawRequestManager, didGetError error: YKApiError)
}

class WithdrawRequestManager {
    
//    //MARK:- DELEGATE
    weak var delegate : WithdrawRequestManagerDelegate?
    
    //MARK:- INIT
    init(delegate : WithdrawRequestManagerDelegate) {
        self.delegate = delegate
    }
    
    //MARK:- GENERAL METHOD
    func withdrawRequest(bankDetail: WithdrawRequestDataModel) {
        APIHelper.makeAPIRequest(forAPI: .withdrawalRequest(bankDetails: bankDetail), successCompletion: { [weak self] (response) in
            guard let `self` = self else { return }
            self.delegate?.withdrawRequest(self, didSucessWithMessage: response?.localizedDescription ?? "")
        }) { [weak self](error) in
            guard let `self` = self else { return }
            self.delegate?.withdrawRequest(self, didGetError: error)
        }
    }
    
    // Get User Profile APi
    func getUserProfileData() {
        YKNetworkHelper().makeAPIRequest(forAPI: .getUserProfile, responseType: UserProfileMainDataModel.self) { [weak self](response) in
            switch response {
                
            case .error(let error):
                guard let `self` = self else { return }
                self.delegate?.getProfileInfo(self, didGetError: error)
            case .success(let responseData, let responseMessage):
                guard let `self` = self else { return }
                if let responseData = responseData {
                    self.delegate?.getProfileInfo(self, didSucessWithMessage: responseMessage ?? "", profileData: responseData)
                }
            }
        }
    }
}
