//
//  AddMoneyVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/23/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit


class AddMoneyVC: BaseVC {
    
   
    @IBOutlet weak var walletKeyLbl: UILabel!
    @IBOutlet weak var walletmoney: UILabel!
    @IBOutlet weak var priceCollectionView: UICollectionView!
    @IBOutlet weak var proceedBtn: MSBButton!
    @IBOutlet weak var headerView: UIView!
    @IBOutlet weak var addMoneyView: MSBView!
    @IBOutlet weak var addMoneyContainerView: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var headerNavView: NavigationHeaderView!
    lazy private var viewModel = { return UserVM() }()
    
    //MARK- Variables
    var seletedIndex = 1000
    var currencySymbol = ""
    var walletMoneyStr = "0.0"
    var isPresentPriceArray = false
    
    lazy var enterAmountTF: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    //MARK:- Dummy Array
    var priceArr = ["100","200","500","1000","1500","2000"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupUI()
    }
    
    private func _setupUI(){
        lblTitle.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 18.0)
        walletKeyLbl.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 16.0)
        walletmoney.font = UIFont.appFont(DefaultFont.NunitoSansBold, size: 28.0)
        
        headerView.backgroundColor = UIColor.headerBlackColor
        addMoneyContainerView.backgroundColor = .clear
        lblTitle.text = "app_caption_add_money_wallet".localized
        //self.navigationItem.title = "app_btn_add_Money".localized
        self.setupHeaderView()
        enterAmountTF.label.text =  "\("app_hint_amount".localized)($)"
        enterAmountTF.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 16)
        enterAmountTF.delegate = self
        enterAmountTF.keyboardType = .decimalPad
        addMoneyContainerView.addSubview(enterAmountTF)
        enterAmountTF.autoPinEdgesToSuperviewEdges()
        proceedBtn.titleLabel?.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 17.0)
        proceedBtn.setTitle("app_btn_add_money".localized, for: .normal)
        proceedBtn.backgroundColor = UIColor.buttonbagroundColor
        proceedBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        walletKeyLbl.text = "app_available_balance".localized
        walletKeyLbl.textColor = UIColor.headerTextColor
        walletmoney.textColor = UIColor.headerTextColor
        walletmoney.text = walletMoneyStr
        
        
//        DispatchQueue.main.asyncAfter(deadline: .now()) {
//            self.addMoneyView.roundCorners(corners: [.topLeft,.topRight], radius: 32)
//        }
        
        self.view.backgroundColor = .lightGrayColor
       // navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        priceCollectionView.reloadData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        headerNavView.delegate = self
        headerNavView.setTitleHeader(title: "app_btn_add_Money")
    }
    //MARK:-
    
  
    
    @IBAction func proceedBtnActn(_ sender: Any) {
        
        let amount = enterAmountTF.text?.toDouble
        if amount == nil {
            enterAmountTF.leadingAssistiveLabel.text = "app_error_enter_amount".localized
            return
        }
        addMoneyApi()
     }
    
    func openCardListingPage(orderid: String) {
        let storyboard = AppStoryboard.PaymentDetails.instance
        let cardListVC = storyboard.instantiateViewController(withIdentifier: "PaymentCreditCardListVC") as! PaymentCreditCardListVC
        cardListVC.hidesBottomBarWhenPushed = true
        cardListVC.orderID = orderid
        self.navigationController?.pushViewController(cardListVC, animated: true)
    }
    
    
}



//MARK:- Collection View Delegates

extension AddMoneyVC : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return priceArr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "moneyCell", for: indexPath) as! moneyCell
        cell.priceTxt.text = priceArr[indexPath.row]
       
        cell.priceTxt.borderColor = UIColor.lightGray
        
        if seletedIndex == indexPath.row {
            cell.priceTxt.backgroundColor = UIColor.appThemeNavigationColor
            cell.priceTxt.textColor = UIColor.white
            
        } else {
            cell.priceTxt.backgroundColor = UIColor.clear
            cell.priceTxt.textColor = UIColor.textBlackColor
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (collectionView.frame.size.width - 40) / 3
        return CGSize(width: width, height: 40)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
         seletedIndex = indexPath.row
         priceCollectionView.reloadData()
         enterAmountTF.text = priceArr[seletedIndex]
    }
    
}

extension AddMoneyVC: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        enterAmountTF.leadingAssistiveLabel.text = nil
         if(string == "," || string == "." ){
             if ((textField.text?.contains(","))! || (textField.text?.contains("."))!){
                return false
            }
        }
        return true
    }
}



//MARK:- API Method

extension AddMoneyVC {
    func addMoneyApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.setupWalletRecharge(amount: enterAmountTF.text?.toFloat ?? 0.0){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    
                    if self.viewModel.walletRechargeResponse?.paymentMethods?.first?.plugin_code == "StripeConnect" {
                        guard let orderId = self.viewModel.walletRechargeResponse?.orderId else { return }
                        self.openCardListingPage(orderid: orderId)
                    } else {
                        let storyboard = AppStoryboard.PaymentDetails.instance
                        let cardListVC = storyboard.instantiateViewController(withIdentifier: "PaymentListingViewController") as!  PaymentListingViewController
                        cardListVC.paymentSummeryResponse = self.viewModel.walletRechargeResponse
                        self.navigationController?.pushViewController(cardListVC, animated: true)
                    }
                } else{
                    self.navigationController?.popViewController(animated: true)
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
                self.navigationController?.popViewController(animated: true)
            }
        }
    }
}

extension AddMoneyVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
