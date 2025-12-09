import Foundation
import SwiftyJSON
import Moya

protocol UserEditProfileManagerDelegate : AnyObject {
    
    func editProfile(_ manager : UserEditProfileManager, didSucessWithMessage message: String)
    func editProfile(_ manager: UserEditProfileManager, didGetError error: YKApiError)
    func editProfile(_ manager: UserEditProfileManager, profileUpdatedSuccessfully message : String, imageUrl : String)
    func editProfile(_ manager: UserEditProfileManager, didGetErrorInProfileUpdate error : YKApiError)
}

class UserEditProfileManager {
    
    //MARK:- DELEGATE
    weak var delegate : UserEditProfileManagerDelegate?
    var updateImageResponseModel = UpdateImageResponseModel()
    //MARK:- INIT
    init(delegate : UserEditProfileManagerDelegate) {
        self.delegate = delegate
    }
    
    //MARK:- GENERAL METHOD
    func updateUserInfo(userDetails: EditProfileModel) {
        
        APIHelper.makeAPIRequest(forAPI: .updateUserInfo(userDetails: userDetails), successCompletion: { [weak self] (response) in
            guard let `self` = self else { return }
            self.delegate?.editProfile(self, didSucessWithMessage: response?.localizedDescription ?? "")
        }) { [weak self](error) in
            guard let `self` = self else { return }
            self.delegate?.editProfile(self, didGetError: error)
        }
    }
    
    func removeProfileImage() {
        
        YKNetworkHelper().makeAPIRequest(forAPI: .removeProfileImage, responseType: RemoveImageResponseModel.self) { [weak self](response) in
            switch response {
            
            case .error(let error):
                guard let `self` = self else { return }
                self.delegate?.editProfile(self, didGetErrorInProfileUpdate: error)
            case .success(let responseData, let responseMessage):
                guard let `self` = self else { return }
                if let respionseData = responseData {
                    self.delegate?.editProfile(self, profileUpdatedSuccessfully: responseMessage?.localizedDescription ?? "", imageUrl: respionseData.userImage ?? "")
                }
            }
        }
    }
    
    func changeUserImage(image: JSONDictionary,completion: @escaping(Bool, String?) ->()) {
        APIHelper.makeAPIRequest(forAPI: .changeUserImage(image: image), responseType: UpdateImageResponseModel.self) { [weak self] (response) in
            guard let self = self else { return }
            switch response {
            
            case .error(error: let error):
                completion(false, error.localizedDescription)
            case .success(responseData: let responseData, responseMessage: let responseMessage):
                if let response = responseData {
                    self.updateImageResponseModel = response
                    UserDeafultData.userImage = response.userImage
                }
                completion(true, responseMessage?.localizedDescription)
            }
        }
    }
}

struct UpdateImageResponseModel: Codable {
    var userImage: String?
    var file: String?
}
