//
//  PaymentMethodVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/11/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit


enum tableViewheaderData: Int {
    case priceDetails = 0
    case rewardsPoint
    case wallet
    
}

class PaymentMethodVC: BaseVC {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    //MARK:- IBOutlets
    @IBOutlet weak var rewardViewHeight: NSLayoutConstraint!
    @IBOutlet weak var walletLbl: UILabel!
    @IBOutlet weak var walletCheckBox: UIButton!
    @IBOutlet weak var payAmountBtn: MSBButton!
    @IBOutlet weak var rewardTxtviewHeight: NSLayoutConstraint!
    @IBOutlet weak var paymentDetailsTblview: UITableView!
    @IBOutlet weak var walletView: UIView!
    @IBOutlet weak var walletViewHeight: NSLayoutConstraint!
    @IBOutlet weak var paymentListTblView: UITableView!
    @IBOutlet weak var rewardsPointView: UIView!
    @IBOutlet weak var rewardPointTxt: UITextField!
    @IBOutlet weak var applyBtn: UIButton!
    @IBOutlet weak var rewardsExplantationLbl: UILabel!
    @IBOutlet weak var priceDetailsConstant: NSLayoutConstraint!
    
    //MARK:- Public Variables
    
    var selctedIndex = 1000
    var paymentId = ""
    var isWallet = 0
    var orderId = ""
    var pMethodName = ""
    var pMethodImg = ""
    var isUseRewardsPoint = 0
    var useRewardamount = ""
    var isComingFromAddWalletScreen = false
    var paymentSummeryResponse : PaymentSummeryModel?
    var headerdata : [tableViewheaderData] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setUPMainUI()
        if isComingFromAddWalletScreen == true {
            walletView.isHidden = true
            walletViewHeight.constant = 0
        }
        else {
            paymentsummeryApi()
        }
    }
    
    private func _setupHeaderData() {
        let paymentData = viewModel.paymentSummmeryData
        self.headerdata = []
        if paymentData?.priceDetail?.count != 0 ||  paymentData?.priceDetail?.count != nil {
            self.headerdata.append(.priceDetails)
        }
        if paymentData?.rewardPoints != "0" {
            self.headerdata.append(.rewardsPoint)
        }
        if paymentData?.userWalletBalance != "0" {
           self.headerdata.append(.wallet)
        }
    }
   
    private func _setUPMainUI(){
        navigationItem.title = "app_payment".localized
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        payAmountBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        payAmountBtn.backgroundColor = UIColor.buttonbagroundColor
        payAmountBtn.setTitle("app_pay_amount".localized, for: .normal)
    }
        
    func _setupRewardPointView(){
        if viewModel.paymentSummmeryData?.rewardPoints == "0"{
           rewardsPointView.isHidden = true
            rewardViewHeight.constant = 0
            rewardTxtviewHeight.constant = 0
        } else {
            rewardsExplantationLbl.text = "\(viewModel.paymentSummmeryData?.canBeUseRP ?? "") of \(viewModel.paymentSummmeryData?.rewardPoints ?? "") \("app_rewards_ptn_available_for_this_order".localized) (\(viewModel.paymentSummmeryData?.canBeUseRPAmt ?? "")) "
        }
        if viewModel.paymentSummmeryData?.userWalletBalance == "0" || viewModel.paymentSummmeryData?.userWalletBalance == nil {
            walletView.isHidden = true
            walletViewHeight.constant = 0
        } else {
            walletView.isHidden = false
        }
    }
    
   
    
    @IBAction func walleBtnActn(_ sender: Any) {
        if isWallet == 0 {
            walletCheckBox.setImage(UIImage(named: "checkbox"), for: .normal)
            walletCheckBox.tintColor = UIColor.appThemeNavigationColor
            isWallet = 1
            paymentsummeryApi()
            paymentId = ""
            paymentDetailsTblview.reloadData()
        } else {
            walletCheckBox.setImage(UIImage(named: "uncheck_box"), for: .normal)
            walletCheckBox.tintColor = UIColor.lightGray
            isWallet = 0
            selctedIndex = 1000
            paymentId = ""
            paymentDetailsTblview.reloadData()
        }
        
    }
    
    func goOtherController(){
        let storyboard = AppStoryboard.PaymentDetails.instance
        let paymentReviewVC = storyboard.instantiateViewController(withIdentifier: "ViewPaymentDetailsVC") as! ViewPaymentDetailsVC
        paymentReviewVC.orderType = viewModel.paymentSummmeryData?.orderType ?? ""
        paymentReviewVC.orderId = viewModel.paymentSummmeryData?.orderId ?? ""
        paymentReviewVC.isWalletType = isWallet
        paymentReviewVC.useWalletAmt = (viewModel.paymentSummmeryData?.userWalletBalance ?? "0.0").toDouble ?? 0.0
        paymentReviewVC.netAmount =  (viewModel.paymentSummmeryData?.orderNetAmount)?.toDouble ?? 0.0
        paymentReviewVC.paymentMethodId = paymentId
        paymentReviewVC.paymentMethodImg = pMethodImg
        paymentReviewVC.paymentMethodName = pMethodName
        self.navigationController?.pushViewController(paymentReviewVC, animated: true)
    }
    
    @IBAction func payAmountbtnActn(_ sender: Any) {
        let walletBalnce = (viewModel.paymentSummmeryData?.userWalletBalance?.toDouble)!
        let netAmount = (viewModel.paymentSummmeryData?.orderNetAmount?.toDouble)!
        if  isWallet == 1 {
            if  walletBalnce < netAmount {
                if paymentId == "" {
                    self.showAlert(message: "app_error_select_payment_method".localized)
                    return
                } else {
                    goOtherController()
                }
            } else {
                goOtherController()
            }
        } else {
            if paymentId == "" {
                self.showAlert(message: "app_error_select_payment_method".localized)
                return
            } else {
                goOtherController()
            }
         }
     }
    
}


//MARK:- Protocol Delegate

extension PaymentMethodVC : rewardsPointDelegate {
    func useRewardsPont(_ RewardCellVC: PaymnetVCRewardPointCell, isUseReward: Int, useRewardAmount: String) {
        if isUseReward == 0 {
            useRewardsPoint(rewardPoint: useRewardAmount)
        } else {
            removeRewardsPoint(odrId: self.orderId)
        }
    }
}

extension PaymentMethodVC : useWalletMoneyDelegate {
    func useWalletmount(_ RewardCellVC: PaymentVCWalletCell, useWallet: Int, paymentMethodId: String, selectedIndx: Int) {
        isWallet = useWallet
        paymentId = paymentMethodId
        if isWallet == 0 {
           selctedIndex = selectedIndx
        }
        paymentsummeryApi()
     }
   
}

//MARK:- Tableview Methods
extension PaymentMethodVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return (headerdata.count) + (viewModel.paymentSummmeryData?.paymentMethods?.count ?? 0)
  
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if  indexPath.row  <= (headerdata.count - 1) {
            let cellType = headerdata[indexPath.row]
            switch cellType {
           
            case .priceDetails:
                let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentVCPriceDetailsCell", for: indexPath) as! PaymentVCPriceDetailsCell
                cell.selectionStyle = .none
                cell.setUpPriceDetailsView(paymentData: viewModel.paymentSummmeryData)
                return cell
           
            case .rewardsPoint:
                let cell = tableView.dequeueReusableCell(withIdentifier: "PaymnetVCRewardPointCell", for: indexPath) as! PaymnetVCRewardPointCell
                cell.selectionStyle = .none
                cell.rewardsDelegate = self
                cell.rewardAmt = useRewardamount
                cell.isUseRewardPoint = isUseRewardsPoint
                cell.setUpRewardsPointView(paymentData: viewModel.paymentSummmeryData)
                return cell
            
            case .wallet:
                let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentVCWalletCell", for: indexPath) as! PaymentVCWalletCell
                cell.selectionStyle = .none
                cell.walletDelegate = self
                cell.setUpWalletView(paymentData: viewModel.paymentSummmeryData)
                return cell
            }
            
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "paymentGatwayCell", for: indexPath) as! paymentGatwayCell
            let paymentGatewayData = viewModel.paymentSummmeryData?.paymentMethods?[indexPath.row - (headerdata.count)]
            cell.payMethodNameTxt.text = paymentGatewayData?.plugin_name
            if let url = URL(string: paymentGatewayData?.image ?? "") {
                cell.paymentMethodImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
            if selctedIndex == indexPath.row - (headerdata.count)  {
                cell.radioBtnActn.setImage(UIImage(named: "radio_click"), for: .normal)
                cell.radioBtnActn.tintColor = UIColor.appThemeNavigationColor
            }
            else{
                cell.radioBtnActn.setImage(UIImage(named: "radio_unclick"), for: .normal)
                cell.radioBtnActn.tintColor = UIColor.lightGray
            }
            cell.selectionStyle = .none
            return cell
        }
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row <= (headerdata.count - 1) {
            let cellType = headerdata[indexPath.row]
            switch cellType {
            case .priceDetails:
                let height = ((viewModel.paymentSummmeryData?.priceDetail?.count ?? 0) * 30) + 55
                return CGFloat(height)
            case .rewardsPoint:
                return 120
            case .wallet:
                return 50
            }
        } else {
            return 60
        }
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row <= (headerdata.count - 1) {
        } else {
            paymentId = viewModel.paymentSummmeryData?.paymentMethods?[indexPath.row - (headerdata.count)].plugin_id ?? "0"
            pMethodImg = viewModel.paymentSummmeryData?.paymentMethods?[indexPath.row - (headerdata.count)].image ?? ""
            pMethodName = viewModel.paymentSummmeryData?.paymentMethods?[indexPath.row - (headerdata.count)].plugin_name ?? ""
            selctedIndex = indexPath.row - (headerdata.count)
            paymentDetailsTblview.reloadData()
        }
    }
    
}




//MARK:- API Method
extension PaymentMethodVC {
    func paymentsummeryApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.paymentSummery(payFromWallet: isWallet,orderId : orderId){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self._setupHeaderData()
                    self.orderId = self.viewModel.paymentSummmeryData?.orderId ?? ""
                    self.paymentDetailsTblview.reloadData()
                    //self.paymentListTblView.reloadData()
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            } }
    }
    
    func useRewardsPoint(rewardPoint : String){
        Utils.showLoading(forTargetVC: self)
        viewModel.useRewardsPoint(redeem_rewards : rewardPoint,orderId : orderId){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.isUseRewardsPoint = 1
                    self.paymentsummeryApi()
                   
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            } }
    }
    
    func removeRewardsPoint(odrId: String){
        Utils.showLoading(forTargetVC: self)
        viewModel.removeRewardsPoint(orderId: odrId) { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.isUseRewardsPoint = 0
                    self.paymentsummeryApi()
                   
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            } }
    }
    
}



