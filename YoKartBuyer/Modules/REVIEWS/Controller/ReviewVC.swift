import UIKit
import Cosmos

class ReviewVC: BaseVC {
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    @IBOutlet weak var productRatingView: CosmosView!
    @IBOutlet weak var productImg: MSBImageView!
    @IBOutlet weak var productName: UILabel!
    @IBOutlet weak var productLbl: UILabel!
    @IBOutlet weak var productRating: CosmosView!
    @IBOutlet weak var shopNameTxt: UILabel!
    @IBOutlet weak var shippingLbl: UILabel!
    @IBOutlet weak var shippingRating: CosmosView!
    @IBOutlet weak var stockLbl: UILabel!
    @IBOutlet weak var stockRating: CosmosView!
    @IBOutlet weak var pakingLbl: UILabel!
    @IBOutlet weak var packingRating: CosmosView!
    @IBOutlet weak var messageTxt: UITextView!
    @IBOutlet weak var subMit: MSBButton!
    @IBOutlet weak var customTextField: CustomTextFieldView!
    @IBOutlet weak var errorLabel: UILabel!

    // test update
    //Mark:- Rating Variables
    var productRat = ""
    var shippingRat = ""
    var stockRat = ""
    var packingRat = ""
    
    //MARK:- Product Variables
    var productId = Int()
    var productNameStr = ""
    var productImgStr = ""
    var shopnameStr = ""
    var prodRatingview: CosmosView!
    
    
    var productModel: PendingReviewCellViewModel?
    let placeHolderText = "app_description".localized
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUI()
        CosmosView.appearance().semanticContentAttribute = .forceRightToLeft
        // Do any additional setup after loading the view.
    }
    
    func setUI(){
        customTextField.btnTextFieldStatus.isHidden = true
        customTextField.txtFld.label.text = "app_title".localized
        navigationItem.title = "app_add_review".localized
        messageTxt.delegate = self
        messageTxt.text = placeHolderText
        messageTxt.layer.cornerRadius = 7
        messageTxt.layer.borderColor = UIColor.lightGray.cgColor
        messageTxt.layer.borderWidth = 0.3
        messageTxt.layer.masksToBounds = true
        subMit.setTitle("app_submit".localized, for: .normal)
        subMit.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        subMit.setTitleColor(UIColor.buttonTextColor, for: .normal)
        subMit.backgroundColor = UIColor.buttonbagroundColor
        productName.attributedText = productNameStr.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 19.0)!)
        shopNameTxt.attributedText = shopnameStr.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 16.0)!)
        if let url = URL(string : productImgStr) {
            productImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        productRatingView.didTouchCosmos = { rating in
        let first = String(format: "%.f", rating) // Need to cross check it
            self.productRat = first
        }
    }
 
    @IBAction func SubmitBtnActn(_ sender: Any) {
        if productRatingView.rating == 0.0 {
            self.showToast(withMessage: "app_please_review_the_Product".localized)
            if customTextField.txtFld.isEmpty {
                self.customTextField.txtFld.leadingAssistiveLabel.text = "app_error_field_required".localized
                if messageTxt.text == "" || messageTxt.text == placeHolderText {
                    self.errorLabel.attributedText =  "app_error_field_required".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.redThemeColor)
                    messageTxt.layer.borderColor = UIColor.redThemeColor.cgColor
                    return
                }
                return
            }
            return
        }
        if customTextField.txtFld.isEmpty {
            self.customTextField.txtFld.leadingAssistiveLabel.text = "app_error_field_required".localized
            if messageTxt.text == "" || messageTxt.text == placeHolderText {
                self.errorLabel.attributedText =  "app_error_field_required".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.redThemeColor)
                messageTxt.layer.borderColor = UIColor.redThemeColor.cgColor
                return
            }
            return
        }
        if messageTxt.text == "" || messageTxt.text == placeHolderText {
            self.errorLabel.attributedText =  "app_error_field_required".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.redThemeColor)
            messageTxt.layer.borderColor = UIColor.redThemeColor.cgColor
            return
        }
        self.customTextField.txtFld.leadingAssistiveLabel.text = nil
        self.errorLabel.text = nil
        rateOrderApi()
    }
}

//MARK:- Textview Delegate Methods
//MARK:- UITEXT_VIEW_DELEGATE
extension ReviewVC : UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        errorLabel.text = ""
        messageTxt.layer.borderColor = UIColor.lightGray.cgColor
        textView.layer.borderColor = appThreamColor.cgColor
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = appThreamColor
        }
    }
    
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        errorLabel.text = ""
        messageTxt.layer.borderColor = UIColor.lightGray.cgColor
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = appThreamColor
            textView.layer.borderColor = appThreamColor.cgColor
        }
        return true
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        errorLabel.text = ""
        messageTxt.layer.borderColor = UIColor.lightGray.cgColor
        textView.layer.borderColor = UIColor.gray.cgColor
        if textView.text.isEmpty {
            textView.text = placeHolderText
            textView.textColor = UIColor.darkGray
        }
    }
}

extension ReviewVC {
    func rateOrderApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.addRating(op_id: productId, spreview_title: customTextField.txtFld.text ?? "", spreview_description: messageTxt.text, productrating: Int(productRatingView.rating), shippingRating: 0, stockRating: 0, packageRating: 0){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    currentViewController?.showToast(withMessage: message ?? "")
                    NotificationCenter.default.post(name: Notification.Name("refersehApi"), object: nil)
                    self.navigationController?.popViewController(animated: true)
                }else{
                    self.showAlert(message: message)
                }
            }else{
                if error?.code == -1009{
                }
            }
        }
    }
}

