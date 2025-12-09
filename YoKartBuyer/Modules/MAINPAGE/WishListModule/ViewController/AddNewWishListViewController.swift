import UIKit


protocol AddNewWishListViewControllerDelegate: AnyObject {
    func addWishList(_class: AddNewWishListViewController, wishListName: String)
}

class AddNewWishListViewController: UIViewController {
    
    @IBOutlet private weak var baseView: UIView!
    @IBOutlet private weak var headerLbl: UILabel!
    @IBOutlet private weak var textItemView: UIView!
    @IBOutlet private weak var createBtn: MSBButton!
    
    //MARK:- Variables
    
     lazy var listNameTF: YKFilledTextField = {
         return Utils.getMDCFilledTextField()
     }()
    
    var errorTxt = "app_please_enter_list_name".localized
    var delegate: AddNewWishListViewControllerDelegate?
   
    
    override func viewDidLoad() {
        super.viewDidLoad()
         _setupView()

        // Do any additional setup after loading the view.
    }
    
    private func _setupView() {
        textItemView.backgroundColor = UIColor.appBaggroundColor
        listNameTF.placeholder = "app_list_name".localized
        headerLbl.attributedText = "app_create_wishlist".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 15.0)!)
        createBtn.backgroundColor = .buttonbagroundColor
        createBtn.setTitle("app_create".localized, for: .normal)
        createBtn.setTitleColor(.buttonTextColor, for: .normal)
        createBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        listNameTF.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 16)
        listNameTF.delegate = self
        textItemView.addSubview(listNameTF)
        listNameTF.autoPinEdgesToSuperviewEdges()
    }
    
    
    @IBAction func crossBtnTap(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
        
    }
    
    @IBAction func createBtnPress(_ sender: Any) {
        if  listNameTF.text?.trim == "" {
            listNameTF.leadingAssistiveLabel.text = errorTxt
            return
        }
        self.dismiss(animated: true) {
            self.delegate?.addWishList(_class: self, wishListName: self.listNameTF.text?.trim ?? "")
        }
    }
}


//MARK:- TextField Delegate Method
extension AddNewWishListViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let maxLength = 40
        let currentString: NSString = (textField.text ?? "") as NSString
        let newString: NSString =
        currentString.replacingCharacters(in: range, with: string) as NSString
        if let _ = textField.text as NSString? {
            listNameTF.leadingAssistiveLabel.text = nil
        }
        return newString.length <= maxLength
    }
}
