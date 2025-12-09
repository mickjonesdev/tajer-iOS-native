import Foundation

enum ContactUsValidationError: Error, LocalizedError {
    case fullNameRequired
    case emailRequired
    case validEmail
    case phoneRequired
    case messageRequired
    case agreeTermsRequired
    case multiple([ContactUsValidationError])
    
    var errorDescription: String? {
        switch self {
            
        case .fullNameRequired:
            return "app_please_enter_your_name".localized
        case .emailRequired:
            return "app_please_enter_your_email_address".localized
        case .phoneRequired:
            return "app_please_enter_phone_number".localized
        case .messageRequired:
            return "app_please_enter_message".localized
        case .agreeTermsRequired:
            return "app_terms_condition_and_privacy_policy_is_mandatory".localized
        case .multiple(_):
            return nil
        case .validEmail:
            return "app_please_enter_valid_email".localized
        }
    }
}

