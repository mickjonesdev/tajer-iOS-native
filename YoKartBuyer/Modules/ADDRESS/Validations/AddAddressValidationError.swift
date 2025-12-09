import Foundation

enum AddAddressValidationError: Error, LocalizedError {
    case fullNameRequired
    case countryRequired
    case stateRequired
    case cityRequired
    case firstAddressRequired
    case secondAddressRequired
    case pincodeRequired
    case phoneRequired
    case zoneRequired
    case buildingNoRequired
    case streetRequired
    case unitNoRequired
    case addressTypeRequired
    case otpRequired
    case multiple([AddAddressValidationError])
    
    var errorDescription: String? {
        switch self {
            
        case .fullNameRequired:
            return "app_please_enter_your_name".localized
        case .countryRequired:
            return "app_please_select_country_name".localized
        case .stateRequired:
            return "app_please_select_state_name".localized
        case .cityRequired:
            return "app_select_city".localized
        case .firstAddressRequired:
            return "app_enter_your_first_address".localized
        case .secondAddressRequired:
            return "Please enter value for second address."
        case .pincodeRequired:
            return "app_please_enter_your_postal_code".localized
        case .phoneRequired:
            return "app_please_enter_phone_number".localized
     
        case .zoneRequired:
            return "app_please_enter_Zone".localized
        case .buildingNoRequired:
            return "app_please_enter_Building_No".localized
        case .streetRequired:
            return "app_please_enter_Street".localized
        case .unitNoRequired:
            return "app_please_enter_Unit_No".localized
        case .addressTypeRequired:
            return "app_select_address_type".localized
        case .otpRequired:
            return "app_please_enter_valid_otp".localized
        case .multiple(_):
            return nil
            
       
        }
    }
}

