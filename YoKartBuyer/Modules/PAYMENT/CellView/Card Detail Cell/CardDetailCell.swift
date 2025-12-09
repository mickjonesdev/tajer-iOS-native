import UIKit

class CardDetailCell: UITableViewCell {
    
    // MARK: - IBOUTLET'S
    @IBOutlet weak var cardView : UIView!
    @IBOutlet weak var btnSelectedOption : UIButton!
    @IBOutlet weak var lblCardNumber : UILabel!
    @IBOutlet weak var lblUserName : UILabel!
    @IBOutlet weak var lblValidity : UILabel!
    @IBOutlet weak var lblValidityDate : UILabel!
    @IBOutlet weak var imgViewCardType : UIImageView!
    @IBOutlet weak var lblUsrnameTop: NSLayoutConstraint!
    @IBOutlet weak var removeCardBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.setFont()
        self.setupCellUI()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    // MARK: - GENERAL_METHOD'S
    func setFont() {
        lblCardNumber.font = UIFont.appFont(DefaultFont.NunitoSansBold, size: 16.0)
        lblUserName.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)
        lblValidity.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
        lblValidityDate.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)
    }
    
    func setupCellUI() {
        btnSelectedOption.tintColor = .appThemeNavigationColor
        lblCardNumber.textColor = .userAunteticationPageColor
        lblUserName.textColor = .userAunteticationPageColor
        lblValidity.textColor = UIColor.userAunteticationPageColor.withAlphaComponent(0.70)
        lblValidityDate.textColor = UIColor.userAunteticationPageColor.withAlphaComponent(0.59)
        
        cardView.backgroundColor = .white
        contentView.backgroundColor = defaultBackgroundColor
    }
    
    func setupCardView(cellVm: SavedCardListViewModel?) {
        
        let image = (cellVm?.isCardSeleted ?? false ) ? UIImage(named: "radio_click") : UIImage(named: "radio_unclick")
        btnSelectedOption.setImage(image, for: .normal)
        lblCardNumber.text = "XXXX" + " " + (cellVm?.cardLastDigit ?? "")
        if let customerName = cellVm?.customerName {
            lblUserName.text = customerName.uppercased()
        }
        imgViewCardType.image = cellVm?.cardImage?.cardImage
        lblValidity.text = "VALIDITY"
        let expMon = (cellVm?.expireMonth!.count ?? 0) >= 1 ? "0\(cellVm?.expireMonth ?? "")" : cellVm?.expireMonth
        lblValidityDate.text = (expMon ?? "") + "/" + (cellVm?.expireYear ?? "")
     }
}
