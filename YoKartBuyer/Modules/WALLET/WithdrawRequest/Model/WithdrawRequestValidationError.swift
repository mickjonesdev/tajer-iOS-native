
import Foundation

enum WithdrawRequestValidationError: Error, LocalizedError {
    
    case amountRequired
    case validAmountRequired
    case bankNameRequired
    case accountHolderNameRequired
    case accountNumberRequired
    case ifscCodeRequired
    case bankAddressRequired
    case otherInfoRequired
    case multiple([WithdrawRequestValidationError])
    
    var errorDescription: String? {
        switch self {
        case .amountRequired:
            return "app_please_enter_withdrwal_amount".localized
        case .validAmountRequired:
            return "app_please_enter_valid_amount".localized
        case .bankNameRequired:
            return "app_please_enter_bank_name".localized
        case .accountHolderNameRequired:
            return "app_please_enter_account_holder_name".localized
        case .accountNumberRequired:
            return "app_please_enter_account_number".localized
        case .ifscCodeRequired:
            return "app_please_enter_IFSC_code".localized
        case .bankAddressRequired:
            return "app_please_enter_bank_address".localized
        case .otherInfoRequired:
            return "app_please_enter_other_info".localized
        case .multiple(_):
            return nil
        }
    }
}

      
