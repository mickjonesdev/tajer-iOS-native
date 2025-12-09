import Foundation
import SKCountryPicker

protocol AddAddressViewModelDelegate {
     func addAddress(_viewModel: AddAddressViewModel, didGetError error: YKApiError)
     func addAddress(_viewModel: AddAddressViewModel, didAddAddressSuccessfully message: String)
}

enum AddAddressFields : Int {
    
    case full_name = 0
    case select_country
    case select_state
    case city
    case first_address
    case second_address
    case pincode
    case zone
    case street
    case bulidingNo
    case unitNo
    case phone_number
    case default_address
    case otp
    case addressType
    
    var title : String {
    
        switch self {
        case .full_name:
            return "\("app_labelname".localized) *"
        case .select_country:
            return "\("app_select_country".localized) *"
        case .select_state:
            return "\("app_hint_state".localized) *"
        case .city:
            return "\("app_hint_city".localized) *"
        case .first_address:
            return "\("app_address_line1".localized) *"
        case .second_address:
            return "app_address_line2".localized
        case .pincode:
            return "\("app_postal_code".localized) *"
        case .phone_number:
            return "\("app_hint_phone_number".localized) *"
        case .zone:
            return "\("app_zone".localized) *"
        case .street:
            return "\("app_street".localized) *"
        case .bulidingNo:
            return "\("app_bulding_no".localized) *"
        case .unitNo:
            return "\("app_unit_no".localized) *"
        case .default_address:
            return "\("app_otp_verification".localized) *"
        case .otp:
            return "\("app_otp_verification".localized) *"
        case .addressType:
            return ""
        }
    }
    
    var placeholder: String? {
        switch self {
            
        case .full_name:
            return "app_please_enter_your_name".localized
        case .select_country:
            return "app_please_select_country_name".localized
        case .select_state:
            return "app_please_select_state_name".localized
        case .city:
            return "app_select_city".localized
        case .first_address:
            return "app_enter_your_first_address".localized
        case .second_address:
            return "APP_ADDRESSLINE2_ERROR".localized
        case .pincode:
            return "app_please_enter_your_postal_code".localized
        case .phone_number:
            return "app_please_enter_phone_number".localized
     
        case .zone:
            return "app_please_enter_Zone".localized
        case .bulidingNo:
            return "app_please_enter_Building_No".localized
        case .street:
            return "app_please_enter_Street".localized
        case .unitNo:
            return "app_please_enter_Unit_No".localized
        case .addressType:
            return "app_select_address_type".localized
        case .otp:
            return "app_please_enter_otp".localized
        case .default_address:
            return ""
        }
    }
    
    var isDropDownField: Bool {
        switch self {
        case .full_name, .city, .first_address, .second_address, .pincode, .phone_number,.zone,.street,.bulidingNo,.unitNo,.otp:
            return false
        default:
            return true
        }
    }
}

class AddAddressFieldType {
    
    var fieldType : AddAddressFields
    var error : Error?
    
    init(_ type : AddAddressFields) {
        self.fieldType = type
    }
}

class AddAddressViewModel  {
    
    //MARK:- VARIABLE'S
   
    var addAddressFieldType : [AddAddressFieldType] = []
    var selectedCountry : LocationData?
    var country: Country?
    var otpSent = false

    private weak var delegateVC : AddAddressViewController?
    
    lazy var controller: YKAddAdressManager = {
        return YKAddAdressManager(withDelegate: self)
    }()
    
    private  var modelDelegate: AddAddressViewModelDelegate?
    
    //MARK:- INIT
    init(delegateVC : AddAddressViewController, modelDelegate: AddAddressViewModelDelegate) {
        self.delegateVC = delegateVC
        self.modelDelegate = modelDelegate
    }
    
//    init(withDelegate: AddAddressViewModelDelegate) {
//        self.delegate = withDelegate
//    }
    
    func addUserAddress() {
        Utils.showLoading()
        controller.addUserAddress()
    }
    
    
    //MARK:- GENERAL_FUNCTIONS
    func addFieldsForAddressForm(isOtpSent: Bool = false) {
        otpSent = isOtpSent
        let fieldsTypes: [AddAddressFields] = [.full_name, .select_country, .select_state, .city, .first_address, .second_address, .pincode,.zone,.street,.bulidingNo,.unitNo, .phone_number, .default_address]
        let fieldsTypesOTP: [AddAddressFields] = [.full_name, .select_country, .select_state, .city, .first_address, .second_address, .pincode,.zone,.street,.bulidingNo,.unitNo, .phone_number, .otp, .default_address]
        if isOtpSent {
            addAddressFieldType = fieldsTypesOTP.map( { AddAddressFieldType($0) })
        }
        else {
            addAddressFieldType = fieldsTypes.map( { AddAddressFieldType($0) })
        }
    }
    
    func numberOfRows() -> Int {
        return addAddressFieldType.count
    }
   
    func updateDefaultAddress(_ value : Bool) {
        
        let isDeafult = value ? "0": "1"
        
        controller.addAddressDataModel.is_default_address = isDeafult
    }
    
    func updateDialCode(_ value : String) {
        controller.addAddressDataModel.addr_phone_dcode = value
    }
    
    func getValue(forFieldType fieldType: AddAddressFields)-> String? {
        switch fieldType {
        case .full_name:
            return controller.addAddressDataModel.full_name
        case .city:
            return controller.addAddressDataModel.city
        case .first_address:
            return controller.addAddressDataModel.first_address
        case .second_address:
            return controller.addAddressDataModel.second_address
        case .pincode:
            return controller.addAddressDataModel.pincode
        case .phone_number:
            return controller.addAddressDataModel.phone_number
        case .select_state:
            return controller.addAddressDataModel.select_state?.name
        case .default_address:
            return controller.addAddressDataModel.is_default_address
        case .select_country:
            return controller.addAddressDataModel.select_country?.name
        case .addressType:
            return controller.addAddressDataModel.addressType
        case .zone:
            return controller.addAddressDataModel.addr_zone
        case .street:
            return controller.addAddressDataModel.addr_street
        case .bulidingNo:
            return controller.addAddressDataModel.addr_building_no
        case .unitNo:
            return controller.addAddressDataModel.addr_unit_no
        case .otp:
            return ""
        }
    }
    
    func setValue(forFieldType fieldType: AddAddressFields, value: String?) {
        switch fieldType {
        case .full_name:
            controller.addAddressDataModel.full_name = value
        case .select_state:
            controller.addAddressDataModel.select_state?.name = value
        case .city:
            controller.addAddressDataModel.city = value
        case .first_address:
            controller.addAddressDataModel.first_address = value
        case .second_address:
            controller.addAddressDataModel.second_address = value
        case .pincode:
            controller.addAddressDataModel.pincode = value
        case .phone_number:
            controller.addAddressDataModel.phone_number = value
        case .select_country:
            controller.addAddressDataModel.select_country?.name = value
        case .default_address:
          break
        case .addressType:
            controller.addAddressDataModel.addressType = value
        case .zone:
            controller.addAddressDataModel.addr_zone = value
        case .street:
            controller.addAddressDataModel.addr_street = value
        case .bulidingNo:
            controller.addAddressDataModel.addr_building_no = value
        case .unitNo:
            controller.addAddressDataModel.addr_unit_no = value
        case .otp :
            break
        }
    }
    
    func tryValidateAddressDetailForm()-> Bool {
        do {
            try controller.addAddressDataModel.validateForm(otpSent: self.otpSent)
            _ = controller.addAddressDataModel.addAddressRequestParameters()
            print("SUCCESS!!!!")
            addUserAddress()
            return true
            
        } catch let error {
            guard let formError = error as? AddAddressValidationError else {
                self.delegateVC?.showToast(withMessage: error.localizedDescription)
                    
                return false
            }
            switch formError {
            case .multiple(let errors):
                errors.forEach { (error) in
                    if let textfieldType = self.getTextFieldTypeForError(error) {
                        if textfieldType == .addressType {
                            self.delegateVC?.showToast(withMessage: error.localizedDescription)
                        }else {
                            addAddressFieldType.first(where: { $0.fieldType == textfieldType })?.error = error
                        }
                    }
                }
              self.delegateVC?.formDidGetError()
                
            default:
                self.delegateVC?.showToast(withMessage: formError.localizedDescription)
            }
            return false
        }
    }
    
    func getTextFieldTypeForError(_ error: AddAddressValidationError)-> AddAddressFields? {
        
        switch error {
        case .fullNameRequired:
            return .full_name
        case .countryRequired:
            return .select_country
        case .stateRequired:
            return .select_state
        case .cityRequired:
            return .city
        case .firstAddressRequired:
            return .first_address
        case .secondAddressRequired:
            return .second_address
        case .pincodeRequired:
            return .pincode
        case .phoneRequired:
            return .phone_number
        case .addressTypeRequired:
            return .addressType
        case .multiple(_):
            return nil
        case .zoneRequired:
            return .zone
        case .buildingNoRequired:
            return .bulidingNo
        case .streetRequired:
            return .street
        case .unitNoRequired:
            return .unitNo
        case .otpRequired:
            return .otp
        }
    }
}


//MARK:- Add Address Manager Delegate

extension AddAddressViewModel: AddAddressManagerDelegate {
    func addAddress(_manager: YKAddAdressManager, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.delegateVC?.addAddress(_viewModel: self, didGetError: error)
    }
    
    func addAddress(_manager: YKAddAdressManager, didAddAddressSuccessfully message: String) {
        Utils.hideLoading()
        self.delegateVC?.addAddress(_viewModel: self, didAddAddressSuccessfully: message)
    }
}
