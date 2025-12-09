import UIKit
import TagListView

protocol DefaultAddressCellDelegate {
    
    func refreshTable()
}

class DefaultAddressCell: UITableViewCell {

    // MARK: - IBOUTLET'S
    @IBOutlet weak var btnCheckmark : UIButton!
    @IBOutlet weak var lblDefaultAddress : UILabel!
    @IBOutlet weak var lblAddressType : UILabel!
    @IBOutlet weak var txtFldAddAddressType : UITextField!
    @IBOutlet weak var txtFldHeightConstraint : NSLayoutConstraint!
    @IBOutlet weak var imgCheckUncheck: UIImageView!
    @IBOutlet var tagContainerView: TagListView!
    
    var delegate : DefaultAddressCellDelegate?
    var isAddresstyepStr:((String?) -> ())? = nil
    var addressType = ["app_home".localized, "app_work".localized, "app_other".localized]
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCellUI()
    }

    // MARK: - GENERAL_METHOD'S
    func setupCellUI() {
       // contentView.backgroundColor = defaultBackgroundColor
        lblDefaultAddress.text = "app_mark_as_default_address".localized
        lblDefaultAddress.textColor = .userAunteticationPageColor
        lblDefaultAddress.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
        //btnCheckmark.tintColor = .greemTranstationColor
        imgCheckUncheck.tintColor = .radioUnSelect
        lblAddressType.text = "app_address_label".localized
        lblAddressType.textColor = .userAunteticationPageColor
        lblAddressType.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
        
        // ADD ADDRESS TYPE TEXTFIELD
        txtFldAddAddressType.delegate = self
        txtFldAddAddressType.setLeftPaddingPoints(8.0)
        txtFldAddAddressType.setRightPaddingPoints(8.0)
        txtFldAddAddressType.addLine(position: .LINE_POSITION_BOTTOM, color: UIColor.lightGray, width: 0.5)
        
        txtFldAddAddressType.layer.borderColor = UIColor.lightGray.cgColor
        txtFldAddAddressType.isHidden = true
        txtFldHeightConstraint.constant = 0
        
        // SET TAG VIEW
        let defaultPadding : CGFloat = 10.0
        let leadingTrilingPadding : CGFloat = 20.0
        tagContainerView.delegate = self
        tagContainerView.selectedTextColor =  .white
        tagContainerView.textColor =  .textBlackColor
        tagContainerView.textFont = UIFont(name: DefaultFont.NunitoSansSemiBold.rawValue, size: 11.0)!
        tagContainerView.backgroundColor = .white
        tagContainerView.tagBackgroundColor = .white
        tagContainerView.tagSelectedBackgroundColor = .textBlackColor
        tagContainerView.borderColor = .radioSelect
        tagContainerView.borderWidth = 1.0
        tagContainerView.cornerRadius = 5.0
        tagContainerView.marginX = defaultPadding
        tagContainerView.marginY = defaultPadding
        tagContainerView.paddingX = leadingTrilingPadding
        tagContainerView.paddingY = defaultPadding
        tagContainerView.enableRemoveButton = false
        tagContainerView.shadowOffset = CGSize(width: 0, height: 0)
        tagContainerView.addTags(addressType) // (["app_home".localized , "app_work".localized , "app_others".localized])
        
    }
}

// MARK: TAG_LIST_VIEW_DELEGATE
extension DefaultAddressCell : TagListViewDelegate {
    
    func tagPressed(_ title: String, tagView: TagView, sender: TagListView) {
        print(title)
        sender.tagViews.forEach {$0.isSelected = false}
        tagView.isSelected = !tagView.isSelected
        setTag(tagView, sender: sender, title: title, isSelected: tagView.isSelected)
    }
    
    func tagRemoveButtonPressed(_ title: String, tagView: TagView, sender: TagListView) {
       // sender.removeTagView(tagView)
    }
    
    func setTag(_ tagView: TagView, sender: TagListView, title: String, isSelected : Bool) {
        if tagView.isSelected {
            sender.selectedTextColor = .white
            sender.tagSelectedBackgroundColor = .radioSelect
            
            if title == "app_home".localized || title == "app_work".localized {
                txtFldHeightConstraint.constant = 0
                txtFldAddAddressType.isHidden = true
                isAddresstyepStr?(title)
                
            } else {
                txtFldHeightConstraint.constant = 30
                txtFldAddAddressType.isHidden = false
                isAddresstyepStr?(title)
            }
            
            self.delegate?.refreshTable() // CODE TO REFRESH CELL HEIGHT
            
        } else {
            sender.selectedTextColor = appThreamColor
            sender.tagSelectedBackgroundColor = defaultBackgroundColor
        }
    }
    
}

extension DefaultAddressCell : UITextFieldDelegate {
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        isAddresstyepStr?(self.txtFldAddAddressType.text)
    }
}
