import Foundation
import UIKit

enum UserEditProfileFields : Int {
    case name
    case email
    case phone
    case dateOfBirth
    case country
    case state
    case city
    
    func title() -> String {
        switch self {
        case .name:
            return "\("app_labelname".localized) *"
        case .email:
            return "app_email".localized
        case .dateOfBirth:
            return "\("app_hint_date_of_birth".localized) *"
        case .phone:
            return "app_hint_phone_number".localized
        case .country:
            return "\("app_hint_country".localized) *"
        case .state:
            return "\("app_hint_state".localized) *"
        case .city:
            return "\("app_hint_city".localized) *"
        }
    }
    
    var keyboardType: UIKeyboardType {
        switch self {
        case .name, .dateOfBirth, .country, .state, .city:
            return .default
        case .email:
            return .emailAddress
        case .phone:
            return .phonePad
            
        }
    }
}

class EditProfileTextFieldViewModel {
    
    var error : Error?
    var textFieldType : UserEditProfileFields
    
    init(_ type : UserEditProfileFields) {
        self.textFieldType = type
    }
}

class UserEditProfileViewModel : NSObject {
    
    //MARK:- VARIABLES
    lazy var userEditProfileManager: UserEditProfileManager =  { [unowned self] in
        return UserEditProfileManager(delegate : self)
        }()
    
    lazy var editProfileTextFieldViewModels: [EditProfileTextFieldViewModel] = {
        let fieldsTypes: [UserEditProfileFields] = [.name , .email, .phone, .dateOfBirth, .country, .state, .city]
        let cellVMs = fieldsTypes.map( { EditProfileTextFieldViewModel($0) })
        return cellVMs
    }()
    
    //MARK:- DELEGATE
    var delegateVC : UserEditProfileViewController?
    var editProfileModel = EditProfileModel()
    var selectedCountryId : String = ""
    
    //MARK:- INIT
    init(delegate : UserEditProfileViewController) {
        self.delegateVC = delegate
    }
    
    //MARK:- GENERAL METHODS
//    func updateDialCode(dialCode: String) {
//        editProfileModel.User_phone_dcode = dialCode
//    }
    
    func getValue(forFieldType fieldType: UserEditProfileFields)-> String? {
        switch fieldType {
        case .name:
            return editProfileModel.name
        case .email:
            return editProfileModel.email
        case .dateOfBirth:
            return editProfileModel.dateOfBirth
        case .phone:
            return editProfileModel.phone
        case .country:
            return editProfileModel.country?.name
        case .state:
            return editProfileModel.state?.name
        case .city:
            return editProfileModel.city
        }
    }
    
    func setValue(forFieldType fieldType: UserEditProfileFields, value: String?) {
        switch fieldType {
        case .name:
            editProfileModel.name = value
        case .email:
            editProfileModel.email = value
        case .dateOfBirth:
            editProfileModel.dateOfBirth = value
        case .phone:
            editProfileModel.phone = value
        case .country:
            editProfileModel.country?.name = value
        case .state:
            editProfileModel.state?.name = value
        case .city:
            editProfileModel.city = value
        }
    }
    
    func tryValidateEditProfileDetails() {
        do {
            try editProfileModel.validateForm()
            Utils.showLoading(forTargetVC: self.delegateVC)
            userEditProfileManager.updateUserInfo(userDetails: editProfileModel)
            
        } catch let error {
            guard let formError = error as? EditProfileValidationError else {
                self.delegateVC?.showAlert(message: error.localizedDescription)
                return
            }
            switch formError {
            case .multiple(let errors):
                errors.forEach { (error) in
                    if let textfieldType = self.getTextFieldTypeForError(error) {
                        editProfileTextFieldViewModels.first(where: { $0.textFieldType == textfieldType })?.error = error
                    }
                }
                self.delegateVC?.profileFormDidGetError()
                
            default:
                self.delegateVC?.showAlert(message: formError.localizedDescription)
            }
        }
    }
    
    func removeProfileImage() {
        Utils.showLoading(forTargetVC: self.delegateVC)
        userEditProfileManager.removeProfileImage()
    }
    
    func getTextFieldTypeForError(_ error: EditProfileValidationError)-> UserEditProfileFields? {
        
        switch error {
        case .nameRequired:
            return .name
        case .emailRequired, .enterValidEmail:
            return .email
        case .dateOfBirthRequired:
            return .dateOfBirth
        case .phoneRequired, .enterValidPhoneNO, .validPhoneNumberLength :
            return .phone
        case .countryRequired:
            return .country
        case .stateRequired:
            return .state
        case .cityRequired:
            return .city
        case .multiple(_):
            return nil
        }
    }
}

//  MARK: USER_EDIT_PROFILE_MANAGER_DELEGATE
extension UserEditProfileViewModel : UserEditProfileManagerDelegate {
    
    func editProfile(_ manager: UserEditProfileManager, didSucessWithMessage message: String) {
        Utils.hideLoading(forTargetVC: self.delegateVC)
        UserDeafultData.userEmail = editProfileModel.email
        UserDeafultData.userPhone = editProfileModel.phone
        UserDeafultData.Username = editProfileModel.name
        self.delegateVC?.showAlert(message:message, title: "", otherButtons: nil, cancelTitle: "app_Ok".localized, cancelAction: { (Action) in
            NotificationCenter.default.post(name: .profileTabBarSeleted, object: nil)
            self.delegateVC?.navigationController?.popViewController(animated: true)
            DispatchQueue.main.async {
                self.delegateVC?.dismiss(animated: true)
            }
        })
    }
    
    func editProfile(_ manager: UserEditProfileManager, profileUpdatedSuccessfully message: String, imageUrl: String) {
        Utils.hideLoading(forTargetVC: self.delegateVC)
        self.editProfileModel.profileImgUrl = imageUrl
        UserDeafultData.userImage = imageUrl
        self.delegateVC?.showAlert(message: message)
        if let profileUrl = URL(string: UserDeafultData.userImage ?? "") {
            self.delegateVC?.updateProfileImage(url: profileUrl)
        }
    }
    
    func editProfile(_ manager: UserEditProfileManager, didGetError error: YKApiError) {
        Utils.hideLoading(forTargetVC: self.delegateVC)
        self.delegateVC?.showAlert(message: error.localizedDescription)
    }
    
    func editProfile(_ manager: UserEditProfileManager, didGetErrorInProfileUpdate error: YKApiError) {
        Utils.hideLoading(forTargetVC: self.delegateVC)
        self.delegateVC?.showAlert(message: error.localizedDescription)
    }
}
