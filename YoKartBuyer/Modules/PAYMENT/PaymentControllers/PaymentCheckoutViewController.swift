import Foundation
import UIKit
import Stripe
import Alamofire


enum CheckoutType {
    case pickupCheckout
    case shippingCheckout
}

enum ProductListType {
    case digitalProduct
    case physicalProductsforShipping
    case physicalproductforPickup
}


class PaymentCheckoutViewController: UIViewController {
    
    // MARK: - IBOUTLET'S
    @IBOutlet private weak var tableView : UITableView!
    @IBOutlet private weak var customButtonView : CustomButton!
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var priceDetailBottomView: PriceDetailBottomView!
    // MARK: - VARIABLE'S
    
    var checkoutType: CheckoutType?
    var isUseWalletMoney: Bool = false
    var productType: ProductListType?
    var isPaymentSummaryFetchSucessfully: Bool = false
    var shippingAddress: AddressCellVM?
    var billingAddress: AddressCellVM?
    var viewDetailIndexPath:IndexPath?
    var messagesDataDict : [String:String] = [:]
    var creditCardFormVM = CreditCardFormModel()
    var isBillingAddressSame = false
    var cardIndexToRemove = 0
    
    lazy var viewModel: PaymentSummaryViewModel = { [unowned self] in
        return PaymentSummaryViewModel(withDelegate: self, billingAddressCellVm: billingAddress)
    }()
    
    // MARK: - VIEW_LIFE_CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.removeAllSpace()
        customButtonView.btnPayAmount.addTarget(self, action: #selector(btnPayAmountTapped(_:)), for: .touchUpInside)
        setupMainView()
        _callAPI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    
    private func _callAPI() {
        viewModel.fetchPaymentSummary(isWallet: 0, orderId: "",messagesDict: self.messagesDataDict)
    }
    
    
    // MARK: - GENERAL_METHODS
    func setupMainView() {
        //self.view.backgroundColor =  defaultBackgroundColor
        self.view.backgroundColor = .lightGrayColor
        self.tableView.backgroundColor = .clear
        _registerTableViewCell()
        self.setupHeaderView()
        //_setupNavigationView()
        // Tableview setup
        //tableView.backgroundColor = defaultBackgroundColor
        tableView.delegate = self
        tableView.dataSource = self
        self.tableView.estimatedSectionFooterHeight = 0.0
        self.tableView.estimatedSectionHeaderHeight = 0.0
        self.tableView.sectionFooterHeight = 0.0
        self.tableView.sectionHeaderHeight = 0.0
        if #available(iOS 15.0, *) {
            tableView.sectionHeaderTopPadding = 0.0
        } else {
            // Fallback on earlier versions
        }
        
        
        // Add action for payamount button
        
    }
    
    private func _setupNavigationView() {
        navigationItem.title = "app_payment_method".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_payment_method")
    }
    func setupBottomView(amount: String, buttonTitle: String){
        self.priceDetailBottomView.delegate = self
        self.priceDetailBottomView.setupViewDetail(amount: amount, buttonTitle: buttonTitle)
    }
    private func _registerTableViewCell() {
        tableView.register(UINib(nibName: "RewardPointsCell", bundle: nil), forCellReuseIdentifier: "RewardPointsCell")
        tableView.register(UINib(nibName: "PaymentWalletCell", bundle: nil), forCellReuseIdentifier: "PaymentWalletCell")
        tableView.register(UINib(nibName: "CardDetailCell", bundle: nil), forCellReuseIdentifier: "CardDetailCell")
        tableView.register(UINib(nibName: "PaymentMethodCell", bundle: nil), forCellReuseIdentifier: "PaymentMethodCell")
        tableView.register(UINib(nibName: "AddCardFormTableViewCell", bundle: nil), forCellReuseIdentifier: "AddCardFormTableViewCell")
        tableView.register(UINib(nibName: "PaymentSummaryHeaderViewCell", bundle: nil), forCellReuseIdentifier: "PaymentSummaryHeaderViewCell")
        tableView.register(UINib(nibName: "PriceDetailsTableViewCell", bundle: nil), forCellReuseIdentifier: "PriceDetailsTableViewCell")
        tableView.register(UINib(nibName: "PaymentSummaryBillingAddressTblViewCell", bundle: nil), forCellReuseIdentifier: "PaymentSummaryBillingAddressTblViewCell")
        tableView.register(UINib(nibName: "PriceDetailProductHV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductHV")
        tableView.register(UINib(nibName: "PriceDetailProductFV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductFV")
        
        
    }
    
    // MARK: - IBACTION'S
    @objc func btnPayAmountTapped(_ sender : Any) {
        
        guard let checkout = checkoutType else { return }
        let orderID = viewModel.paymentSummaryDetails?.orderId ?? ""
        
         let payAmount = Double(viewModel.paymentSummaryDetails?.orderNetAmount ?? "0") ?? 0.0
        
        if payAmount == 0 {
            openShippingOrderReviewPage(seletedCard: nil, seletedPluginMethod: nil, orderId: orderID, isUseWallet: false, walletMoney:  "", walletMoneyFormatted: "", isProductAmountZero: false)
        } else {
            var seletedCard: SavedCardListViewModel?
            var seletedPlugin: PaymentGatewaysViewModel?
            
            
            let stripeConnect = viewModel.paymentSummaryDetails?.paymentMethods?.first(where: {$0.plugin_code == "StripeConnect"})
            
         //   if stripeConnect?.plugin_id != nil {
//                for i in viewModel.paymentSummarySectionVms {
//                    let cardVm = i.saveCard?.first(where: {$0.isCardSeleted == true})
//                    if cardVm?.isCardSeleted ?? false {
//                        seletedCard = cardVm
//                    }
//                }
//                if seletedCard?.cardId != nil {
//                    switch checkout {
//
//                    case .pickupCheckout:
//                        openOrderReviewController(seletedCard: seletedCard, seletedPluginMethod: nil, orderId: orderID, isUseWallet: false, walletMoney: "", walletMoneyFormatted: "", isProductAmountZero: false)
//                    case .shippingCheckout:
//                        openShippingOrderReviewPage(seletedCard: seletedCard, seletedPluginMethod: nil, orderId: orderID, isUseWallet: false, walletMoney: "", walletMoneyFormatted: "", isProductAmountZero: false)
//                    }
//                } else {
//                    if let _ = creditCardFormVM.expireYear, let _ = creditCardFormVM.expireMonth, let _ = creditCardFormVM.cvvNumber, let _ = creditCardFormVM.accountNumber, let _ = creditCardFormVM.customerName {
//                        fetchStripeToken(cardDetails: creditCardFormVM)
//                    } else {
//                        self.showToast(withMessage: "app_please_add_your_card_details_for_further_process".localized)
//                        return
//                    }
//
//                }
            
           // } else {
                let wallet = viewModel.paymentSummarySectionVms.compactMap({$0.wallet})
                let payAmount = Double(viewModel.paymentSummaryDetails?.orderNetAmount ?? "0") ?? 0.0
                let walletBalance = Double(wallet.first?.userWalletbalnce ?? "0") ?? 0.0
                
                for i in viewModel.paymentSummarySectionVms {
                    let pluginVm = i.paymentGateways?.first(where: {$0.isSeletedPaymentMethod == true})
                    if pluginVm?.isSeletedPaymentMethod ?? false {
                        seletedPlugin = pluginVm
                    }
                }
                
                if  wallet.first?.isUseWalletBalnce ?? false {
                    if walletBalance < payAmount {
                        if seletedPlugin?.pluginId == nil {
                            self.showToast(withMessage: "app_you_dont_have_sufficient_wallet_balance".localized)
                            return
                        } else {
                            switch checkout {
                                
                            case .pickupCheckout:
                                openOrderReviewController(seletedCard: nil, seletedPluginMethod: seletedPlugin, orderId: orderID, isUseWallet: true, walletMoney: wallet.first?.userWalletbalnce ?? "", walletMoneyFormatted: wallet.first?.userDisplayWalletbalnce ?? "", isProductAmountZero: false)
                            case .shippingCheckout:
                                openShippingOrderReviewPage(seletedCard: nil, seletedPluginMethod: seletedPlugin, orderId: orderID, isUseWallet: true, walletMoney: wallet.first?.userWalletbalnce ?? "", walletMoneyFormatted: wallet.first?.userDisplayWalletbalnce ?? "", isProductAmountZero: false)
                            }
                        }
                    } else {
                        switch checkout {
                            
                        case .pickupCheckout:
                            openOrderReviewController(seletedCard: nil, seletedPluginMethod: nil, orderId: orderID, isUseWallet: true, walletMoney: wallet.first?.userWalletbalnce ?? "", walletMoneyFormatted: wallet.first?.userDisplayWalletbalnce ?? "", isProductAmountZero: false)
                        case .shippingCheckout:
                            openShippingOrderReviewPage(seletedCard: nil, seletedPluginMethod: nil, orderId: orderID, isUseWallet: true, walletMoney: wallet.first?.userWalletbalnce ?? "", walletMoneyFormatted: wallet.first?.userDisplayWalletbalnce ?? "", isProductAmountZero: false)
                        }
                    }
                } else {
                    if seletedPlugin?.pluginId == nil {
                        self.showToast(withMessage: "app_error_select_payment_method".localized)
                    } else {
                        switch checkout {
                            
                        case .pickupCheckout:
                            openOrderReviewController(seletedCard: nil, seletedPluginMethod: seletedPlugin, orderId: orderID, isUseWallet: false, walletMoney:  "", walletMoneyFormatted: "", isProductAmountZero: false)
                        case .shippingCheckout:
                            openShippingOrderReviewPage(seletedCard: nil, seletedPluginMethod: seletedPlugin, orderId: orderID, isUseWallet: false, walletMoney:  "", walletMoneyFormatted: "", isProductAmountZero: false)
                        }
                    }
                }
                
          //  }
        }
    }
    
    
    func openOrderReviewController(seletedCard: SavedCardListViewModel?, seletedPluginMethod:PaymentGatewaysViewModel?, orderId: String, isUseWallet: Bool, walletMoney: String,walletMoneyFormatted: String, isProductAmountZero: Bool) {
        let storyboard = AppStoryboard.OrderReview.instance
        let orderReviewVC = storyboard.instantiateViewController(withIdentifier: "PickupOrderReviewViewController") as!  PickupOrderReviewViewController
        orderReviewVC.isProductAmountZero = isProductAmountZero
        orderReviewVC.seletdCardVm = seletedCard
        orderReviewVC.seletedPluginVm = seletedPluginMethod
        orderReviewVC.isWalletSeleted = isUseWallet
        orderReviewVC.walletMoney = walletMoney
        orderReviewVC.walletMoneyFormatted = walletMoneyFormatted
        orderReviewVC.orderID = orderId
        orderReviewVC.orderType = viewModel.paymentSummaryDetails?.orderType ?? ""
        self.navigationController?.pushViewController(orderReviewVC, animated: true)
    }
    
    func openShippingOrderReviewPage(seletedCard: SavedCardListViewModel?, seletedPluginMethod:PaymentGatewaysViewModel?, orderId: String, isUseWallet: Bool, walletMoney: String,walletMoneyFormatted: String, isProductAmountZero: Bool) {
        let storyboard = AppStoryboard.OrderReview.instance
        let orderReviewVC = storyboard.instantiateViewController(withIdentifier: "OrderReviewViewController") as!  OrderReviewViewController
        orderReviewVC.seletdCardVm = seletedCard
        orderReviewVC.isProductAmountZero = isProductAmountZero
        orderReviewVC.seletedPluginVm = seletedPluginMethod
        orderReviewVC.isWalletSeleted = isUseWallet
        orderReviewVC.walletMoney = walletMoney
        orderReviewVC.walletMoneyFormatted = walletMoneyFormatted
        orderReviewVC.orderID = orderId
        orderReviewVC.orderType = viewModel.paymentSummaryDetails?.orderType ?? ""
        orderReviewVC.viewModel.isBillingAddressSame = isBillingAddressSame
        self.navigationController?.pushViewController(orderReviewVC, animated: true)
    }
    
    
}

// MARK: - UITABLE_VIEW_DELEGATE
extension PaymentCheckoutViewController : UITableViewDelegate {
    
//    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
//
//        let sectionVMs = viewModel.paymentSummarySectionVms[section]
//
//        switch sectionVMs.sectiontype {
//        case .saveCardList:
//            return 54.0
//        case .activePlugins:
//            return isUseWalletMoney == true ? 0.0 : 54.0
//        default:
//            return 0.0
//        }
//    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let sectionVMs = viewModel.paymentSummarySectionVms[indexPath.section]
        
        switch sectionVMs.sectiontype {
        case .addCardForm:
            return 275
        case .activePlugins:
            if sectionVMs.paymentGateways?.first?.tokens?.count ?? 0 > 0 {
                if sectionVMs.paymentGateways?.first?.isSeletedPaymentMethod == true {
                    var totalHeight = CGFloat()
                    guard !(sectionVMs.paymentGateways?.first?.tokens?.count == 1  && sectionVMs.paymentGateways?.first?.tokens?.last?.cardNumber == "other") else {
                        return UITableView.automaticDimension
                    }
                    if sectionVMs.paymentGateways?.first?.tokens?.last?.cardNumber == "other" {
                        totalHeight += 78.0 //for other card cell
                    }
                    return CGFloat(((sectionVMs.paymentGateways?.first?.tokens?.count ?? 0) - 1) * 115) + totalHeight + CGFloat(54) + CGFloat(15) //102 for card cell, 54 for credit/debit card header , 15 for bottom space
                }
                else {
                    return UITableView.automaticDimension
                }
            }
            else {
                return UITableView.automaticDimension
            }
        default:
            return UITableView.automaticDimension
            
        }
        
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        let sectionVM = viewModel.paymentSummarySectionVms[section]
        switch sectionVM.sectiontype {
        case .priceDetailsArray:
            return 45
        case .saveCardList:
            return 45
        case .activePlugins:
            return isUseWalletMoney == true ? 0.0 : 45.0
        default:
            return .leastNonzeroMagnitude
        }
    }
    
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let sectionVM = viewModel.paymentSummarySectionVms[section]
        switch sectionVM.sectiontype {
        case .priceDetailsArray:
            let view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "PriceDetailProductHV")as!PriceDetailProductHV
            view.lblTitle.attributedText = "app_order_details".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
            view.viewBack.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
            view.viewBack.layer.cornerRadius = 10
            return view
        case  .activePlugins:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentSummaryHeaderViewCell") as! PaymentSummaryHeaderViewCell
            let sectionVMs = viewModel.paymentSummarySectionVms[section]
            if sectionVMs.sectiontype == .activePlugins {
                cell.addNewCardBtn.isHidden = true
                cell.hedareLabel.isHidden = false
                cell.hedareLabel.text = "app_choose_payment_method".localized
            } else if (sectionVMs.sectiontype == .saveCardList) {
                cell.addNewCardBtn.isHidden = true
                cell.hedareLabel.isHidden = false
                cell.hedareLabel.text = "app_choose_payment_method".localized
    //            cell.addNewCardBtn.isHidden = false
    //            cell.addNewCardBtn.setAttributedTitle("app_add_new_card".localized.toAttributedString().addUnderline(), for: .normal)
    //            cell.addNewCardBtn.addTarget(self, action: #selector(self.addCreditCard(_:)), for: .touchUpInside)
    //            cell.hedareLabel.isHidden = true
            }
            return cell.contentView
        default:
            return nil
        }
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        
        let sectionVM = viewModel.paymentSummarySectionVms[section]
        switch sectionVM.sectiontype {
        case .priceDetailsArray:
            let totalAmount = sectionVM.priceDetails?.filter {
                if let key = $0.key {
                    return key.contains("Sub Total")
                }
                return false
            }
            if totalAmount?.count ?? 0 > 0{
                return 50
            }
            return .leastNonzeroMagnitude
        default:
            return .leastNonzeroMagnitude
        }
    }
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let sectionVM = viewModel.paymentSummarySectionVms[section]
        switch sectionVM.sectiontype {
        case .priceDetailsArray:
            let view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "PriceDetailProductFV")as!PriceDetailProductFV
            view.lblKey.attributedText = "app_total".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
            let totalAmount = sectionVM.priceDetails?.filter {
                if let key = $0.key {
                    return key.contains("Sub Total")
                }
                return false
            }
            if totalAmount?.count ?? 0 > 0{
                view.lblValue.attributedText = (self.viewModel.paymentSummaryDetails?.netPayable?.value ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor).setAlign(align: .right)
            }
            view.viewBack.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
            view.viewBack.layer.cornerRadius = 10
            return view
       
        default:
            return nil
        }
    }
    
}

// MARK: - UITABLE_VIEW_DATA_SOURCE
extension PaymentCheckoutViewController : UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.paymentSummarySectionVms.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let sectionVm = viewModel.paymentSummarySectionVms[section]
        switch sectionVm.sectiontype {
            
        case .rewardsPoints:
            return 1
        case .billingAddress:
            return 1
        case .walletMoney:
            return 1
        case .addCardForm:
            return 1
        case .saveCardList:
            return sectionVm.saveCard?.count ?? 0
        case .activePlugins:
            if isUseWalletMoney {
                return 0
            } else {
                 return sectionVm.paymentGateways?.count ?? 0
            }
        case .priceDetailsArray:
            return sectionVm.priceDetails?.count ?? 0
        }
    }
    
//    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
//        let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentSummaryHeaderViewCell") as! PaymentSummaryHeaderViewCell
//        let sectionVMs = viewModel.paymentSummarySectionVms[section]
//        if sectionVMs.sectiontype == .activePlugins {
//            cell.addNewCardBtn.isHidden = true
//            cell.hedareLabel.isHidden = false
//            cell.hedareLabel.text = "app_choose_payment_method".localized
//        } else if (sectionVMs.sectiontype == .saveCardList) {
//            cell.addNewCardBtn.isHidden = true
//            cell.hedareLabel.isHidden = false
//            cell.hedareLabel.text = "app_choose_payment_method".localized
////            cell.addNewCardBtn.isHidden = false
////            cell.addNewCardBtn.setAttributedTitle("app_add_new_card".localized.toAttributedString().addUnderline(), for: .normal)
////            cell.addNewCardBtn.addTarget(self, action: #selector(self.addCreditCard(_:)), for: .touchUpInside)
////            cell.hedareLabel.isHidden = true
//        }
//        return cell.contentView
//    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let sectionVm = viewModel.paymentSummarySectionVms[indexPath.section]
        
        switch sectionVm.sectiontype {
            
        case .rewardsPoints:
            
            let reawrdsPointCell = tableView.dequeueReusableCell(withIdentifier: "RewardPointsCell", for: indexPath) as! RewardPointsCell
            reawrdsPointCell.setupViewRewardsPoint(rewardsPoints: sectionVm.rewardsPoint)
            
            reawrdsPointCell.isAddRewardPoint = { points in
                let isPayFromwallet = self.isUseWalletMoney ? 1 : 0
                Utils.showLoading(forTargetVC: self)
                self.viewModel.applyRewardPoint(point: points, orderId: self.viewModel.paymentSummaryDetails?.orderId ?? "", isPayFromWallet: isPayFromwallet)
            }
            
            reawrdsPointCell.isRemoveRewardPoint = { isRemove in
                self.viewModel.removeRewardPoint()
            }
            reawrdsPointCell.selectionStyle = .none
            return reawrdsPointCell
            
        case .walletMoney:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentWalletCell", for: indexPath) as? PaymentWalletCell else { return UITableViewCell() }
            cell.setupView(wallet: sectionVm.wallet, currency: viewModel.paymentSummaryDetails?.currencySymbol ?? "$")
            cell.cardView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
            cell.cardView.layer.cornerRadius = 10
            cell.selectionStyle = .none
            return cell
            
        case .addCardForm:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "AddCardFormTableViewCell", for: indexPath) as? AddCardFormTableViewCell else { return UITableViewCell() }
            cell.selectionStyle = .none
            cell.cardFormDetails = creditCardFormVM
            cell.selectionStyle = .none
            return cell
            
        case .saveCardList:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "CardDetailCell", for: indexPath) as? CardDetailCell else { return UITableViewCell() }
            cell.setupCardView(cellVm: sectionVm.saveCard?[indexPath.row])
            cell.selectionStyle = .none
            return cell
            
        case .activePlugins:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentMethodCell", for: indexPath) as? PaymentMethodCell else { return UITableViewCell() }
            cell.lblPaymentType.isHidden = false
            let isSelectedCardPayment = sectionVm.paymentGateways?[indexPath.row].isSeletedPaymentMethod
            cell.cardView.layer.maskedCorners = isSelectedCardPayment ?? false ? [] : [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
            cell.cardView.layer.cornerRadius = isSelectedCardPayment ?? false ? 0 : 10
            cell.reloadTable = { index in
                for (i,_) in (sectionVm.paymentGateways?[indexPath.row].tokens ?? []).enumerated() {
                    sectionVm.paymentGateways?[indexPath.row].tokens?[i].isSeletedPaymentMethod = false
                }
                sectionVm.paymentGateways?[indexPath.row].tokens?[index].isSeletedPaymentMethod = true
                self.tableView.reloadData()
            }
            cell.cardToken = sectionVm.paymentGateways?[indexPath.row].tokens
            let image = (sectionVm.paymentGateways?[indexPath.row].isSeletedPaymentMethod ?? false) ? UIImage(named: "radio_click") : UIImage(named: "radio_unclick")
            let color = (sectionVm.paymentGateways?[indexPath.row].isSeletedPaymentMethod ?? false) ? UIColor.radioSelect: UIColor.radioUnSelect
            cell.btnSelectedOption.setImage(image, for: .normal)
            cell.btnSelectedOption.tintColor = color
            cell.lblPaymentType.text = sectionVm.paymentGateways?[indexPath.row].pluginName
            if let urlStr = sectionVm.paymentGateways?[indexPath.row].pluginImage{
                if let url = URL(string: urlStr){
                    cell.imgViewPaymentType.sd_setImage(with: url, placeholderImage: nil)
                }
            }
            cell.removeBtnAction = { (token,index) in
                self.cardIndexToRemove = index
                self.showAlertMessage(title: "app_name".localized, message: "app_are_you_sure_you_want_to_delete_this_card".localized) { _ in
                    self.viewModel.removeCard(token: token)
                } cancelAction: { _ in
                    self.dismiss(animated: true)
                }
            }
            cell.tableView.reloadData()
            cell.selectionStyle = .none
            return cell
            
        case .priceDetailsArray:
            guard let priceCellVM = sectionVm.priceDetails else { return UITableViewCell()}
            let priceDetailsCell = tableView.dequeueReusableCell(withIdentifier: "PriceDetailsTableViewCell", for: indexPath) as! PriceDetailsTableViewCell
            priceDetailsCell.setupView(priceCellVM: priceCellVM[indexPath.row])
            priceDetailsCell.selectionStyle = .none
            self.viewDetailIndexPath = indexPath
            priceDetailsCell.selectionStyle = .none
            if indexPath.row == priceCellVM.count - 1 && viewModel.controller.paymentSummaryDetails?.cartSummary?.isFreeShipping == "1" {
                priceDetailsCell.priceDetailKeyLbl.textColor = UIColor.systemGreen
                priceDetailsCell.priceDetailValueLbl.textColor = UIColor.systemGreen
                priceDetailsCell.priceDetailValueLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14)
                let attributeString = NSMutableAttributedString(string: priceCellVM[indexPath.row].value ?? "")
                attributeString.addAttribute(.strikethroughStyle,
                                             value: NSUnderlineStyle.single.rawValue,
                                             range: NSMakeRange(0, attributeString.length))
                priceDetailsCell.priceDetailValueLbl.attributedText = attributeString
            }
                priceDetailsCell.mainView.layer.maskedCorners = indexPath.row == priceCellVM.count - 1 ?  [.layerMinXMaxYCorner, .layerMaxXMaxYCorner] : []
                priceDetailsCell.mainView.layer.cornerRadius = indexPath.row == priceCellVM.count - 1 ? 10 : 0
            return priceDetailsCell
            
        case .billingAddress:
            let billingAddressCell = tableView.dequeueReusableCell(withIdentifier: "PaymentSummaryBillingAddressTblViewCell", for: indexPath) as! PaymentSummaryBillingAddressTblViewCell
            
             billingAddressCell.isChangeBillingAddress = { billingAddress in
                self.billingAddress = billingAddress
                sectionVm.billingDetails = billingAddress
                Utils.showLoading(forTargetVC: self)
                if self.isUseWalletMoney {
                    self.viewModel.fetchPaymentSummary(isWallet: 1, orderId: self.viewModel.paymentSummaryDetails?.orderId ?? "", messagesDict: self.messagesDataDict)
                } else {
                    self.viewModel.fetchPaymentSummary(isWallet: 0, orderId: self.viewModel.paymentSummaryDetails?.orderId ?? "", messagesDict: self.messagesDataDict)
                }
            }
            
            if shippingAddress?.address?.addr_id == sectionVm.billingDetails?.address?.addr_id {
                self.isBillingAddressSame = true
            }else{
                self.isBillingAddressSame = false
            }
            billingAddressCell.setupView(shippingAddres: shippingAddress, billingAddress: sectionVm.billingDetails)
            billingAddressCell.selectionStyle = .none
            return billingAddressCell
            
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let sectionVm = viewModel.paymentSummarySectionVms[indexPath.section]
        
        switch sectionVm.sectiontype {
            
        case .rewardsPoints:
            break
            
        case .walletMoney:
            
            if sectionVm.wallet?.isUseWalletBalnce ?? false {
                viewModel.fetchPaymentSummary(isWallet: 0, orderId: viewModel.paymentSummaryDetails?.orderId ?? "", messagesDict: self.messagesDataDict)
            } else {
                viewModel.fetchPaymentSummary(isWallet: 1, orderId: viewModel.paymentSummaryDetails?.orderId ?? "", messagesDict: self.messagesDataDict)
            }
             sectionVm.wallet?.isUseWalletBalnce.toggle()

            //let indexPath = IndexPath(item: indexPath.row, section: indexPath.section)
           // tableView.reloadRows(at: [indexPath], with: .none)
            
        case .addCardForm:
            break
            
            
        case .saveCardList:
            if  let index = sectionVm.saveCard?.enumerated().first(where: {$0.element.isCardSeleted == true}) {
                sectionVm.saveCard?[index.offset].isCardSeleted.toggle()
                let indexPath = IndexPath(item: index.offset, section: indexPath.section)
                tableView.reloadRows(at: [indexPath], with: .none)
            }
            sectionVm.saveCard?[indexPath.row].isCardSeleted.toggle()
            let indexPath = IndexPath(item: indexPath.row, section: indexPath.section)
            tableView.reloadRows(at: [indexPath], with: .none)
            
        case .activePlugins:
            print("Selet")
            if sectionVm.paymentGateways?[indexPath.row].plugin_code == "CashOnDelivery"{
                if (viewModel.paymentSummaryDetails?.cartSummary?.isCodValidForNetAmt ?? "") == "0"{
                    // Create new Alert
                    let message = "app_cod_error".localized
                    var combinedMessage = ""
                    let splitedMessage = message.components(separatedBy: "%s")
                    if splitedMessage.count>2{
                        combinedMessage = "\(splitedMessage[0])\(viewModel.paymentSummaryDetails?.cartSummary?.min_cod_order_limit ?? "")\(splitedMessage[1])\(viewModel.paymentSummaryDetails?.cartSummary?.max_cod_order_limit ?? "")"
                    }
                    var dialogMessage = UIAlertController(title: "app_message".localized, message: combinedMessage, preferredStyle: .alert)
                    let ok = UIAlertAction(title: "OK", style: .default, handler: { (action) -> Void in
                       
                     })
                    dialogMessage.addAction(ok)
                    self.present(dialogMessage, animated: true, completion: nil)
                    return
                }
            }
            
            
            
            if  let index = sectionVm.paymentGateways?.enumerated().first(where: {$0.element.isSeletedPaymentMethod == true}) {
                sectionVm.paymentGateways?[index.offset].isSeletedPaymentMethod.toggle()
                let indexPath = IndexPath(item: index.offset, section: indexPath.section)
                tableView.reloadRows(at: [indexPath], with: .none)
            }
            sectionVm.paymentGateways?[indexPath.row].isSeletedPaymentMethod.toggle()
            let indexPath = IndexPath(item: indexPath.row, section: indexPath.section)
            tableView.reloadRows(at: [indexPath], with: .none)
            
        case .priceDetailsArray:
            break
        case .billingAddress:
            break
            
        }
        
    }
    
    
    //MARK:- Button Actions
    
    @objc func addCreditCard(_ sender : UIButton){
        let customerId = viewModel.chargeInfoDetails?.customerId
        let storyboard = AppStoryboard.PaymentDetails.instance
        let addCardVC = storyboard.instantiateViewController(withIdentifier: "AddCreditCardVC") as!  AddCreditCardVC
        addCardVC.isOpnePageFrom = .fromCheckoutScreen
        addCardVC.orderType = viewModel.paymentSummaryDetails?.orderType ?? ""
        addCardVC.checkoutType = checkoutType
        addCardVC.orderID = self.viewModel.paymentSummaryDetails?.orderId ?? ""
        addCardVC.customerID = customerId ?? ""
        self.navigationController?.pushViewController(addCardVC, animated: true)
    
    }
    
    
}


//MARK:- Payment Summary View Model Delegate

extension PaymentCheckoutViewController: PaymentSummaryViewModelDelegate {
    func removeCard(success: Bool, repsonseMsg: String) {
        if success {
            if let (section,activePlugin) = viewModel.paymentSummarySectionVms.enumerated().first(where: { $1.sectiontype == .activePlugins }) {
                if let cell = tableView.cellForRow(at: IndexPath(item: 0, section: section)) as? PaymentMethodCell{
                    viewModel.paymentSummarySectionVms[section].paymentGateways?.first?.tokens?.remove(at: self.cardIndexToRemove)
                    self.tableView.reloadData()
                }
            }
        }
        else {
            self.showToast(withMessage: repsonseMsg)
        }
    }
    
    func applyOrRemoveWalletMoney(isWallet: Int) {
        if isWallet == 1 {
            guard let netAmount = viewModel.paymentSummaryDetails?.orderNetAmount?.toDouble else { return }
            let walletMoney = viewModel.paymentSummaryDetails?.userWalletBalance?.toDouble ?? 0.0
            if netAmount < walletMoney {
                isUseWalletMoney = true
            }
        } else {
              isUseWalletMoney = false
        }
        Utils.hideLoading()
        tableView.reloadData()
        print("ADD or Remove")
    }
    
    func fetchPaymentSummary(_viewModel: PaymentSummaryViewModel, didFetchPaymentSummarySucessFully message: String) {
        isPaymentSummaryFetchSucessfully = true
        Utils.hideLoading(forTargetVC: self)
        Utils.hideLoading()
        //showToast(withMessage: "")
      
        let payamount = self.viewModel.paymentSummaryDetails?.netPayable?.value
        let orderID = viewModel.paymentSummaryDetails?.orderId ?? ""
        
        let amount = self.viewModel.paymentSummaryDetails?.orderNetAmount
        
        if (amount?.toDouble ?? 0.0) == 0 {
            
            guard let checkout = checkoutType else { return }
            
            switch checkout {
            
            case .pickupCheckout:
                openOrderReviewController(seletedCard: nil, seletedPluginMethod: nil, orderId: orderID, isUseWallet: false, walletMoney:  "", walletMoneyFormatted: "", isProductAmountZero: true)
            case .shippingCheckout:
                openShippingOrderReviewPage(seletedCard: nil, seletedPluginMethod: nil, orderId: orderID, isUseWallet: false, walletMoney:  "", walletMoneyFormatted: "", isProductAmountZero: true)
            }
        } else {
            //customButtonView.btnPayAmount.setTitle( "\("app_review_order".localized)(\(payamount ?? ""))", for: .normal)
            self.setupBottomView(amount: "\(payamount ?? "")", buttonTitle: "app_review_order")
            tableView.reloadData()
        }
    }
    
    func fetchPaymentSummary(_viewModel: PaymentSummaryViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
         self.showToast(withMessage: error.localizedDescription )
        if isPaymentSummaryFetchSucessfully == false {
           self.navigationController?.popViewController(animated: true)
        }
        
    }
    
    
}

//MARK:- Stripe Payment API


extension PaymentCheckoutViewController {
    
    //Fetch Temp. Token
    func fetchStripeToken(cardDetails: CreditCardFormModel) {
        let cardParams = STPCardParams()
        cardParams.number = cardDetails.accountNumber
        cardParams.expYear = cardDetails.expireYear!
        cardParams.expMonth = cardDetails.expireMonth!
        cardParams.cvc = cardDetails.cvvNumber
        cardParams.name = cardDetails.customerName ?? ""
        Utils.showLoading()
        STPAPIClient.shared.createToken(withCard: cardParams) { (token, error) in
            if error == nil || token != nil {
                guard let token = token else { return }
                if cardDetails.isSaveCard {
                    self.saveCard(token: token.tokenId)
                } else {
                    self.createPaymentMethod(cardDetails: cardDetails)
                }
            } else {
                currentViewController?.showToast(withMessage: error?.localizedDescription ?? "")
                Utils.hideLoading()
            }
        }
    }
    
    
    func createPaymentMethod(cardDetails: CreditCardFormModel) {
        let cardParameter = STPPaymentMethodCardParams()
        cardParameter.number = cardDetails.accountNumber
        cardParameter.expYear = cardDetails.expireYear as NSNumber?
        cardParameter.expMonth = cardDetails.expireMonth as NSNumber?
        cardParameter.cvc =  cardDetails.cvvNumber
        
        
        let stpPament =
            STPPaymentMethodParams(card: cardParameter, billingDetails: nil, metadata: nil)
        STPAPIClient.shared.createPaymentMethod(with: stpPament) { (paymentDetails, error) in
            Utils.hideLoading()
            if error == nil {
                if let paymentMethod = paymentDetails {
                    print(paymentMethod)
                     
                    let orderID = self.viewModel.paymentSummaryDetails?.orderId ?? ""
                    let cardDetails = SavedCardListViewModel()
                    
                    cardDetails.cardType = paymentMethod.card?.funding
                    cardDetails.expireYear = paymentMethod.card?.expYear.toString
                    cardDetails.expireMonth = paymentMethod.card?.expMonth.toString
                    cardDetails.cardLastDigit = paymentMethod.card?.last4
                    cardDetails.cardId = paymentMethod.stripeId
                    cardDetails.isCardSeleted = true
                    guard let checkout = self.checkoutType else { return }
                    switch checkout {
                   
                    case .pickupCheckout:
                        self.openOrderReviewController(seletedCard: cardDetails, seletedPluginMethod: nil, orderId: orderID, isUseWallet: false, walletMoney: "", walletMoneyFormatted: "", isProductAmountZero: false)
                    case .shippingCheckout:
                        self.openShippingOrderReviewPage(seletedCard: cardDetails, seletedPluginMethod: nil, orderId: orderID, isUseWallet: false, walletMoney: "", walletMoneyFormatted: "", isProductAmountZero: false)
                    }
                } else {
                    print(error?.localizedDescription ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
    
    
    ///Save Card Method
    func saveCard(token: String) {
         guard let customerId = viewModel.chargeInfoDetails?.customerId else { return }
        self.createCard(stripeId: customerId, tokenID: token) { (success, cardData) in
            Utils.hideLoading()
            if success {
                let orderID = self.viewModel.paymentSummaryDetails?.orderId ?? ""
                 let cardDetails = SavedCardListViewModel()
                
                if let cardId = cardData?["id"] as? String {
                   cardDetails.cardId = cardId
                    if let cardType = cardData?["funding"] as? String {
                        cardDetails.cardType = cardType
                    }
                    if let expireMonth = cardData?["exp_month"] as? Int {
                        cardDetails.expireMonth = expireMonth.toString
                    }
                    if let expireYear = cardData?["exp_year"] as? Int {
                        cardDetails.expireYear = expireYear.toString
                    }
                    if let lastDigit = cardData?["last4"] as? String {
                        cardDetails.cardLastDigit = lastDigit.toString
                    }
                    cardDetails.isCardSeleted = true
                    guard let checkout = self.checkoutType else { return }
                    switch checkout {
                        
                    case .pickupCheckout:
                        self.openOrderReviewController(seletedCard: cardDetails, seletedPluginMethod: nil, orderId: orderID, isUseWallet: false, walletMoney: "", walletMoneyFormatted: "", isProductAmountZero: false)
                    case .shippingCheckout:
                        self.openShippingOrderReviewPage(seletedCard: cardDetails, seletedPluginMethod: nil, orderId: orderID, isUseWallet: false, walletMoney: "", walletMoneyFormatted: "", isProductAmountZero: false)
                    }
                }
            } else {
               currentViewController?.showToast(withMessage: cardData.debugDescription)
                Utils.hideLoading()
            }
        }
    }
    
    
    func createCard(stripeId: String, tokenID: String, completion:@escaping (_ success: Bool,[String: Any]?) -> Void) {
        let headers: HTTPHeaders = ["Authorization": "Bearer \("sk_test_5pqIx9GfsoZ6Xj6I81e5eEEd00kPR17pbL")"]
        let body = ["source": tokenID] as [String : Any]
        let urlRequest = "https://api.stripe.com/v1/customers/\(stripeId)/sources"
        AF.request(urlRequest, method : .post, parameters : body, encoding : URLEncoding.default , headers : headers).responseData { dataResponse
            in
            let response = dataResponse.response
            let data = dataResponse.data
            let error = dataResponse.error
            let object = STPCustomerDeserializer.init(data: data, urlResponse: response, error: error)
           
            print(object.customer?.stripeID ?? "")
            let httpResonse = response?.statusCode
             let cardResponse = object.customer?.allResponseFields as? [String: Any]
            if httpResonse == 200 {
                completion(true, cardResponse)
            } else {
                completion(false, cardResponse)
                print(error?.localizedDescription ?? "app_something_went_wrong".localized)
            }
        }
    }
    
    
    
}

extension PaymentCheckoutViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
extension PaymentCheckoutViewController: PriceDetailBottomViewDelegate {
    func didScrollToViewDetail() {
        scrollToViewDetail()
    }
    
    func didTapOnProceedButton() {
        guard let checkout = checkoutType else { return }
        let orderID = viewModel.paymentSummaryDetails?.orderId ?? ""
        
        let payAmount = Double(viewModel.paymentSummaryDetails?.orderNetAmount ?? "0") ?? 0.0
        
        if payAmount == 0 {
            openShippingOrderReviewPage(seletedCard: nil, seletedPluginMethod: nil, orderId: orderID, isUseWallet: false, walletMoney:  "", walletMoneyFormatted: "", isProductAmountZero: false)
        } else {
            var seletedCard: SavedCardListViewModel?
            var seletedPlugin: PaymentGatewaysViewModel?
            
            
            let stripeConnect = viewModel.paymentSummaryDetails?.paymentMethods?.first(where: {$0.plugin_code == "StripeConnect"})
            
            
            let wallet = viewModel.paymentSummarySectionVms.compactMap({$0.wallet})
            let payAmount = Double(viewModel.paymentSummaryDetails?.orderNetAmount ?? "0") ?? 0.0
            let walletBalance = Double(wallet.first?.userWalletbalnce ?? "0") ?? 0.0
            
            for i in viewModel.paymentSummarySectionVms {
                let pluginVm = i.paymentGateways?.first(where: {$0.isSeletedPaymentMethod == true})
                if pluginVm?.isSeletedPaymentMethod ?? false {
                    seletedPlugin = pluginVm
                }
            }
            
            if  wallet.first?.isUseWalletBalnce ?? false {
                if walletBalance < payAmount {
                    if seletedPlugin?.pluginId == nil {
                        self.showToast(withMessage: "app_you_dont_have_sufficient_wallet_balance".localized)
                        return
                    } else {
                        switch checkout {
                            
                        case .pickupCheckout:
                            openOrderReviewController(seletedCard: nil, seletedPluginMethod: seletedPlugin, orderId: orderID, isUseWallet: true, walletMoney: wallet.first?.userWalletbalnce ?? "", walletMoneyFormatted: wallet.first?.userDisplayWalletbalnce ?? "", isProductAmountZero: false)
                        case .shippingCheckout:
                            openShippingOrderReviewPage(seletedCard: nil, seletedPluginMethod: seletedPlugin, orderId: orderID, isUseWallet: true, walletMoney: wallet.first?.userWalletbalnce ?? "", walletMoneyFormatted: wallet.first?.userDisplayWalletbalnce ?? "", isProductAmountZero: false)
                        }
                    }
                } else {
                    switch checkout {
                        
                    case .pickupCheckout:
                        openOrderReviewController(seletedCard: nil, seletedPluginMethod: nil, orderId: orderID, isUseWallet: true, walletMoney: wallet.first?.userWalletbalnce ?? "", walletMoneyFormatted: wallet.first?.userDisplayWalletbalnce ?? "", isProductAmountZero: false)
                    case .shippingCheckout:
                        openShippingOrderReviewPage(seletedCard: nil, seletedPluginMethod: nil, orderId: orderID, isUseWallet: true, walletMoney: wallet.first?.userWalletbalnce ?? "", walletMoneyFormatted: wallet.first?.userDisplayWalletbalnce ?? "", isProductAmountZero: false)
                    }
                }
            } else {
                if seletedPlugin?.pluginId == nil {
                    self.showToast(withMessage: "app_error_select_payment_method".localized)
                } else {
                    switch checkout {
                        
                    case .pickupCheckout:
                        openOrderReviewController(seletedCard: nil, seletedPluginMethod: seletedPlugin, orderId: orderID, isUseWallet: false, walletMoney:  "", walletMoneyFormatted: "", isProductAmountZero: false)
                    case .shippingCheckout:
                        openShippingOrderReviewPage(seletedCard: nil, seletedPluginMethod: seletedPlugin, orderId: orderID, isUseWallet: false, walletMoney:  "", walletMoneyFormatted: "", isProductAmountZero: false)
                    }
                }
            }
        }
    }
    func scrollToViewDetail(){
        DispatchQueue.main.async {
            let indexPath = IndexPath(row: 0, section: 4)
            self.tableView.scrollToRow(at: self.viewDetailIndexPath ?? indexPath, at: .middle, animated: true)
        }
    }
}
