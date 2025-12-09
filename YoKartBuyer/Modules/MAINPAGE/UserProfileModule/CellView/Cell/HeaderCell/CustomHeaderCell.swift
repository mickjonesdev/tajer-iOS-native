import UIKit

class CustomHeaderCell: UITableViewCell {
    
    
    @IBOutlet weak var topHeaderImage: UIImageView!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var topContainerView : UIView! {
        didSet {
            guard let view = topContainerView else { return }
            view.backgroundColor = .headerBlackColor
//            view.clipsToBounds = true
//            view.layer.cornerRadius = 32.0
//            view.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
//            view.translatesAutoresizingMaskIntoConstraints = false
        }
    }
    
    @IBOutlet weak var mainContainerView : UIView! {
        didSet {
            guard let view = mainContainerView else { return }
//            view.backgroundColor = UIColor.cyan//defaultBackgroundColor
        }
    }
    
//    @IBOutlet weak var profileContainerView : UIView! {
//        didSet {
//            guard let view = profileContainerView else { return }
//            view.backgroundColor =  .orange//defaultBackgroundColor
//
//        }
//    }
    
//    @IBOutlet weak var btnSetLanguage : UIButton! {
//        didSet {
//            guard let button = btnSetLanguage else { return }
//            button.setTitleColor(.appThemeNavigationColor, for: .normal)
//            button.backgroundColor = .appBaggroundColor
//        }
//    }
    
    
//    @IBOutlet weak var btnCurrency : UIButton! {
//        didSet {
//            guard let button = btnCurrency else { return }
//            button.setTitleColor(appThreamColor, for: .normal)
//            button.backgroundColor = .appBaggroundColor
//        }
//    }
    
    
    @IBOutlet weak var signInView: MSBView!
    
    @IBOutlet weak var signInbtn: UIButton! {
        didSet {
            guard let button = signInbtn else { return }
            button.layer.cornerRadius = 10.0
            button.clipsToBounds = true
//            button.setAttributedTitle("app_sign_in_join".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12.0)!), for: .normal)
            button.setAttributedTitle("app_join_us_sign_in".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12.0)!), for: .normal)
            button.backgroundColor = .headerBlackColor
        }
    }
    @IBOutlet weak var lblUsername : UILabel! {
        didSet {
            guard let label = lblUsername else { return }
            label.textColor = .black//.userAunteticationPageColor
            label.font = UIFont.appFont(.NunitoSansMedium, size: 15.0)
        }
    }
    
    
    @IBOutlet weak var editProfileBtn: UIButton! {
        didSet {
            guard let view = editProfileBtn else { return }
            view.layer.cornerRadius = 5.0
            view.setTitleColor(UIColor.white, for: .normal)
            view.titleLabel?.font =  UIFont.appFont(.NunitoSansMedium, size: 12.0)
            view.titleLabel?.textColor = UIColor.white
            view.clipsToBounds = true
        }
    }
    
    @IBOutlet weak var lblEmail : UILabel!
    @IBOutlet weak var lblPhone: UILabel!
    
    @IBOutlet weak var profileImgView : UIImageView! {
        didSet {
            guard let image =  profileImgView else { return }
//            image.image = UIImage(named: "placeholder_icon")
            image.layer.cornerRadius = image.frame.size.height / 2
            image.layer.masksToBounds = true
            image.clipsToBounds = true
            image.contentMode = .scaleToFill
        }
    }
    
    
    var isLanguageBtnPress:((Int) -> ())? = nil
    var isCurrencyBtnPress:((Int) -> ())? = nil
    var editBtnPress:((Int) -> ())? = nil
    var loginBtnPress:((Int) -> ())? = nil
    override func awakeFromNib() {
        super.awakeFromNib()
        bottomView.clipsToBounds = true
        bottomView.layer.cornerRadius = 20
        bottomView.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        self.contentView.backgroundColor = .headerBlackColor
        self.topHeaderImage.backgroundColor = .headerBlackColor
//        self.backgroundColor = defaultBackgroundColor
        let tapGesture = UITapGestureRecognizer.init(target: self, action: #selector(viewDidTapped))
        contentView.addGestureRecognizer(tapGesture)
        mainContainerView.backgroundColor = .clear
        topContainerView.backgroundColor = .clear
//        mainContainerView.addGestureRecognizer(tapGesture)
//        topContainerView.addGestureRecognizer(tapGesture)
//        profileContainerView.addGestureRecognizer(tapGesture)
    }

    @objc func viewTapped() {
        print("view tapped")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    @objc func viewDidTapped() {
        print("view tapped")
    }
    
    func setupCellData() {
        
       // let profileImg =  isLogin ? UIImage(named: "icon_profile") : UIImage(named: "icon_empty_profile")
        if UserDeafultData.loginToken != nil {
            lblEmail.attributedText = UserDeafultData.userEmail?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!)
            lblUsername.text = UserDeafultData.Username
            lblUsername.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
            lblUsername.textColor = UIColor.black

          //  lblPhone.text = UserDeafultData.userPhone
            var dialCode = ""
            if let code = UserDeafultData.dialCode?.components(separatedBy: "-"),(code.first?.emptyIsNIL) != nil {
                dialCode = code.first ?? ""
            }
            
            if let phoneNumber = UserDeafultData.userPhone?.emptyIsNIL {
                lblPhone.attributedText = (dialCode + " " + (phoneNumber)).toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!)
                lblPhone.isHidden = false
            }else {
                lblPhone.isHidden = true
            }
            
            let date = Date()
            let profileImage = "\(UserDeafultData.userImage ?? "")/\(date.toString(dateFormat: DateFormatterType.fullDateWithTimeSeconds.rawValue))"
            
//            profileImgView.image = nil
            self.profileImgView.sd_setImage(with: URL(string: profileImage), placeholderImage: UIImage(named: "placeholder_icon"), options: .refreshCached, progress: nil, completed: nil)
        
            lblEmail.isHidden = false
            

        } else {
            profileImgView.image = UIImage(named: "placeholder_icon")
            lblUsername.text = "app_please_signin_for_more_options".localized
            lblUsername.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
            lblEmail.isHidden = true
            lblPhone.isHidden = true
            lblUsername.isHidden = true
        }
    }
    
    
    @IBAction func signInJoinBtnPress(_ sender: UIButton) {
        loginBtnPress?(sender.tag)
    }
    
    @IBAction func languageListBtnPress(_ sender: UIButton) {
         isCurrencyBtnPress?(sender.tag)
    }
    
    @IBAction func currencyListBtnPress(_ sender: UIButton) {
        isLanguageBtnPress?(sender.tag)
    }
    
    
    @IBAction func editBtnTapped(_ sender: UIButton) {
        editBtnPress?(sender.tag)
    }
}
