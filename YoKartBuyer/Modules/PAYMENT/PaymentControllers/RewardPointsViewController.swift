import UIKit

protocol RewardPointsViewControllerDelegate {
    
    func updateView(point : String)
}

protocol AddRewardsPointDelegate: AnyObject {
    func addRewardsPoints(_rewardPointVC: RewardPointsViewController, didUpdateView points: String)
}


class RewardPointsViewController: UIViewController {
    
    // MARK: - IBOUTLET'S
    @IBOutlet weak var btnClosePopup : MSBButton!
    @IBOutlet weak var btnApplyContainerView : CustomButton!
    @IBOutlet weak var topContainerView : MSBView!
    @IBOutlet weak var pointsContainerView : MSBView!
    @IBOutlet weak var lblDescription : UILabel!
    @IBOutlet weak var txtFldPointsToRedeem : UITextField!
    @IBOutlet weak var imgviewPointsToRedeem : UIImageView!
    @IBOutlet weak var containerViewBottomAnchor: NSLayoutConstraint!
    
    // MARK: - VARIABLE'S
    var delegate : RewardPointsViewControllerDelegate?
    var rewardPoint: RewardsPointsViewModel?
    
    // MARK: - VIEW_LIFE_CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupUIView()
        lblDescription.attributedText = "\("app_you_have_total".localized) \(rewardPoint?.totalRewardPoint ?? "0") \("app_points_but_you_can_redeem".localized)p \(rewardPoint?.useRewardPointInOnetime ?? "0") \("app_at_one_time".localized)".toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        _addKeyBoardNotificationObserver()
    }
    
    
    private func _addKeyBoardNotificationObserver() {
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(sender:)), name: UIResponder.keyboardWillShowNotification, object: nil);
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(sender:)), name: UIResponder.keyboardWillHideNotification, object: nil);
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self, name:UIResponder.keyboardWillShowNotification,object:nil)
        NotificationCenter.default.removeObserver(self, name:UIResponder.keyboardWillHideNotification,object:nil)
    }
    
    
    // MARK: - GENERAL_METHODS
    func setupUIView() {
        btnClosePopup.backgroundColor = defaultBackgroundColor
        topContainerView.backgroundColor = defaultBackgroundColor
        pointsContainerView.backgroundColor = .white
        lblDescription.textColor = .userAunteticationPageColor
        imgviewPointsToRedeem.tintColor = .userAunteticationPageColor
        txtFldPointsToRedeem.keyboardType = .decimalPad
        btnApplyContainerView.backgroundColor = defaultBackgroundColor
        btnApplyContainerView.btnPayAmount.setTitle("app_apply".localized, for: .normal)
        btnApplyContainerView.btnPayAmount.addTarget(self, action: #selector(btnApplyTapped(_ :)), for: .touchUpInside)
    }
    
    
    //MARK:- HANDLE_KEYBOARD
    @objc func keyboardWillShow(sender: Notification) {
        if let keyboardSize = (sender.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
            
            if  self.containerViewBottomAnchor.constant == 0 {
                self.containerViewBottomAnchor.constant =  keyboardSize.height / 2
            }
            UIView.animate(withDuration: 0.25, animations: { () -> Void in
                self.view.layoutIfNeeded()
            })
        }
    }
    
    @objc func keyboardWillHide(sender: Notification) {
        if let keyboardSize = (sender.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
            if  self.containerViewBottomAnchor.constant != 0 {
                self.containerViewBottomAnchor.constant =  keyboardSize.minX
            }
            UIView.animate(withDuration: 0.25, animations: { () -> Void in self.view.layoutIfNeeded() })
        }
    }
    
    
    
    func dismissView() {
        self.delegate?.updateView(point: txtFldPointsToRedeem.text ?? "")
        self.dismiss(animated: true, completion: nil)
    }
    
    // MARK: - IBACTION'S
    @objc func btnApplyTapped(_ sender : UIButton) {
        if txtFldPointsToRedeem.text?.trim == "" {
           self.dismiss(animated: true, completion: nil)
            currentViewController?.showToast(withMessage: "app_error_enter_reward_points".localized)
            return
        }
        guard let totalRewardPonts = rewardPoint?.useRewardPointInOnetime?.toDouble else { return }
        guard let points = txtFldPointsToRedeem.text?.toDouble else { return }
        
        if points > totalRewardPonts {
            self.dismiss(animated: true, completion: nil)
            currentViewController?.showToast(withMessage: "app_error_invalid_reward_points".localized)
            return
        }
        print("Button apply tapped")
        self.dismissView()
    }
    
    @IBAction func btnCloseTapped(_ sender : UIButton) {
         self.dismiss(animated: true, completion: nil)
    }
}
