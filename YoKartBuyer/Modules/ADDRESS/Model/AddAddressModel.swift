import Foundation
import SKCountryPicker

class AddAddressModel {
    
    var full_name : String?
    var select_country : LocationData?
    var select_state : LocationData?
    var city : String?
    var first_address : String?
    var second_address : String?
    var pincode : String?
    var phone_number : String?
    var addr_building_no:String?
    var addr_unit_no:String?
    var addr_street:String?
    var addr_zone:String?
    var is_default_address : String? = "1"
    var addressType: String?
    var addressId: String?
    var addr_phone_dcode: String?
    var otpCode: String?
    var country: Country?
    
    //MARK:- GENERAL METHOD
    func addAddressRequestParameters() -> [String: Any] {
        var addressDict  = [String : Any]()
        addressDict["addr_name"] = full_name
        addressDict["addr_country_id"] = select_country?.id.toInt
        addressDict["addr_state_id"] = select_state?.id.toInt
        addressDict["addr_city"] = city
        addressDict["addr_address1"] = first_address
        addressDict["addr_address2"] = second_address
        addressDict["addr_zip"] = pincode
        addressDict["addr_phone"] = phone_number
        addressDict["isDefault"] = is_default_address
        addressDict["ua_identifier"] = addressType
        addressDict["addr_id"] = addressId
        addressDict["addr_title"] = addressType
        addressDict["addr_phone_otp"] = otpCode
        addressDict["addr_unit_no"] = addr_unit_no
        addressDict["addr_building_no"] = addr_building_no
        addressDict["addr_street"] = addr_street
        addressDict["addr_zone"] = addr_zone

        addressDict["addr_phone_dcode"] = addr_phone_dcode
        return addressDict
    }
    
    init() {}
    
    init(addressModel: AddressListingDataModel?) {
        self.full_name = addressModel?.addr_name
        self.select_country = LocationData(id: addressModel?.addr_country_id, name: addressModel?.country_name)
        self.select_state = LocationData(id: addressModel?.addr_state_id, name: addressModel?.state_name)
        self.city = addressModel?.addr_city
        self.first_address = addressModel?.addr_address1
        self.second_address = addressModel?.addr_address2
        self.pincode = addressModel?.addr_zip
        self.phone_number = addressModel?.addr_phone
        self.is_default_address = addressModel?.addr_is_default ?? "0"
        self.addressType = addressModel?.addr_title
        self.addressId = addressModel?.addr_id
        self.addr_building_no = addressModel?.addr_building_no
        self.addr_unit_no = addressModel?.addr_unit_no
        self.addr_street = addressModel?.addr_street
        self.addr_zone = addressModel?.addr_zone
    }
    
    func validateForm(otpSent: Bool = false) throws {
        
        var multipleError = [AddAddressValidationError]()
        
        if ((self.addressType?.emptyIsNIL) == nil) {
            multipleError.append(.addressTypeRequired)
        }
        
        if ((self.full_name?.emptyIsNIL) == nil) {
            
            multipleError.append(.fullNameRequired)
        }
        
        if ((self.select_country?.id?.emptyIsNIL) == nil) {
            
            multipleError.append(.countryRequired)
        }
        
        if ((self.select_state?.id?.emptyIsNIL) == nil) { 
            
            multipleError.append(.stateRequired)
        }
        if ((self.city?.emptyIsNIL) == nil) {
            multipleError.append(.cityRequired)
        }
        
        if ((self.first_address?.emptyIsNIL) == nil) {
            
            multipleError.append(.firstAddressRequired)
        }
        if ((self.second_address?.emptyIsNIL) == nil) {
            //multipleError.append(.secondAddressRequired)
        }
        
        if ((self.pincode?.emptyIsNIL) == nil) {
            multipleError.append(.pincodeRequired)
        }
        if ((self.addr_unit_no?.emptyIsNIL) == nil) {
            multipleError.append(.unitNoRequired)
        }
        if ((self.addr_street?.emptyIsNIL) == nil) {
            multipleError.append(.streetRequired)
        }
        if ((self.addr_zone?.emptyIsNIL) == nil) {
            multipleError.append(.zoneRequired)
        }
        if ((self.addr_building_no?.emptyIsNIL) == nil) {
            multipleError.append(.buildingNoRequired)
        }
        
        if ((self.phone_number?.emptyIsNIL) == nil) {
            
            multipleError.append(.phoneRequired)
        }
        
        if ((self.otpCode?.emptyIsNIL) == nil) && otpSent == true {
            multipleError.append(.otpRequired)
        }
        
        if multipleError.count > 0 {
            throw AddAddressValidationError.multiple(multipleError)
            
        } else {
            
            let _ =  self.addAddressRequestParameters()
        }
    }
}



struct OTPSentModel: Codable {
    let isVerified: Bool?
    let msg: String?
    let status: Bool?
    
    enum CodingKeys: String, CodingKey {

        case isVerified = "isVerified"
        case msg = "msg"
        case status = "status"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        isVerified = try values.decodeIfPresent(Bool.self, forKey: .isVerified)
        status = try values.decodeIfPresent(Bool.self, forKey: .status)
        msg = try values.decodeIfPresent(String.self, forKey: .msg)
    }
    
    // Manual initializer
    init(isVerified: Bool?, msg: String?, status: Bool?) {
        self.isVerified = isVerified
        self.msg = msg
        self.status = status
    }
}

struct RemoveCardModel: Codable {
    let msg: String?
    let status: Int?
    
    enum CodingKeys: String, CodingKey {
        case msg = "msg"
        case status = "status"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        status = try values.decodeIfPresent(Int.self, forKey: .status)
        msg = try values.decodeIfPresent(String.self, forKey: .msg)
    }
    
    // Manual initializer
    init(msg: String?, status: Int?) {
        self.msg = msg
        self.status = status
    }
}
