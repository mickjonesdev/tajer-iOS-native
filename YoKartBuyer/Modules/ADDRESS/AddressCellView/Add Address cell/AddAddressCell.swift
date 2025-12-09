import UIKit
import PureLayout
import MaterialComponents

class AddAddressCell: UITableViewCell {
    
    // MARK: - IBOUTLET's
    @IBOutlet weak var btnForward : UIButton!
    @IBOutlet weak var textFieldView: MSBView!
    @IBOutlet weak var addressTextfield: UITextField!
    @IBOutlet weak var alertLbl: UILabel!
    @IBOutlet weak var textfieldTitle: UILabel!
    
        
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCellUI()
        _addTextField()
    }
    
    private func setupCellUI() {
        btnForward.isUserInteractionEnabled = false
        btnForward.tintColor = .black
        btnForward.setImage(UIImage.init(named: "down-arrow"), for: .normal)
        btnForward.contentMode = .scaleToFill
        btnForward.imageView?.image?.withRenderingMode(.alwaysTemplate)
        btnForward.addTarget(self, action: #selector(buttonForwardAction), for: .touchUpInside)
        addressTextfield.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)
        addressTextfield.textColor = .userAunteticationPageColor
        
    }
    
    private func _addTextField() {
        addressTextfield.autoPinEdgesToSuperviewEdges()
    }
    
    @objc func buttonForwardAction(sender: UIButton!) {
        print("Button tapped")
    }
}
