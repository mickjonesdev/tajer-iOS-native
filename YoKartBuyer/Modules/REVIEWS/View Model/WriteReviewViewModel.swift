import Foundation

enum WriteReviewSectionType: Int, CaseIterable {
    case addImages
    case writeReview
}

enum WriteFields : Int, CaseIterable{
    case title
    case descripion
    case termsAndConditions
    
    var title: String {
        switch self {
        case .title:
            return "app_title".localized
        case .descripion:
            return "app_description".localized
        default:
            return ""
        }
    }
}

class WriteTVCellViewModel {
    
    var textValue: String? {
        get {
            return valueGetBlock?(fieldType)
        } set {
            valueSetBlock?(fieldType, newValue)
        }
    }
    
    typealias TextFieldGetValueBlock = ((_ fieldType: WriteFields)-> String?)
    typealias TextFieldSetValueBlock = ((_ fieldType: WriteFields,_ value: String?)-> ())
    typealias TextFieldErrorBlock = ((_ error: Error?)-> ())
    
    var valueGetBlock: TextFieldGetValueBlock? = nil
    var valueSetBlock: TextFieldSetValueBlock? = nil
    var errorSetBlock: TextFieldErrorBlock? = nil
    
   // var isSecureText: Bool
    
    var fieldType : WriteFields
    var error : Error? {
        didSet {
            errorSetBlock?(error)
        }
    }
    
    init(_ type : WriteFields, valueGetBlock: @escaping TextFieldGetValueBlock, valueSetBlock: @escaping TextFieldSetValueBlock) {
        self.fieldType = type
        self.valueGetBlock = valueGetBlock
        self.valueSetBlock = valueSetBlock
        //self.isSecureText = type.isSecureTextEntry
    }
}



protocol WriteReviewViewModelDelegate: class {
    func writeReview(_ viewModel: WriteReviewViewModel, didSentRequestSuccessfully message: String)
    func writeReview(_ viewModel: WriteReviewViewModel, didGetErrorWithMessage error: YKApiError)
}

class WriteReviewViewModel {
    
    //MARK:- VARIABLE'S
    var writeFieldType : [WriteTVCellViewModel] = []
    weak var delegate: WriteReviewViewModelDelegate?
    private weak var delegateVC : WriteReviewViewController?
    
    lazy var manager: WriteReviewServiceManager = {
        let manager = WriteReviewServiceManager(withDelegate: self)
        return manager
    }()
    
    init(withDelegate: WriteReviewViewModelDelegate,delegateVC: WriteReviewViewController) {
        self.delegate = withDelegate
        self.delegateVC = delegateVC
       
        
    }
    
    
    //MARK:- GENERAL_FUNCTIONS
    func addFieldsForSignupForm() {
      
        let fieldsTypes: [WriteFields] = [.title, .descripion,.termsAndConditions]
        writeFieldType = fieldsTypes.map( { WriteTVCellViewModel($0, valueGetBlock: getValue, valueSetBlock: setValue) })
           
    }
    
    //MARK:- Set ContactView ModelData
       func updateAgreeToTerms(_ value: Int) {
        manager.writeReviewReqModel.agreeToTerms = value
    }
    
    func submitReviewForm() {
        Utils.showLoading()
        manager.submitReviewForm()
    }
    
    func getValue(forFieldType fieldType: WriteFields)-> String? {
        switch fieldType {
        case .title:
            return manager.writeReviewReqModel.title
        case .descripion:
            return manager.writeReviewReqModel.descriptionn
        default:
            return ""
        }
    }
    
    func setValue(forFieldType fieldType: WriteFields, value: String?) {
        switch fieldType {
        case .title:
            manager.writeReviewReqModel.title = value
        case .descripion:
            manager.writeReviewReqModel.descriptionn = value
        default:
            break
        }
    }
    
    func tryValidateSignupForm() -> Bool{
        do {
            try manager.writeReviewReqModel.validateForm()
            
            print("SUCCESS!!!!")
            Utils.showLoading(forTargetVC: delegateVC)
           // controller.submitegisterUserForm()
            return true
            
        } catch let error {
            guard let formError = error as? WriteReviewValidationError else {
                self.delegateVC?.showAlert(message: error.localizedDescription)
                return false
            }
            switch formError {
            case .multiple(let errors):
                errors.forEach { (error) in
                    if let textfieldType = self.getTextFieldTypeForError(error) {
                        if textfieldType == .termsAndConditions {
                            self.delegateVC?.showToast(withMessage: error.localizedDescription)
                        }
                        writeFieldType.first(where: { $0.fieldType.rawValue == textfieldType.rawValue })?.error = error
                    }
                }
                
            default:
                self.delegateVC?.showAlert(message: formError.localizedDescription)
            }
            return false
        }
    }
    
    func getTextFieldTypeForError(_ error: WriteReviewValidationError)-> WriteFields? {
        
        switch error {
        case .titleRequired:
            return .title
        case .desRequired:
            return .descripion
        case .termsAndConditionsRequired:
            return .termsAndConditions
        case .multiple(_):
            return nil
        }
    }
}

enum WriteReviewValidationError: Error, LocalizedError {
    case titleRequired
    case desRequired
    case termsAndConditionsRequired
    case multiple([WriteReviewValidationError])
    
    var errorDescription: String? {
        switch self {
        
        case .titleRequired:
            return "app_please_enter_your_title".localized
        case .desRequired:
            return "app_please_enter_your_description".localized
        case .termsAndConditionsRequired:
            return "app_error_agree_terms_conditions".localized
        case .multiple(_):
            return nil
        }
    }
}


extension WriteReviewViewModel: WriteReviewServiceManagerDelegate {
    
    func submitReview(_manager: WriteReviewServiceManager, didSentRequestSuccessfully message: String) {
        self.delegate?.writeReview(self, didSentRequestSuccessfully: message)
    }
    
    func submitReview(_manager: WriteReviewServiceManager, didGetErrorWithMessage error: YKApiError) {
        self.delegate?.writeReview(self, didGetErrorWithMessage: error)
    }
}
