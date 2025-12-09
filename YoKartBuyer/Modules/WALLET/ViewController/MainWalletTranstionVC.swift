//
//  MainWalletTranstionVC.swift
//  YoKartBuyer
//
//  Created by Mac on 8/10/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import CarbonKit

class MainWalletTranstionVC: BaseVC {
    
    //MARK:- IBOulets
    @IBOutlet weak var viewBackAddMoney: UIView!
    @IBOutlet weak var viewBackWithdrawRequest: UIView!
    @IBOutlet  weak var walletBanceValueLbl: UILabel!
    @IBOutlet private weak var availableBalaceKeyLbl: UILabel!
    @IBOutlet private weak var withdrawRequestBtn: UIButton!
    @IBOutlet private weak var addMoneyBtn: UIButton!
    @IBOutlet private var transtionContainerView: UIView!
    @IBOutlet private weak var walletInfoView: UIView!
    @IBOutlet weak var headerViewHeight: NSLayoutConstraint!
    @IBOutlet weak var withdrawView: UIView!
    
    @IBOutlet weak var lblAvailableBalanceWithdraw: UILabel!
    @IBOutlet weak var walletBalanceWithdrawl: UILabel!
    @IBOutlet weak var headerView: NavigationHeaderView!
    private lazy var viewModel: TransactionsViewModel = { [unowned self] in
        return TransactionsViewModel(withDelegate: self)
    }()
    var carbonTabSwipeNavigation:CarbonTabSwipeNavigation?
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupHeaderView()
        
        
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        
        _setupUI()
        //_setupNavigationUI()
        _setLayoutOfTopSegmentBar()
        viewModel.fetchPayouts()
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    var balanceWalletMoney = ""
    var currencySymbol = ""
    var isUsingSplitPaymentMethod: Bool = false
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        withdrawView.isHidden = UserDeafultData.CONF_ENABLE_WITHDRAWALS == "0"
        headerView.delegate = self
        headerView.setRedeemGiftCardButton()
        headerView.setTitleHeader(title: "app_wallet")
    }
    
    
    //MARK:- Naviagtion UI
    
    private func _setupNavigationUI() {
        navigationItem.title = "app_wallet".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.navigationController?.navigationBar.setValue(true, forKey: "hidesShadow")
    }
    
    //MARK:- SetupUI
    
    private func _setupUI() {
        walletBanceValueLbl.font = UIFont.appFont(.NunitoSansBold, size: 18.0)
        availableBalaceKeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        addMoneyBtn.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        withdrawRequestBtn.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        
        lblAvailableBalanceWithdraw.font = UIFont.appFont(.NunitoSansBold, size: 18.0)
        walletBalanceWithdrawl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        
        
        if isUsingSplitPaymentMethod == true {
            headerViewHeight.constant = 0
            walletInfoView.isHidden = true
        }
        walletInfoView.backgroundColor = .white
        view.backgroundColor = .white
        transtionContainerView.backgroundColor = .lightGrayColor//.appThemeNavigationColor
        transtionContainerView.layer.cornerRadius = 32.0
        transtionContainerView.layer.masksToBounds = true
        transtionContainerView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        withdrawRequestBtn.backgroundColor = .white
        withdrawRequestBtn.setTitleColor(.textBlackColor, for: .normal)
        addMoneyBtn.backgroundColor = .white
        addMoneyBtn.setTitle("app_btn_add_Money".localized, for: .normal)
        withdrawRequestBtn.setTitle("app_withdraw".localized, for: .normal)
        
        addMoneyBtn.setTitleColor(.textBlackColor, for: .normal)
        addMoneyBtn.tintColor = .textBlackColor
        availableBalaceKeyLbl.text = "app_available_balance".localized
        availableBalaceKeyLbl.textColor = .textBlackColor
        walletBanceValueLbl.textColor = .textBlackColor
        withdrawRequestBtn.tintColor = .textBlackColor
        
        lblAvailableBalanceWithdraw.textColor = .textBlackColor
        walletBalanceWithdrawl.textColor = .textBlackColor
        
        walletBalanceWithdrawl.text = "app_btn_withdraw".localized
        
        viewBackAddMoney.layer.cornerRadius = 10
        viewBackAddMoney.layer.borderColor = UIColor.systemGray.cgColor
        viewBackAddMoney.layer.borderWidth = 1
        
        viewBackWithdrawRequest.layer.cornerRadius = 10
        viewBackWithdrawRequest.layer.borderColor = UIColor.systemGray.cgColor
        viewBackWithdrawRequest.layer.borderWidth = 1
        
        
    }
    
    //MARK:- Setup Carbon Kit
    
    fileprivate func _setLayoutOfTopSegmentBar(){
        let items = ["app_all".localized,"app_credit".localized,"app_debit".localized]
         carbonTabSwipeNavigation = CarbonTabSwipeNavigation(items: items, delegate: self)
        // carbonTabSwipeNavigation.setCustomSegmentView(items: items, targetView: transtionContainerView, rootView: self, delegate: self, txtNormalColor: UIColor.white.withAlphaComponent(0.6))
        carbonTabSwipeNavigation?.setIndicatorColor(.appThemeNavigationColor)
        carbonTabSwipeNavigation?.setSelectedColor(.appThemeNavigationColor, font: UIFont.appFont(DefaultFont.NunitoSansRegular, size: 16)!)
        carbonTabSwipeNavigation?.toolbar.barTintColor = .lightGrayColor//.appBaggroundColor
        carbonTabSwipeNavigation?.toolbar.isTranslucent  = false
        carbonTabSwipeNavigation?.setTabBarHeight(CGFloat(70))
        carbonTabSwipeNavigation?.setIndicatorHeight(CGFloat(4))
        carbonTabSwipeNavigation?.setNormalColor(UIColor.black.withAlphaComponent(0.6), font: UIFont.appFont(DefaultFont.NunitoSansRegular, size: 16)!)
        // carbonTabSwipeNavigation.setTabExtraWidth(150)
        let width = UIScreen.main.bounds.size.width/3
        carbonTabSwipeNavigation?.carbonSegmentedControl?.setWidth(width, forSegmentAt: 0)
        carbonTabSwipeNavigation?.carbonSegmentedControl?.setWidth(width, forSegmentAt: 1)
        carbonTabSwipeNavigation?.carbonSegmentedControl?.setWidth(width, forSegmentAt: 2)
        carbonTabSwipeNavigation?.insert(intoRootViewController: self, andTargetView: transtionContainerView)
    }
    
    //MARK:- Button Actions
    
    @IBAction func wthdrawRequestBtnPress(_ sender: Any) {
        
        let priceWithoutCommas = balanceWalletMoney.replacingOccurrences(of: ",", with: "")
        let walletMoneyDouble = priceWithoutCommas.toDouble
        if walletMoneyDouble == 0.0 {
            self.showAlert(message: "app_you_dont_have_sufficient_wallet_balance".localized)
            return
        }
        withDrawRequest()
    }
    
    func bankWithDrawRequest() {
        let storyboard = AppStoryboard.UserWallet.instance
        let withdrawMoneyVC = storyboard.instantiateViewController(withIdentifier: "WithdrawRequestViewController") as!  WithdrawRequestViewController
        withdrawMoneyVC.walletMoney = walletBanceValueLbl.text ?? "0.0" // need to cross check it
        withdrawMoneyVC.currencySymbol = currencySymbol
        self.navigationController?.pushViewController(withdrawMoneyVC, animated: true)
    }
    
    
    func paypalWithDrawRequest() {
        let storyboard = AppStoryboard.papPalWithdraw.instance
        let withdrawMoneyVC = storyboard.instantiateViewController(withIdentifier: "PayPalPaoutViewController") as!  PayPalPaoutViewController
        withdrawMoneyVC.walletBalnce = walletBanceValueLbl.text ?? "0.0"  // need to cross check it
        withdrawMoneyVC.currencySymbol = currencySymbol
        self.navigationController?.pushViewController(withdrawMoneyVC, animated: true)
    }
    
    func withDrawRequest() {
        let alert:UIAlertController=UIAlertController(title: "app_btn_withdraw".localized, message: nil, preferredStyle: UIAlertController.Style.actionSheet)
        
        let bankWithDraw = UIAlertAction(title: "app_bank_withdraw".localized, style: .default){ UIAlertAction in
            self.bankWithDrawRequest()
        }
        let papPalWithDraw = UIAlertAction(title: "app_paypal_withdraw".localized, style: .default){ UIAlertAction in
            self.paypalWithDrawRequest()
        }
        
        
        let cancelAction = UIAlertAction(title: "app_cancel".localized, style: .cancel){ UIAlertAction in
        }
        
        alert.addAction(bankWithDraw)
        
        if let payouts = viewModel.controller.payoutDetails?.payoutPlugins, payouts.count != 0 {
            alert.addAction(papPalWithDraw)
        }
        alert.addAction(cancelAction)
        
        alert.popoverPresentationController?.sourceRect = CGRect(x: 0.0, y: 0.0, width: 1.0, height: 1.0)
        alert.popoverPresentationController?.sourceView = self.view
        self.present(alert, animated: true, completion: nil)
    }
    
    
    
    
    
    @IBAction func addMoneyBtnPress(_ sender: Any) {
        let storyboard = AppStoryboard.UserWallet.instance
        let addMoneyVC = storyboard.instantiateViewController(withIdentifier: "AddMoneyVC") as!  AddMoneyVC
        addMoneyVC.walletMoneyStr = walletBanceValueLbl.text ?? "0.0"
        addMoneyVC.currencySymbol = currencySymbol
        self.navigationController?.pushViewController(addMoneyVC, animated: true)
    }
    
}

//MARK:- CARBON TABSWIPE NAVIGATION DELEGATE
extension MainWalletTranstionVC:CarbonTabSwipeNavigationDelegate{
    func carbonTabSwipeNavigation(_ carbonTabSwipeNavigation: CarbonTabSwipeNavigation, viewControllerAt index: UInt) -> UIViewController {
        var selectedViewController = UIViewController()
        let storyboard = UIStoryboard(name: "Wallet", bundle: nil)
        if index == 0{
            selectedViewController = storyboard.instantiateViewController(withIdentifier: "TranstionsViewController") as!  TranstionsViewController
        }else if index == 1{
            selectedViewController = storyboard.instantiateViewController(withIdentifier: "CreditTranscationsVC") as! CreditTranscationsVC
        } else if index == 2 {
           selectedViewController = storyboard.instantiateViewController(withIdentifier: "DebitTranscationsVC") as! DebitTranscationsVC
        }
        return selectedViewController
    }
    
    
}

extension MainWalletTranstionVC: TransactionsViewModelDelegate {
    func redeemGiftCard(_viewModel: TransactionsViewModel, didGetError error: YKApiError) {
        DispatchQueue.main.async {
            Utils.hideLoading()
            self.showToast(withMessage: error.localizedDescription)
        }
    }
    
    func redeemGiftCard(_manager: TransactionsViewModel, didRedeemGiftCardSucessfully message: String) {
        DispatchQueue.main.async {
            Utils.hideLoading()
            self.showToast(withMessage: message)
            self.carbonTabSwipeNavigation?.currentTabIndex = 0 // switch to a tab, e.g., tab at index 1
            if let currentViewController = self.carbonTabSwipeNavigation?.viewControllers[self.carbonTabSwipeNavigation?.currentTabIndex ?? 0] as? TranstionsViewController {
                currentViewController.refershList()// Define a reloadData() method in your view controller
            }

        }
    }
    
    func withDrawPayouts(_manager: TransactionsViewModel, didFetchPayoutMethodsSucessfully message: String) {
        Utils.hideLoading()
    }
    
    func fetchAllTransactionsList(_viewModel: TransactionsViewModel, didFetchTranstionListSucessfully newindexPaths: [IndexPath]) {
        print("")
    }
    
    func fetchTransactionsList(_viewModel: TransactionsViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
     }
    
    func refershTranscationList() {
       print("")
    }
    
    
}
extension MainWalletTranstionVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
    func didTapOnGiftCard() {
        let storyboard = AppStoryboard.GiftCards.instance
        let vc = storyboard.instantiateViewController(withIdentifier: "RedeemGiftcardViewController")as!RedeemGiftcardViewController
        vc.objRedeemGiftcarddelegate = self
        self.present(vc, animated: true)
    }
}
extension MainWalletTranstionVC : RedeemGiftcarddelegate{
    func didRedeemCode(code: String) {
        if Reachability.isConnectedToNetwork() {
            Utils.showLoading()
            self.viewModel.redeemGiftCard(codeValue: code)
        }
    }
}
