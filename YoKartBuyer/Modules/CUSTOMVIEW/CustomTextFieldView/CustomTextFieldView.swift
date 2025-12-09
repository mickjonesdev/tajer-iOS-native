import Foundation
import UIKit
import PureLayout
import SKCountryPicker

class CustomTextFieldView: UIView {
    
    //MARK:- CONSTANT'S
    
    //MARK:- IBOUTLET'S
    @IBOutlet weak var vwContent: UIView!
    @IBOutlet weak var btnTextFieldStatus : UIButton!
    @IBOutlet weak var viewTextFieldContainer : UIView!
    
    lazy var txtFld: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
  
    var identifier: String {
        return String(describing: self)
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        self.commonInit()
    }
    
    func commonInit() {
        Bundle.main.loadNibNamed("CustomTextFieldView", owner: self, options: nil)
        vwContent.fixInView(self)
        self.setupView()
    }
    
    func setupView() {
        vwContent.backgroundColor = .clear
        viewTextFieldContainer.backgroundColor = .clear
        viewTextFieldContainer.addSubview(txtFld)
        txtFld.autoPinEdgesToSuperviewEdges()
        txtFld.backgroundColor = UIColor.clear
        let btnTextFieldStatus = UIButton(frame: CGRect(x: 0, y: 0, width: 45, height: 45))
        btnTextFieldStatus.setImage(UIImage(named: ""), for: .normal)
        btnTextFieldStatus.imageEdgeInsets = UIEdgeInsets(top: 0, left: -10, bottom: 0, right: 10)
        btnTextFieldStatus.addTarget(self, action: #selector(buttonTogglePassword), for: .touchUpInside)
        let imageName = txtFld.isSecureTextEntry ?  "pswrd_hide" : "pswrd_view"
        btnTextFieldStatus.setImage(UIImage(named: imageName), for: .normal)
        self.btnTextFieldStatus = btnTextFieldStatus
        txtFld.rightViewMode = .always
        txtFld.rightView = self.btnTextFieldStatus
        txtFld.translatesAutoresizingMaskIntoConstraints = false
        txtFld.rightView?.widthAnchor.constraint(equalToConstant: 30).isActive = true
    }
    
    func resetTextField(text : String) {
        self.txtFld.text = text
    }
    
    @objc func buttonTogglePassword(sender: UIButton!) {
        let imageName = txtFld.isSecureTextEntry ? "pswrd_hide" : "pswrd_view"
        btnTextFieldStatus.setImage(UIImage(named: imageName), for: .normal)
        txtFld.isSecureTextEntry.toggle()
    }
}
