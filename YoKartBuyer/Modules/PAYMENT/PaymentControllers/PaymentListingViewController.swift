//
//  PaymentListingViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 9/2/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import Stripe

class PaymentListingViewController: BaseVC {
    @IBOutlet weak var payAmtBtn: MSBButton!
    @IBOutlet weak var paymentgatewayTblview: UITableView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    //MARK:- Private Variables
    private var seletedIndex = 0
    private var seletedPaymentId = "0"
    var isFromGift:Bool = false
    var wallet:WalletMoneyViewModel?
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    private lazy var customerChargeInfoManger: YKCustomerInfoManager = {
        return YKCustomerInfoManager()
    }()
    
    var paymentSummeryResponse : PaymentSummeryModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupUI()
        paymentgatewayTblview.reloadData()
    }
    
    fileprivate func _setupUI(){
        customerChargeInfoManger.objYKCustomerInfoManagerDelegate = self
        _registerTableViewCell()
        view.backgroundColor = .appBaggroundColor
        paymentgatewayTblview.backgroundColor = .appBaggroundColor
        //navigationItem.title = "app_payment_methods".localized
        payAmtBtn.setTitle("app_pay_amount".localized, for: .normal)
        payAmtBtn.backgroundColor = UIColor.buttonbagroundColor
        payAmtBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        payAmtBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        if isFromGift{
           // if (self.paymentSummeryResponse?.userWalletBalance?.toDouble ?? 0.0) > 0{
                var pluginMethods = [PulginMethods(image: "wallet2", plugin_name: "app_wallet".localized, plugin_code: "app_wallet".localized, plugin_active: "1", plugin_id: "0", plugin_description: "0")]
                if let restMethods = paymentSummeryResponse?.paymentMethods{
                    pluginMethods.append(contentsOf: restMethods)
                }
                paymentSummeryResponse?.paymentMethods = pluginMethods
            wallet = WalletMoneyViewModel(userWalletbalnce: self.paymentSummeryResponse?.userWalletBalance ?? "0.0", userDisplayWalletbalnce: self.paymentSummeryResponse?.displayUserWalletBalance ?? "0.0", isUseWalletBalnce: false)
            //}
        }
        self.setupHeaderView()
    }
    
    private func _registerTableViewCell() {
        paymentgatewayTblview.register(UINib(nibName: "PaymentMethodCell", bundle: nil), forCellReuseIdentifier: "PaymentMethodCell")
        paymentgatewayTblview.register(UINib(nibName: "PaymentWalletCell", bundle: nil), forCellReuseIdentifier: "PaymentWalletCell")
        
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_payment_methods")
    }
    @IBAction func payamountBtnActn(_ sender: Any) {
        paymentsdoneApi()
    }
    
    func openCardListingPage(orderid: String) {
        let storyboard = AppStoryboard.PaymentDetails.instance
        let cardListVC = storyboard.instantiateViewController(withIdentifier: "PaymentCreditCardListVC") as! PaymentCreditCardListVC
        cardListVC.hidesBottomBarWhenPushed = true
        cardListVC.orderID = orderid
        self.navigationController?.pushViewController(cardListVC, animated: true)
    }
    

}


//MARK:- Tableview Methods

extension PaymentListingViewController : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return paymentSummeryResponse?.paymentMethods?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let paymentGatewayData = paymentSummeryResponse?.paymentMethods?[indexPath.row]
        if (paymentGatewayData?.plugin_id == "0"){
            let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentWalletCell", for: indexPath) as! PaymentWalletCell
            
            cell.setupView(wallet: self.wallet, currency: UserDeafultData.currencyCode ?? "$")
            cell.contentView.backgroundColor = .appBaggroundColor
            
            return cell
            
        }else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "paymentGatwayCell", for: indexPath) as! paymentGatwayCell
            cell.contentView.backgroundColor = .appBaggroundColor
            
            cell.payMethodNameTxt.text = paymentGatewayData?.plugin_name
            if paymentGatewayData?.plugin_id == "0"{
                cell.paymentMethodImg.image = UIImage(named: paymentGatewayData?.image ?? "")
            }else{
                let image = "\(BASE_URL)\(paymentGatewayData?.image ?? "")"
                if let url = URL(string: image) {
                    cell.paymentMethodImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
                }
            }
            
            if seletedIndex == indexPath.row {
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
        return 100
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let paymentGatewayData = paymentSummeryResponse?.paymentMethods?[indexPath.row]
        if (paymentGatewayData?.plugin_id  == "0"){
            //if  (self.wallet?.userWalletbalnce?.toDouble ?? 0.0) >= (self.paymentSummeryResponse?.orderNetAmount?.toDouble ?? 0.0){
            if  (self.wallet?.userWalletbalnce?.toDouble ?? 0.0) >= 0.0{
                if self.wallet?.isUseWalletBalnce ?? false{
                    if Reachability.isConnectedToNetwork() {
                        Utils.showLoading()
                        customerChargeInfoManger.giftSelectionWallet(payFromWallet: 0, orderId: self.paymentSummeryResponse?.orderId ?? "") { isSuccess in
                            DispatchQueue.main.async {
                                if isSuccess{
                                    Utils.hideLoading()
                                    self.paymentgatewayTblview.reloadData()
                                }
                            }
                        }
                    }
                } else {
                    if Reachability.isConnectedToNetwork() {
                        Utils.showLoading()
                        customerChargeInfoManger.giftSelectionWallet(payFromWallet: 1, orderId: self.paymentSummeryResponse?.orderId ?? "") { isSuccess in
                            DispatchQueue.main.async {
                                if isSuccess{
                                    Utils.hideLoading()
                                    self.paymentgatewayTblview.reloadData()
                                }
                            }
                        }
                    }
                }
//                if seletedPaymentId != "0"{
//                    seletedPaymentId = "0"
//                }
                self.wallet?.isUseWalletBalnce.toggle()
            }else{
                self.showToast(withMessage: "app_please_check_wallet_balance".localized)
            }
        }else{
            seletedIndex = indexPath.row
            guard let pulginID = paymentSummeryResponse?.paymentMethods?[seletedIndex].plugin_id else { return }
            seletedPaymentId = pulginID
            paymentgatewayTblview.reloadData()
        }
       
    }
  
}

//MARK:- API Methods

extension PaymentListingViewController {
    func chargeOrderAmountFromWallet(orderId: String) {
        APIHelper.makeAPIRequest(forAPI: .chargeAmountfromWallet(orderId: orderId), successCompletion: { [weak self] (responseMessage) in
            guard let `self` = self else { return }
            //self.delegate?.payAmountByWallet(_manager: self, amountChargefromWalletSucessfully: responseMessage?.localizedDescription ?? "")
        }) { [weak self](error) in
             guard let `self` = self else { return }
           // self.delegate?.fetchCartReview(_manager: self, didGetError: error)
        }
        
    }
    func paymentsdoneApi(){
        
        //if seletedPaymentId == "" {
        if self.wallet?.isUseWalletBalnce == false &&  seletedPaymentId == "0" {
            guard let pulginID = paymentSummeryResponse?.paymentMethods?.first?.plugin_id else { return }
            seletedPaymentId = pulginID
        }
        //if seletedPaymentId == ""{
        if self.wallet?.isUseWalletBalnce == false &&  seletedPaymentId == "0" {
            self.showToast(withMessage: "app_select_any_payment_options".localized)
            return
        }
        //if seletedPaymentId == "0"{
        if self.wallet?.isUseWalletBalnce == true && seletedPaymentId == "0"{
            if (self.paymentSummeryResponse?.orderNetAmount?.toDouble ?? 0.0) <= (self.paymentSummeryResponse?.userWalletBalance?.toDouble ?? 0.0){
                Utils.showLoading(forTargetVC: self)
                customerChargeInfoManger.confirmOrderCheckout(netAmount: self.paymentSummeryResponse?.orderNetAmount?.toDouble ?? 0.0, walletBalance: self.paymentSummeryResponse?.userWalletBalance ?? "0.0", orderType: self.paymentSummeryResponse?.orderType ?? "", orderId: self.paymentSummeryResponse?.orderId ?? "", paymentMethodId: "0", isUseWallet: "1")
            }else{
                self.showToast(withMessage: "app_please_check_wallet_balance".localized)
                return
            }
            
        }else{
            Utils.showLoading(forTargetVC: self)
            viewModel.payment(order_type: (paymentSummeryResponse?.orderType)!, order_id: (paymentSummeryResponse?.orderId)!, pmethod_id: seletedPaymentId){  (success, message, error) in
                Utils.hideLoading(forTargetVC: self)
                if error == nil{
                    if success{
                        if self.seletedPaymentId == "0"{
                            
                        }else{
                            let storyboard = AppStoryboard.PaymentDetails.instance
                            let paymentDoneVC = storyboard.instantiateViewController(withIdentifier: "PaymentWebProcessVC") as!  PaymentWebProcessVC
                            paymentDoneVC.webUrlString = self.viewModel.baseModelResponse?.orderPayment ?? ""
                            paymentDoneVC.isComingforWalletRecharge = !self.isFromGift
                            paymentDoneVC.isfromGift = self.isFromGift
                            self.navigationController?.pushViewController(paymentDoneVC, animated: true)
                        }
                        
                    } else {
                        self.showAlert(message: message)
                    }
                } else {
                    if error?.code == -1009{
                    }
                } }
        }
       
        //}
    }

}

extension PaymentListingViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
extension PaymentListingViewController:YKCustomerInfoManagerDelegate{
    func confirmOrderCheckout(manager: YKCustomerInfoManager, withSuccess message: String) {
        DispatchQueue.main.async {
            Utils.hideLoading()
            self.showToast(withMessage: message)
        }
    }
    
    func confirmOrderCheckout(manager: YKCustomerInfoManager, fail errorMsg: String) {
        DispatchQueue.main.async {
            Utils.hideLoading()
            self.showToast(withMessage: errorMsg)
        }
    }
    
    func chargeOrderAmountFromWallet(manager: YKCustomerInfoManager, withSuccess message: String) {
        DispatchQueue.main.async {
            Utils.hideLoading()
            self.showToast(withMessage: message)
            self.openOrderSucessFailurePage(type: .orderPlaceSucessfully)
        }
    }
    func openOrderSucessFailurePage(type: PlaceOrdertype) {
        let storyboard = AppStoryboard.OrderReview.instance
        let placeOrderVC = storyboard.instantiateViewController(withIdentifier: "PlacedOrderReviewVC") as!  PlacedOrderReviewVC
        placeOrderVC.orderId = self.paymentSummeryResponse?.orderId ?? ""
        placeOrderVC.placeOrderType = type
        placeOrderVC.isFromGift = true
        self.navigationController?.pushViewController(placeOrderVC, animated: true)
    }
    func chargeOrderAmountFromWallet(manager: YKCustomerInfoManager, fail errorMsg: String) {
        DispatchQueue.main.async {
            Utils.hideLoading()
            self.showToast(withMessage: errorMsg)
        }
    }
    
}
