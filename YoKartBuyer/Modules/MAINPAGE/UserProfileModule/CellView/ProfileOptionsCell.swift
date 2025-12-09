import UIKit

class ProfileOptionsCell: UITableViewCell {

    // MARK:- IBOUTLET's
    @IBOutlet weak var imgViewWidthAnchor : NSLayoutConstraint!
    @IBOutlet weak var imgView : UIImageView!
    @IBOutlet weak var lblTitle : UILabel! 
    @IBOutlet weak var imgForwordIcon : UIImageView!

    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var spaceViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var upperSpaceView: UIView!
    @IBOutlet weak var spaceView: UIView!
    @IBOutlet weak var mainView: MSBView!
    @IBOutlet weak var mainViewTop: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        imgView.tintColor = .black
        imgForwordIcon.tintColor = .gray
        let image = imgForwordIcon?.image?.imageFlippedForRightToLeftLayoutDirection()
        imgForwordIcon?.image = image
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func setDataFor(optionType : ProfileOptions, title : String) {
        
        lblTitle.attributedText = title.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansMedium, size: 13.0)!, range: nil)
        let image = optionType.imageName
        
        imgView.image = UIImage(named: image)
        imgView.tintColor = .black
        lblTitle.textColor = .userAunteticationPageColor
        if optionType == .logout {
//            imgViewWidthAnchor.constant = 30.0
            lblTitle.textColor = .redThemeColor
        } else {
            lblTitle.textColor = .userAunteticationPageColor
//            imgViewWidthAnchor.constant = 0.0
        }
    }
    
    
    
    func setDataReach(optionType : ReachOptions, title : String) {
        
        lblTitle.attributedText = title.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansMedium, size: 13.0)!, range: nil)
        let image = optionType.imageName
        imgView.image = UIImage(named: image)

    }
    func setDataSetting(optionType : settingOption, title : String) {
        
        lblTitle.attributedText = title.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansMedium, size: 13.0)!, range: nil)
        let image = optionType.imageName
        imgView.image = UIImage(named: image)
    }
    func setDataMember(optionType : MemberExclive, title : String) {
        
        lblTitle.attributedText = title.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansMedium, size: 13.0)!, range: nil)
        let image = optionType.imageName
        imgView.image = UIImage(named: image)
    }
}
