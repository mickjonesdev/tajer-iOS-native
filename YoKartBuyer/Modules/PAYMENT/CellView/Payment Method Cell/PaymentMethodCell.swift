import UIKit

class PaymentMethodCell: UITableViewCell {

    // MARK: - IBOUTLET'S
    @IBOutlet weak var cardView : UIView!
    @IBOutlet weak var btnSelectedOption : UIButton!
    @IBOutlet weak var lblPaymentType : UILabel!
    @IBOutlet weak var imgViewPaymentType : UIImageView!
    @IBOutlet weak var tableView: UITableView!
    
    //MARK: Variables
    var cardToken: [CardToken]?
    var reloadTable: ((Int) -> ())?
    var removeBtnAction: ((String,Int) -> ())?
    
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
        lblPaymentType.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 18.0)
        self.cardView.backgroundColor = .white
        tableView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        tableView.layer.cornerRadius = 10
    }
    
    func setupCellUI() {
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        lblPaymentType.textColor = UIColor.userAunteticationPageColor
        contentView.backgroundColor = .clear
        cardView.backgroundColor = .white
        tableView.register(UINib.init(nibName: "CardDetailCell", bundle: nil), forCellReuseIdentifier: "CardDetailCell")
    }
    
}

extension PaymentMethodCell: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cardToken?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CardDetailCell", for: indexPath) as! CardDetailCell
        let cardDetail = cardToken?[indexPath.row]
        cell.imgViewCardType.isHidden = true
        let image = (cardDetail?.isSeletedPaymentMethod ?? false ) ? UIImage(named: "radio_click") : UIImage(named: "radio_unclick")
        cell.btnSelectedOption.setImage(image, for: .normal)
        cell.lblValidity.isHidden = true

        if indexPath.row == (cardToken?.count ?? 0) - 1 {
            cell.removeCardBtn.isHidden = true
            cell.lblUsrnameTop.constant = -18
            cell.lblCardNumber.attributedText = "app_other_card".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 18)!)
            cell.lblUserName.attributedText = "".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14)!)
            cell.lblValidityDate.attributedText = "".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14)!)
        }
        else {
            cell.removeCardBtn.isHidden = false
            cell.lblUsrnameTop.constant = 20
            cell.lblCardNumber.attributedText = "XXXX XXXX XXXX \(cardDetail?.cardNumber ?? "")".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16)!)
            cell.lblUserName.attributedText = "\("app_expiry".localized) : \(cardDetail?.cardExpiry ?? "")".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14)!)
            cell.lblValidityDate.attributedText = "\(cardDetail?.cardType ?? "1")".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14)!)
        }
        cell.removeCardBtn.tag = indexPath.row
        cell.removeCardBtn.addTarget(self, action: #selector(removeBtnAct) , for: .touchUpInside)
        cell.cardView.layer.cornerRadius = 15
        cell.cardView.layer.borderWidth = 1
        cell.cardView.layer.borderColor = UIColor.systemGray5.cgColor
        cell.selectionStyle = .none
        cell.contentView.backgroundColor = .clear
        return cell

    }
    
    @objc func removeBtnAct(sender: UIButton) {
        let tokenId = cardToken?[sender.tag].token ?? ""
        removeBtnAction?(tokenId,sender.tag)
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.reloadTable?(indexPath.row)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
