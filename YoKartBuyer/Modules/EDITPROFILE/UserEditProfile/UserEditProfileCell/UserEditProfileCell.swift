import UIKit

class UserEditProfileCell: UITableViewCell {
    
    // MARK: - IBOUTLET's
    @IBOutlet weak var viewTextFieldContainer : UIView!
    @IBOutlet weak var btnForward : UIButton!
    
    // MARK: - PRIVATE_ACCESS_VARIABLE's
    lazy var txtFldUserDetail : YKFilledTextField = {
        let textField = Utils.getMDCFilledTextField()
        textField.returnKeyType = .done
        textField.backgroundColor = UIColor.white
        
        let btnForward = UIButton(frame: CGRect(x: 0, y: 0, width: ((self.frame.height) * 0.10), height: ((self.frame.height) * 0.10)))
        btnForward.setImage(UIImage.init(named: "bottom_drop_down"), for: .normal)
        btnForward.imageEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        btnForward.addTarget(self, action: #selector(buttonForwardAction), for: .touchUpInside)
        self.btnForward = btnForward
        btnForward.isUserInteractionEnabled = false
        textField.rightViewMode = .always
        textField.rightView = self.btnForward
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.rightView?.widthAnchor.constraint(equalToConstant: 30).isActive = true
        return textField
    }()
    
    // MARK: - CELL_DEFAULT_METHOD'S
    override func awakeFromNib() {
        super.awakeFromNib()
        setupView()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    // MARK: - GENERAL_METHOD'S
    func setTextFieldError( _ error: Error?) {
        txtFldUserDetail.leadingAssistiveLabel.text = error?.localizedDescription
    }
    
    func setupView() {
        self.backgroundColor = UIColor.white
        contentView.backgroundColor =  UIColor.white
        
        // ADD TEXTFIELD
        viewTextFieldContainer.addSubview(txtFldUserDetail)
        txtFldUserDetail.autoPinEdgesToSuperviewEdges()
    }
    
    @objc func buttonForwardAction(sender: UIButton!) {
        print("Button tapped")
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
}
