import Foundation
import UIKit

enum WithdrawRequestFields : Int {
    case amount
    case bank_name
    case account_holder_name
    case account_number
    case ifsc_code
    case bank_address
    case other_info
    
    func title() -> String {
        switch self {
        case .amount:
            return "app_hint_amount".localized
        case .bank_name:
            return "app_caption_bank_name".localized
        case .account_holder_name:
            return "app_caption_account_holder_name".localized
        case .account_number:
            return "app_caption_account_number".localized
        case .ifsc_code:
            return "app_caption_ifsc_code".localized
        case .bank_address:
            return "app_caption_bank_address".localized
        case .other_info:
            return "app_caption_other_info".localized
        }
    }
    
    var keyboardType: UIKeyboardType {
        switch self {
        case .bank_name, .account_holder_name, .ifsc_code, .bank_address, .other_info:
            return .default
        case .amount:
            return .decimalPad
        case .account_number:
            return .numberPad
        }
    }
}

class WithdrawRequestTextFieldViewModel {
    
    var error : Error?
    var textFieldType : WithdrawRequestFields
    
    init(_ type : WithdrawRequestFields) {
        self.textFieldType = type
    }
}

class WithdrawRequestViewModel : NSObject {
    
    //MARK:- VARIABLES
    private lazy var withdrawRequestManager: WithdrawRequestManager =  { [unowned self] in
        return WithdrawRequestManager(delegate : self)
        }()
    
    lazy var withdrawRequestTextFieldVM: [WithdrawRequestTextFieldViewModel] = {
        let fieldsTypes: [WithdrawRequestFields] = [.amount , .bank_name, .account_holder_name, .account_number, .ifsc_code, .bank_address, .other_info]
        let cellVMs = fieldsTypes.map( { WithdrawRequestTextFieldViewModel($0) })
        return cellVMs
    }()
    
    //MARK:- DELEGATE
    var delegateVC : WithdrawRequestViewController?
    var withdrawRequestDataModel = WithdrawRequestDataModel()
    var selectedCountryId : String = ""
    var userProfileDataModel: UserProfileMainDataModel?
    //MARK:- INIT
    init(delegate : WithdrawRequestViewController) {
        self.delegateVC = delegate
    }
    
    //MARK:- GENERAL METHODS
    
    func getValue(forFieldType fieldType: WithdrawRequestFields)-> String? {
        switch fieldType {
        case .amount:
            return withdrawRequestDataModel.amount
        case .bank_name:
            return withdrawRequestDataModel.ub_bank_name
        case .account_holder_name:
            return withdrawRequestDataModel.ub_account_holder_name
        case .account_number:
            return withdrawRequestDataModel.ub_account_number
        case .ifsc_code:
            return withdrawRequestDataModel.ub_ifsc_swift_code
        case .bank_address:
            return withdrawRequestDataModel.ub_bank_address
        case .other_info:
            return withdrawRequestDataModel.other_info
        }
    }
    
    func setValue(forFieldType fieldType: WithdrawRequestFields, value: String?) {
        switch fieldType {
        case .amount:
            withdrawRequestDataModel.amount = value
        case .bank_name:
            withdrawRequestDataModel.ub_bank_name = value
        case .account_holder_name:
            withdrawRequestDataModel.ub_account_holder_name = value
        case .account_number:
            withdrawRequestDataModel.ub_account_number = value
        case .ifsc_code:
            withdrawRequestDataModel.ub_ifsc_swift_code = value
        case .bank_address:
            withdrawRequestDataModel.ub_bank_address = value
        case .other_info:
            withdrawRequestDataModel.other_info = value
        }
    }
    
    func getUserProfileInfo() {
        Utils.showLoading(forTargetVC: self.delegateVC)
        withdrawRequestManager.getUserProfileData()
    }
    
    func tryValidateBankDetailsForm() {
        do {
            try withdrawRequestDataModel.validateForm()
            Utils.showLoading(forTargetVC: self.delegateVC)
            withdrawRequestManager.withdrawRequest(bankDetail: withdrawRequestDataModel)
            
        } catch let error {
            guard let formError = error as? WithdrawRequestValidationError else {
                self.delegateVC?.showAlert(message: error.localizedDescription)
                return
            }
            switch formError {
            case .multiple(let errors):
                errors.forEach { (error) in
                    if let textfieldType = self.getTextFieldTypeForError(error) {
                        withdrawRequestTextFieldVM.first(where: { $0.textFieldType == textfieldType })?.error = error
                    }
                }
                self.delegateVC?.refreshTable()
                
            default:
                self.delegateVC?.showAlert(message: formError.localizedDescription)
            }
        }
    }
    
    func getTextFieldTypeForError(_ error: WithdrawRequestValidationError)-> WithdrawRequestFields? {
        
        switch error {
        case .amountRequired, .validAmountRequired:
            return .amount
        case .bankNameRequired:
            return .bank_name
        case .accountHolderNameRequired:
            return .account_holder_name
        case .accountNumberRequired :
            return .account_number
        case .ifscCodeRequired:
            return .ifsc_code
        case .bankAddressRequired:
            return .bank_address
        case .otherInfoRequired:
            return .other_info
        case .multiple(_):
            return nil

        }
    }
}

//  MARK: USER_EDIT_PROFILE_MANAGER_DELEGATE
extension WithdrawRequestViewModel : WithdrawRequestManagerDelegate {
      
    func withdrawRequest(_ manager: WithdrawRequestManager, didSucessWithMessage message: String) {
        Utils.hideLoading(forTargetVC: self.delegateVC)
        self.delegateVC?.showAlert(message:message, title: "", otherButtons: nil, cancelTitle: "app_Ok".localized, cancelAction: { (Action) in
            NotificationCenter.default.post(name: .refershTranscations, object: nil)
            self.delegateVC?.navigationController?.popViewController(animated: true)
        })
    }
    
    func withdrawRequest(_ manager: WithdrawRequestManager, didGetError error: YKApiError) {
        Utils.hideLoading(forTargetVC: self.delegateVC)
        self.delegateVC?.showAlert(message: error.localizedDescription)
    }
    
    // GET PROFILE INFO
    func getProfileInfo(_ manager: WithdrawRequestManager, didSucessWithMessage message: String, profileData: UserProfileMainDataModel) {
        Utils.hideLoading(forTargetVC: self.delegateVC)
        
        self.userProfileDataModel = profileData // Code to save profile data in main model
        let bankDetails = profileData.bankInfo
        withdrawRequestDataModel.ub_bank_name = bankDetails?.ub_bank_name
        withdrawRequestDataModel.ub_account_holder_name = bankDetails?.ub_account_holder_name
        withdrawRequestDataModel.ub_account_number = bankDetails?.ub_account_number
        withdrawRequestDataModel.ub_ifsc_swift_code = bankDetails?.ub_ifsc_swift_code
        withdrawRequestDataModel.ub_bank_address = bankDetails?.ub_bank_address
        self.delegateVC?.refreshTable()
    }
    
    func getProfileInfo(_ manager: WithdrawRequestManager, didGetError error: YKApiError) {
        Utils.hideLoading(forTargetVC: self.delegateVC)
        self.delegateVC?.showAlert(message: error.localizedDescription)
    }
    
}
