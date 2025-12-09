import Foundation
import UIKit

class WithdrawDetailCell: UITableViewCell {
    
    // MARK: - IBOUTLET's
    @IBOutlet weak var viewTextFieldContainer : UIView!
    
    // MARK: - PRIVATE_ACCESS_VARIABLE's
    lazy var txtFldBankDetail : YKFilledTextField = {
        let textField = Utils.getMDCFilledTextField()
        textField.returnKeyType = .done
        textField.backgroundColor = UIColor.white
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
        txtFldBankDetail.leadingAssistiveLabel.text = error?.localizedDescription
    }
    
    func setupView() {
        self.backgroundColor = UIColor.white
        contentView.backgroundColor =  UIColor.white
        
        // ADD TEXTFIELD
        viewTextFieldContainer.addSubview(txtFldBankDetail)
        txtFldBankDetail.autoPinEdgesToSuperviewEdges()
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
}
