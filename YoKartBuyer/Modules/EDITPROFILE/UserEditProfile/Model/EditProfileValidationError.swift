import Foundation

enum EditProfileValidationError: Error, LocalizedError {
    case nameRequired
    case emailRequired
    case enterValidEmail
    case dateOfBirthRequired
    case phoneRequired
    case enterValidPhoneNO
    case validPhoneNumberLength
    case countryRequired
    case stateRequired
    case cityRequired
    case multiple([EditProfileValidationError])
    
    var errorDescription: String? {
        switch self {
            
        case .nameRequired:
            return "app_Please_enter_your_username".localized
        case .emailRequired:
            return "app_please_enter_your_email_address".localized
        case .enterValidEmail:
            return "app_please_enter_valid_email".localized
        case .dateOfBirthRequired:
            return "dob_required".localized
        case .phoneRequired:
            return "phone_required".localized
        case .enterValidPhoneNO:
            return "app_please_enter_valid_phone_number".localized
        case .countryRequired:
            return "app_please_select_country_name".localized
        case .stateRequired:
            return "app_please_select_state_name".localized
        case .cityRequired:
            return "app_select_city".localized
        case .validPhoneNumberLength:
            return "app_phone_Length".localized
        case .multiple(_):
            return nil
        }
    }
}
