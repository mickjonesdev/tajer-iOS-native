//
//  PaymentCreditCardListVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/27/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import Stripe

class PaymentCreditCardListVC: BaseVC {
    
    //MARK:- IBOulets
    @IBOutlet weak var addNewCardLbl: UILabel!
    @IBOutlet weak var cardTblview: UITableView!
    @IBOutlet weak var payNowBtn: MSBButton!
    
    //MARK:- Variables
    var orderID = ""
   
    var selectedCardID : String? {
         get {
            return customerChargeInfoManger.stripeCardListModel?.defaultSource
        } set {
             customerChargeInfoManger.stripeCardListModel?.defaultSource = newValue
        }
        
    }
    
    private lazy var customerChargeInfoManger: YKCustomerInfoManager = {
             return YKCustomerInfoManager()
    }()
    
    private lazy var chargeManager: YKAddCardManger = {
          return YKAddCardManger()
    }()
    

    override func viewDidLoad() {
        super.viewDidLoad()
        _setupnavigationUI()
        _setupTableViewCellXib()
        stripeChageInfo(orderId: orderID)

    }
    
    private func _setupButtonUI() {
        if (customerChargeInfoManger.savedcardList?.count ?? 0) > 0 {
            payNowBtn.setTitle("app_pay_now".localized, for: .normal)
            payNowBtn.setTitleColor(.buttonTextColor, for: .normal)
            payNowBtn.backgroundColor = .buttonbagroundColor
            payNowBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
            payNowBtn.isHidden = false
        } else {
            payNowBtn.isHidden = true
        }
    }
    
    private func _setupnavigationUI(){
        navigationItem.title = "app_card_list".localized
       navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    private func _setupTableViewCellXib() {
        cardTblview.register(UINib.init(nibName: "PaymentCardTableViewCell", bundle: nil), forCellReuseIdentifier: "PaymentCardTableViewCell")
    }
    

    //MARK:- Button Actions
    
    @IBAction func payNowBtnPress(_ sender: Any) {
        print(selectedCardID ?? "")
        paymentChargeAPI(orderid: orderID, cardID: selectedCardID ?? "")
    }
    
    @IBAction func addNewCradBtnPress(_ sender: Any) {
        let storyboard = AppStoryboard.PaymentDetails.instance
        let addCardVC = storyboard.instantiateViewController(withIdentifier: "AddCreditCardVC") as! AddCreditCardVC
        addCardVC.orderID = orderID
        addCardVC.customerID = customerChargeInfoManger.stripeCardListModel?.customerId ?? ""
        
        addCardVC.isSaveCardSuccessfully = { isSave in
            if isSave {
                self.stripeChageInfo(orderId: self.orderID)
            }
        }
        
        self.navigationController?.pushViewController(addCardVC, animated: true)
    }
    
}


//MARK:- TableView Delegate Methods

extension PaymentCreditCardListVC : UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 130
    }
    
}

//MARK:- Tableview DataSource Method

extension PaymentCreditCardListVC : UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return customerChargeInfoManger.savedcardList?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell =  tableView.dequeueReusableCell(withIdentifier: "PaymentCardTableViewCell") as! PaymentCardTableViewCell
        guard let stripeCardData = customerChargeInfoManger.savedcardList?[indexPath.row] else { return cell }
        guard let deafultCardID = customerChargeInfoManger.stripeCardListModel?.defaultSource else { return cell }
        stripeCardData.isCardDeafultSeleted = stripeCardData.id == deafultCardID
        cell.setupPaymentCardViewUI(cardListData: stripeCardData)
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let cardID = customerChargeInfoManger.savedcardList?[indexPath.row].id else { return }
        customerChargeInfoManger.stripeCardListModel?.defaultSource = cardID
        selectedCardID = cardID
        self.cardTblview.reloadData()
    }
    
    
}


//MARK:- API Integration

extension PaymentCreditCardListVC {
    
    func stripeChageInfo(orderId: String) {
        Utils.showLoading(forTargetVC: self)
        customerChargeInfoManger.stripeConnectChargeInfo(orderID: orderId) { (sucess, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if sucess {
                    self._setupButtonUI()
                    self.cardTblview.reloadData()
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                self.showToast(withMessage: message ?? "")
            }
        }
    }
    
    func paymentChargeAPI(orderid: String,cardID: String) {
        Utils.showLoading(forTargetVC: self)
        chargeManager.stripeConnectChargePayment(orderID: orderid, card_id: cardID) { (sucess, message, error) in
            if error == nil {
                if sucess {
                    if self.chargeManager.stripeCardListModel?.confirmationRequired == "1" {
                        self.confirmPaymentIntents(clientSecret: self.chargeManager.stripeCardListModel?.clientSecret ?? "", paymentMethodId:cardID, paymentIntentID: self.chargeManager.stripeCardListModel?.paymentIntendId ?? "")
                    } else {
                        self.paymentSucessAPI(orderId: self.orderID)
                       //self.distributePaymentAPI(orderId: self.orderID, paymentIntentId: self.chargeManager.stripeCardListModel?.paymentIntendId ?? "")
                    }
                } else {
                    Utils.hideLoading(forTargetVC: self)
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                Utils.hideLoading(forTargetVC: self)
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
    func distributePaymentAPI(orderId: String,paymentIntentId : String) {
        Utils.showLoading(forTargetVC: self)
        customerChargeInfoManger.distributepaymentAPI(orderID: orderID, paymentIntentID: paymentIntentId) { (sucess, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if sucess {
                    self.showToast(withMessage: message ?? "")
                    self.navigationController?.popToRootViewController(animated: true)
                } else {
                    self.showAlert(message: message)
                }
            } else {
                self.showAlert(message: error?.localizedDescription)
            }
        }
    }
    
    func paymentSucessAPI(orderId: String) {
        customerChargeInfoManger.paymentSucessAPI(orderId: orderId) { (sucess, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if sucess {
                    self.showToast(withMessage: message ?? "")
                    self.navigationController?.popToRootViewController(animated: true)
                } else {
                    self.showAlert(message: message)
                }
            } else {
                self.showAlert(message: error?.localizedDescription)
            }
        }
    }
    
    
}


//MARK:- Stripe APIs

extension PaymentCreditCardListVC {
    func confirmPaymentIntents(clientSecret:String, paymentMethodId:String,paymentIntentID: String) {
        let paymentIntentParams = STPPaymentIntentParams(clientSecret: clientSecret)
        paymentIntentParams.paymentMethodId = paymentMethodId
        paymentIntentParams.returnURL = "https://api.stripe.com" // to open your app after 3D authentication
        let paymentManager = STPPaymentHandler.shared()
        paymentManager.confirmPayment(paymentIntentParams, with: self) { (status, paymentIntent, error) in
            Utils.hideLoading(forTargetVC: self)
            switch (status)
            {
            case .succeeded:
                self.showToast(withMessage: "app_payment_scuccess".localized)
                self.paymentSucessAPI(orderId: self.orderID)
                //self.distributePaymentAPI(orderId: self.orderID, paymentIntentId: paymentIntentID)
            case .canceled:
                Utils.hideLoading(forTargetVC: self)
                break
            case .failed:
                Utils.hideLoading(forTargetVC: self)
                break
            @unknown default:
                Utils.hideLoading(forTargetVC: self)
                break
            }
        }
    }
}

extension PaymentCreditCardListVC: STPAuthenticationContext {
    func authenticationPresentingViewController() -> UIViewController {
        return self
    }
}
