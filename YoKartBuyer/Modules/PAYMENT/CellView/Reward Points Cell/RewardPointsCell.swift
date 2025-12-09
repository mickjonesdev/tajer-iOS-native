import UIKit

class RewardPointsCell: UITableViewCell {

     // MARK: - IBOUTLET'S
    @IBOutlet private weak var cardView : UIView!
    //@IBOutlet private weak var sepratorView : UIView!
    @IBOutlet weak var viewApplied: UIView!
    @IBOutlet weak var viewText: UIView!
    @IBOutlet private weak var lblRewardPointsTitle : UILabel!
    @IBOutlet private weak var lblPoints : UILabel!
    @IBOutlet private weak var lblRewardPointsDescription : UILabel!
    @IBOutlet private weak var txtFldEnterPointsToRedeem : UITextField!
    @IBOutlet private weak var imgviewPointsToRedeem : UIImageView!
    @IBOutlet weak var lblAppliedValue: UILabel!
    @IBOutlet private weak var removePointBtn: UIButton!
    //@IBOutlet private weak var btnWidthanchor: NSLayoutConstraint!
    @IBOutlet weak var gestureTest: UIView!
    
    @IBOutlet weak var btnRemove: UIButton!
    //MARK:- Variables
    
    var rewardCellVM: RewardsPointsViewModel?
    
    var isAddRewardPoint:((String) -> ())? = nil
    var isRemoveRewardPoint:((Bool) -> ())? = nil
    var pointValue = ""
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.setFont()
        self.setupCellUI()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
     // MARK: - IBOUTLET'S
    func setFont() {
        lblRewardPointsTitle.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
        lblAppliedValue.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
        lblRewardPointsDescription.font = UIFont.appFont(DefaultFont.NunitoSansMedium, size: 13.0)
        lblPoints.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
        txtFldEnterPointsToRedeem.font = UIFont.appFont(DefaultFont.NunitoSansMedium, size: 12.0)
    }
    
    func setupCellUI() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        gestureTest.addGestureRecognizer(tap)
        //txtFldEnterPointsToRedeem.addTarget(self, action: #selector(applyRedemPoint), for: .touchDown)
        lblRewardPointsTitle.text = "app_reward_point".localized
        lblRewardPointsTitle.textColor = appThreamColor
        txtFldEnterPointsToRedeem.placeholder =  "app_enter_points_to_redeem".localized
        txtFldEnterPointsToRedeem.textColor = UIColor.userAunteticationPageColor.withAlphaComponent(0.75)
        txtFldEnterPointsToRedeem.tintColor = UIColor.clear
        lblRewardPointsDescription.textColor = UIColor.textBlackColor//userAunteticationPageColor.withAlphaComponent(0.75)
        lblPoints.textColor = appThreamColor
        imgviewPointsToRedeem.tintColor = .greemTranstationColor
        self.viewText.layer.cornerRadius = 5
        self.viewText.layer.borderWidth = 1
        self.viewText.layer.borderColor = UIColor.black.cgColor
        cardView.backgroundColor = .white
        //sepratorView.backgroundColor = appGrayColor
        contentView.backgroundColor = .clear
    }
    
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        Utils.topViewController()?.showRewardPointView(delegate: self, rewardPointModel: rewardCellVM)
    }
    
  
    func setupViewRewardsPoint(rewardsPoints: RewardsPointsViewModel?) {
        rewardCellVM = rewardsPoints
        removePointBtn.setAttributedTitle("app_apply".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.appThemeNavigationColor), for: .normal)
        btnRemove.setAttributedTitle("app_remove".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.appThemeNavigationColor), for: .normal)
        txtFldEnterPointsToRedeem.placeholder =  "app_enter_points_to_redeem".localized
        txtFldEnterPointsToRedeem.addTarget(self, action: #selector(self.didEditAndChangeText(textFeild:)), for: .editingChanged)
        if rewardCellVM?.usingRewardPoinnt != nil && rewardsPoints?.usingRewardPoinnt != "0" && rewardCellVM?.usingRewardPoinnt != "" {
            viewText.isHidden = true
            viewApplied.isHidden = false
            lblAppliedValue.text = rewardCellVM?.usingRewardPoinnt
            //btnWidthanchor.constant = 65
        } else {
            txtFldEnterPointsToRedeem.text = nil
            viewText.isHidden = false
            viewApplied.isHidden = true
            
            //btnWidthanchor.constant = 0
        }
        
        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
            lblPoints.textAlignment = .left
        }else {
            lblPoints.textAlignment = .right
        }
        lblPoints.text = rewardCellVM?.totalRewardPoint
        lblRewardPointsDescription.text = "\("app_you_have_total".localized) \(rewardCellVM?.totalRewardPoint ?? "0") \("app_points_but_you_can_redeem".localized) \(rewardCellVM?.useRewardPointInOnetime ?? "0") \("app_at_one_time".localized)"
       
    }
    @objc func didEditAndChangeText(textFeild:UITextField){
        self.pointValue = textFeild.text ?? ""
    }
    
    @IBAction func removeRewardPointBtnPress(_ sender: Any) {
        //isRemoveRewardPoint?(true)
        if pointValue.trimmingCharacters(in: .whitespacesAndNewlines) != ""{
            rewardCellVM?.usingRewardPoinnt = pointValue
            isAddRewardPoint?(pointValue)
        }
    }
    @IBAction func actionRemoveRewards(_ sender: Any) {
        isRemoveRewardPoint?(true)
    }
    
}



  //MARK: - REWARD_POINT_VIEW_CONTROLLER_DELEGATE
extension RewardPointsCell : RewardPointsViewControllerDelegate {
    func updateView(point: String) {
        rewardCellVM?.usingRewardPoinnt = point
       // txtFldEnterPointsToRedeem.text = point
        isAddRewardPoint?(point)
    }
}


