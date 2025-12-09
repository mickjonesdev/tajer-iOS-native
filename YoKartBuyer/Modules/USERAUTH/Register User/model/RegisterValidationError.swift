import Foundation

enum RegisterValidationError: Error, LocalizedError {
    case nameRequired
    case userNameRequired
    case emailRequired
    case phoneRequired
    case enterValidEmail
    case passwordRequired
    case requiredValidPassword
    case confirmPasswordRequired
    case confirmPasswordNotMatched
    case termsAndConditionsRequired
    case multiple([RegisterValidationError])
    
    var errorDescription: String? {
        switch self {
            
        case .nameRequired:
            return "app_please_enter_your_name".localized
        case .userNameRequired:
            return "app_Please_enter_your_username".localized
        case .emailRequired:
            return "app_please_enter_your_email_address".localized
        case .phoneRequired:
            return "app_please_enter_phone_number".localized
        case .requiredValidPassword:
            return "app_password_must_be_atleast_eight_characters_long_and_alphanumberic".localized
        case .enterValidEmail:
            return "app_please_enter_valid_email".localized
        case .passwordRequired:
            return "app_please_enter_your_password".localized
        case .confirmPasswordRequired:
            return "app_please_enter_your_confirm_password".localized
        case .confirmPasswordNotMatched:
            return "app_confirm_password_does_not_match".localized
        case .termsAndConditionsRequired:
            return "app_error_agree_terms_conditions".localized
        case .multiple(_):
            return nil
        }
    }
}

