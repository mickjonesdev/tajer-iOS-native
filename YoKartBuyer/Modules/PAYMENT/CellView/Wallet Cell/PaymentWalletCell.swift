import UIKit

class PaymentWalletCell: UITableViewCell {

     // MARK: - IBOUTLET'S
    @IBOutlet weak var cardView : UIView!
    @IBOutlet weak var btnSelectedOption : UIButton!
    @IBOutlet weak var lblTitle : UILabel!
    @IBOutlet weak var lblAvailableBalance : UILabel!
    @IBOutlet weak var lblBalance : UILabel!
    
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
        
        lblTitle.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 16.0)
        lblAvailableBalance.font = UIFont.appFont(DefaultFont.NunitoSansMedium, size: 12.0)
        lblBalance.font = UIFont.appFont(DefaultFont.NunitoSansMedium, size: 12.0)
    }
    
    func setupView(wallet: WalletMoneyViewModel?, currency: String) {
        lblBalance.text = "\(wallet?.userDisplayWalletbalnce ?? "")"
        let image = (wallet?.isUseWalletBalnce ?? false) ? UIImage(named: "checkbox") : UIImage(named: "uncheck_box")
        let color = (wallet?.isUseWalletBalnce ?? false) ? UIColor.radioSelect : UIColor.radioUnSelect
        btnSelectedOption.setImage(image, for: .normal)
        btnSelectedOption.tintColor = color
    }
    
    func setupCellUI() {
               
        lblTitle.textColor = UIColor.userAunteticationPageColor
        lblTitle.text = "app_wallet".localized
        
        lblAvailableBalance.textColor = UIColor.userAunteticationPageColor.withAlphaComponent(0.70)
        lblAvailableBalance.text = "app_available_balance".localized
        
        lblBalance.textColor = UIColor.userAunteticationPageColor
        btnSelectedOption.tintColor = .radioUnSelect
        cardView.backgroundColor = .white
        contentView.backgroundColor = .clear
    }
    
   
}
