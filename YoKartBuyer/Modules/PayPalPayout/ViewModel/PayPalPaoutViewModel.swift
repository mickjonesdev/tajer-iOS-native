import Foundation

enum PaypalWithDrawValidateError: Error, LocalizedError {
    case amountRequried
    case emailRequired
    case validEmail
    case paypalIdRequried
    case multipleError(error: [PaypalWithDrawValidateError])
    
    var errorDescription: String? {
        switch self {
        
        case .amountRequried:
            return "app_hint_amount".localized
        case .emailRequired:
            return "app_please_enter_your_email_address".localized
        case .validEmail:
            return "app_please_enter_valid_email".localized
        case .paypalIdRequried:
            return "Please Enter PayPal Id"
        case .multipleError:
            return nil
        }
    }
}

enum PayPalWithDrawTFType {
    case amount
    case email
    case papPalId
    
    var title: String {
        switch self {
        
        case .amount:
            return "app_label_amount".localized
        case .email:
            return "app_email".localized
        case .papPalId:
            return "Paypal ID"
        }
    }
}

protocol PayPalPaoutViewModelDelegate: AnyObject {
    func paypalPayOut(_viewModel: PayPalPaoutViewModel, didSentWithdrawRequestSucessfully message: String)
    func paypalPayOut(_viewModel: PayPalPaoutViewModel, didGetError error: YKApiError)
}

class PayPalPaoutViewModel {
    
    //MARK:- Variables
    
    weak var delegate: PayPalPaoutViewModelDelegate?
    
    var amountTF = PayPalWithdrawTextfieldVM(type: .amount)
    var emailTF = PayPalWithdrawTextfieldVM(type: .email)
    var papalIdTF = PayPalWithdrawTextfieldVM(type: .papPalId)
    var multipleError: [PaypalWithDrawValidateError] = []
    
    lazy var controller: PayPalPaoutManager = {
        let manager = PayPalPaoutManager(withDelegate: self)
        return manager
    }()
    
    //MARK:- INIT
    init(withDelegate delegate: PayPalPaoutViewModelDelegate?) {
        self.delegate = delegate
    }
    
    //MARK:- Set Data
    func setupBankTransferData(value: String, textFieldType:  PayPalWithDrawTFType) {
        switch textFieldType {
        
        case .amount:
            controller.paypalModel.amount = value.toFloat
        case .email:
            controller.paypalModel.email = value
        case .papPalId:
            controller.paypalModel.papPalId = value
        }
    }
    
    func updateBankInformation() throws {
        try checkWithDrawrequestValidations()
        Utils.showLoading()
        controller.payaplWithDrawRequest()
    }
    
    func checkWithDrawrequestValidations() throws  {
        multipleError = []
        
        if ((controller.paypalModel.amount == nil)) {
            amountTF.error = .amountRequried
            multipleError.append(.amountRequried)
        }
        
        if ((controller.paypalModel.email?.emptyIsNIL) == nil) {
            emailTF.error =  .emailRequired
            multipleError.append(.emailRequired)
        }
        if let newEmail = controller.paypalModel.email?.emptyIsNIL {
            if !newEmail.isValidEmail {
                emailTF.error = .validEmail
                multipleError.append(.validEmail)
            }
        }
        
        if ((controller.paypalModel.papPalId?.emptyIsNIL) == nil) {
            papalIdTF.error =  .paypalIdRequried
            multipleError.append(.paypalIdRequried)
        }
        
        if multipleError.count != 0 {
            throw PaypalWithDrawValidateError.multipleError(error: multipleError)
        }
    }
}

class PayPalWithdrawTextfieldVM {
    var error: PaypalWithDrawValidateError?
    var type: PayPalWithDrawTFType
    
    init(type: PayPalWithDrawTFType) {
        self.type = type
    }
}

//MARK:- Manager Delegate Method
extension PayPalPaoutViewModel: PayPalPaoutManagerDelegate {
    func paypalPayOut(_manager: PayPalPaoutManager, didSentWithdrawRequestSucessfully message: String) {
        self.delegate?.paypalPayOut(_viewModel: self, didSentWithdrawRequestSucessfully: message)
    }
    
    func paypalPayOut(_manager: PayPalPaoutManager, didGetError error: YKApiError) {
        self.delegate?.paypalPayOut(_viewModel: self, didGetError: error)
    }    
}
