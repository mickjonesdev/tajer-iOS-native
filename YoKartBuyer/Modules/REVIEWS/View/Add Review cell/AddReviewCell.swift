import UIKit
import Foundation
import PureLayout

class AddReviewCell: UITableViewCell {

    //MARK:- IBOUTLET'S
    @IBOutlet weak var viewTextFieldContainer : UIView!
    
    lazy var txtFld: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    var viewModel: WriteTVCellViewModel?
    
    func setupView() {
        viewTextFieldContainer.addSubview(txtFld)
        txtFld.autoPinEdgesToSuperviewEdges()
        txtFld.leadingAssistiveLabel.textColor = .red
        txtFld.backgroundColor = UIColor.clear
    }
    
    func resetTextField(text : String) {
        self.txtFld.text = text
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.setupView()
    }
  
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    
    func setCellData(withCellViewModel cellVM: WriteTVCellViewModel) {
        self.viewModel = cellVM
        cellVM.errorSetBlock = setTextFieldError
        setTextFieldError(cellVM.error)
        txtFld.addTarget(self, action: #selector(self.textFieldDidChange(_:)), for: .editingChanged)
    }
    
    func setTextFieldError( _ error: Error?) {
        txtFld.leadingAssistiveLabel.text = error?.localizedDescription
    }
    
}

// MARK: - UITEXT_FIELD_DELEGATE
extension AddReviewCell : UITextFieldDelegate {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        
        viewModel?.error = nil
        viewModel?.textValue = textField.text
        
    }
}

