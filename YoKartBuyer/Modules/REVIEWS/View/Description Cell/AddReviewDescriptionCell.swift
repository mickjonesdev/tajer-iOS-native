import UIKit

class AddReviewDescriptionCell: UITableViewCell {

    @IBOutlet weak var txtViewAlertLbl: UILabel!
    @IBOutlet weak var txtViewMessage : UITextView!
    
    
    var viewModel: WriteTVCellViewModel?
    override func awakeFromNib() {
        super.awakeFromNib()
      // 
        setupUI()
    }

    private func setupUI() {
        // SET UP TEXT VIEW
        txtViewMessage.textColor = UIColor.darkGray
        txtViewMessage.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        txtViewMessage.textContainerInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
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
       // txtViewMessage . addTarget(self, action: #selector(self.textFieldDidChange(_:)), for: .editingChanged)
    
    }
    
    func setTextFieldError( _ error: Error?) {
        
        if error != nil {
            txtViewAlertLbl.isHidden = false
            txtViewAlertLbl.text = error?.localizedDescription
        } else {
            txtViewAlertLbl.isHidden = true
        }
    }
}

//// MARK: - UITEXT_FIELD_DELEGATE
//extension AddReviewDescriptionCell : UITextViewDelegate {
//    
//    
//    func textViewShouldEndEditing(_ textView: UITextView) -> Bool {
//        textView.resignFirstResponder()
//        return true
//    }
//    
//    func textViewDidChange(_ textView: UITextView){
//        viewModel?.error = nil
//        viewModel?.textValue = textView.text
//    }
//  
//}

