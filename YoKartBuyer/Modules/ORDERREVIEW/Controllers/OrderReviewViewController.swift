 //
//  OrderReviewViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 8/11/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import Stripe

enum orderReview {
    case orderListing
    case billingAddress
    case promoCode
    case priceDetails
}


class OrderReviewViewController: UIViewController {
    
    //MARK:- IBOutlets
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet weak var bottoMView: CustomButton!
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var priceDetailBottomView: PriceDetailBottomView!
    
    //MARK:- Variables
    var orderReviewCellVM: [orderReview] = []
    var isWalletSeleted: Bool = false
    var walletMoneyFormatted = ""
    var walletMoney = ""
    var seletdCardVm: SavedCardListViewModel?
    var seletedPluginVm: PaymentGatewaysViewModel?
    var orderID = ""
    var orderType = ""
    var isProductAmountZero: Bool = false
    var viewDetailIndexPath:IndexPath?
    var isAllDegital = true
    var isAllService = true
    var isAnyPhysical = false
    lazy var viewModel: CartReviewViewModel = { [unowned self] in
        return CartReviewViewModel(withDelegate: self)
    } ()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.isHidden = true
        headerView.isHidden = true
        priceDetailBottomView.isHidden = true
        
        
        if isProductAmountZero {
            guard let viewControlllers = navigationController?.viewControllers  else { return }
            var navigationVcs = viewControlllers
            navigationVcs.remove(at: viewControlllers.count - 2)
            self.navigationController?.viewControllers = navigationVcs
        }
        
        
        _registerTableViewCell()
        bottoMView.btnPayAmount.addTarget(self, action: #selector(btnPayAmountTapped(_:)), for: .touchUpInside)
        self.setupHeaderView()
        //_setupNavigationUI()
        _setupView()
        viewModel.fetchShippingOrderReviewListing()        
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
//        headerView.delegate = self
//        headerView.setTitleHeader(title: "app_cart_review")
//        headerView.setTitleHeader(title: "")
    }
    func setupBottomView(amount: String, buttonTitle: String){
        self.priceDetailBottomView.delegate = self
        self.priceDetailBottomView.setupViewDetail(amount: amount, buttonTitle: buttonTitle)
    }


   
   
    //MARK:- Naviagtion UI
    
    private func _setupNavigationUI() {
        navigationItem.title = "app_cart_review".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.navigationController?.navigationBar.setValue(true, forKey: "hidesShadow")
    }
    
    
    //MARK:- SetupView
    
    private func _setupView() {
        self.view.backgroundColor = .lightGrayColor
        self.orderReviewCellVM = [orderReview.orderListing,.billingAddress,.promoCode,.priceDetails]
        self.tableView.backgroundView = nil
        self.tableView.backgroundView?.backgroundColor = .clear
        self.tableView.removeAllSpace()
    }
  
    private func _registerTableViewCell() {
        tableView.register(UINib(nibName: "ShippingOrderReviewProductGroupCell", bundle: nil), forCellReuseIdentifier: "ShippingOrderReviewProductGroupCell")
        tableView.register(UINib(nibName: "OrderReviewAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "OrderReviewAddressTableViewCell")
        tableView.register(UINib(nibName: "PriceDetailsTableViewCell", bundle: nil), forCellReuseIdentifier: "PriceDetailsTableViewCell")
        tableView.register(UINib(nibName: "UsingPaymentMethodTableViewCell", bundle: nil), forCellReuseIdentifier: "UsingPaymentMethodTableViewCell")
        tableView.register(UINib(nibName: "PaymentSummaryHeaderViewCell", bundle: nil), forCellReuseIdentifier: "PaymentSummaryHeaderViewCell")
        tableView.register(UINib(nibName: "CardDetailCell", bundle: nil), forCellReuseIdentifier: "CardDetailCell")
        tableView.register(UINib(nibName: "PriceDetailProductHV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductHV")
        tableView.register(UINib(nibName: "PriceDetailProductFV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductFV")
    }
    
    @objc func btnPayAmountTapped(_ sender : UIButton) {
        
        if isProductAmountZero {
            viewModel.noCostChargeCheckout(orderId: orderID)
        } else {
//            if seletdCardVm?.cardId != nil {
//                guard let netAmount = viewModel.shippingCartOrderReview?.orderNetAmount?.toDouble else { return }
//                var paymnetIntent = ""
//                if seletedPluginVm?.pluginId != nil {
//                    paymnetIntent = seletedPluginVm?.pluginId ?? ""
//                }
//                viewModel.confirmOrderCheckout(netAmount: netAmount, walletBalance: walletMoney, orderType: orderType, orderId: orderID, paymentMethodId: paymnetIntent, isUseWallet: isWalletSeleted ? "1": "0")
//                
//                
//                //viewModel.stripeConnectChargePayment(orderId: orderID, cardId: seletdCardVm?.cardId ?? "")
//            } else {
                guard let netAmount = viewModel.shippingCartOrderReview?.orderNetAmount?.toDouble else { return }
                var paymnetIntent = ""
                if seletedPluginVm?.pluginId != nil {
                    paymnetIntent = seletedPluginVm?.pluginId ?? ""
                }
                viewModel.confirmOrderCheckout(netAmount: netAmount, walletBalance: walletMoney, orderType: orderType, orderId: orderID, paymentMethodId: paymnetIntent, isUseWallet: isWalletSeleted ? "1": "0")
//            }
        }
    }
    
    
    func openOrderSucessFailurePage(type: PlaceOrdertype) {
        let storyboard = AppStoryboard.OrderReview.instance
        let placeOrderVC = storyboard.instantiateViewController(withIdentifier: "PlacedOrderReviewVC") as!  PlacedOrderReviewVC
        placeOrderVC.orderId = self.orderID
        placeOrderVC.placeOrderType = type
        self.navigationController?.pushViewController(placeOrderVC, animated: true)
    }
    


}

//MARK:- TableView Delegate Methods

extension OrderReviewViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        let sectionVm = viewModel.shippingOrderReviewSectionVm[section].sections
        
        switch sectionVm {
            
        case .products:
            return 20
        case .payment:
            return .leastNonzeroMagnitude
        case .priceDetails:
            return 45
        case .address:
            return .leastNonzeroMagnitude
        case .billingAddress:
            return .leastNonzeroMagnitude
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK:- TableView DataSource Methods

extension OrderReviewViewController: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        
        return viewModel.shippingOrderReviewSectionVm.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let sectionVm = viewModel.shippingOrderReviewSectionVm[section]
        
        switch sectionVm.sections {
            
        case .address:
            if !isAnyPhysical{
                return 0
            }
            return 1
        case .payment:
            return 1
        case .products:
            return sectionVm.products?.count ?? 0
        case .priceDetails:
            return sectionVm.priceDetails?.count ?? 0
        case .billingAddress:
            return 1
        }
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let sectionVm = viewModel.shippingOrderReviewSectionVm[section]
        
        switch sectionVm.sections {
            
        case .products:
            return nil
        case .address:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentSummaryHeaderViewCell") as! PaymentSummaryHeaderViewCell
            cell.containerView.backgroundColor = .baggroundColor
            cell.addNewCardBtn.isHidden = true
            cell.hedareLabel.attributedText = "app_shipping_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor)
            return cell
            
        case .payment:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentSummaryHeaderViewCell") as! PaymentSummaryHeaderViewCell
            cell.containerView.backgroundColor = .baggroundColor
            cell.addNewCardBtn.isHidden = true
            cell.hedareLabel.attributedText = "app_payment_method".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor)
            return cell
        case .priceDetails:
            let view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "PriceDetailProductHV")as!PriceDetailProductHV
            view.lblTitle.attributedText = "app_order_details".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
            view.viewBack.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
            view.viewBack.layer.cornerRadius = 10
            return view
        case .billingAddress:
            if isAnyPhysical{
                let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentSummaryHeaderViewCell") as! PaymentSummaryHeaderViewCell
                cell.containerView.backgroundColor = .baggroundColor
                cell.addNewCardBtn.isHidden = true
                cell.hedareLabel.attributedText = "app_billing_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor)
                return cell
            }
            return nil
            
        }
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        
        let sectionVm = viewModel.shippingOrderReviewSectionVm[section]
        switch sectionVm.sections {
        case .priceDetails:
            return 50
        default:
            return .leastNonzeroMagnitude
        }
    }
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let sectionVm = viewModel.shippingOrderReviewSectionVm[section]
        switch sectionVm.sections {
        case .priceDetails:
            let view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "PriceDetailProductFV")as!PriceDetailProductFV
            view.lblKey.attributedText = "app_total".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
            let totalAmount = sectionVm.priceDetails?.filter { $0.key?.contains("Sub Total") == true } ?? []
            if totalAmount.count > 0{
                view.lblValue.attributedText = (self.viewModel.shippingCartOrderReview?.netPayable?.value ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor).setAlign(align: .right)
            }
            view.viewBack.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
            view.viewBack.layer.cornerRadius = 10
            return view
       
        default:
            return nil
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let sectionVm = viewModel.shippingOrderReviewSectionVm[indexPath.section]
        
        switch sectionVm.sections {
            
        case .products:
            let cell = tableView.dequeueReusableCell(withIdentifier: "ShippingOrderReviewProductGroupCell", for: indexPath) as! ShippingOrderReviewProductGroupCell
            guard let cartItemVm = sectionVm.products?[indexPath.row] else { return UITableViewCell() }
            cell.setupView(cartVm: cartItemVm)
            cell.selectionStyle = .none
            cell.contentView.backgroundColor = .clear
            cell.updateRowHeight = { [unowned self] rowHeight in
                UIView.setAnimationsEnabled(false)
                self.tableView.beginUpdates()
                self.tableView.endUpdates()
                UIView.setAnimationsEnabled(true)
                self.tableView.layoutSubviews()
                self.tableView.layoutIfNeeded()
            }
            return cell
            
        case .payment:
            let seletedPaymentVm = sectionVm.payment
            seletedPaymentVm?.cardModel = seletdCardVm
            seletedPaymentVm?.isUseWallet = isWalletSeleted ? "1" : "0"
            seletedPaymentVm?.walletMoney = walletMoney
            seletedPaymentVm?.pluginModel = seletedPluginVm
            seletedPaymentVm?.walletMoneyToDisplay = walletMoneyFormatted
            
            if seletedPaymentVm?.cardModel?.cardId != nil {
                guard let cell = tableView.dequeueReusableCell(withIdentifier: "CardDetailCell", for: indexPath) as? CardDetailCell else { return UITableViewCell() }
                cell.setupCardView(cellVm: seletedPaymentVm?.cardModel)
                cell.contentView.backgroundColor = .clear
                return cell
            } else {
                let paymentCell = tableView.dequeueReusableCell(withIdentifier: "UsingPaymentMethodTableViewCell", for: indexPath) as! UsingPaymentMethodTableViewCell
                guard let netAmount = viewModel.shippingCartOrderReview?.orderNetAmount?.toDouble else { return UITableViewCell() }
                paymentCell.contentView.backgroundColor = .appBaggroundColor
                paymentCell.setupSeletedPaymentDetailsView(paymentVm: seletedPaymentVm, netAmount: netAmount, paymentGatewayCharges: viewModel.shippingCartOrderReview?.cartSummary?.orderPaymentGatewayCharges ?? "", currcencySymbol: viewModel.shippingCartOrderReview?.currencySymbol ?? "")
                paymentCell.selectionStyle = .none
                paymentCell.contentView.backgroundColor = .clear
                paymentCell.layOutHeightHeader.constant = 45
                paymentCell.viewHeader.isHidden = false
                paymentCell.lblHeader.attributedText = "app_payment_method".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor)
                
                return paymentCell
            }
            
        case .address:
            let shippingAddressCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewAddressTableViewCell", for: indexPath) as! OrderReviewAddressTableViewCell
            shippingAddressCell.setupAddresview(addressVm: sectionVm.shippingAddress)
            //shippingAddressCell.contentView.backgroundColor = .appBaggroundColor
            shippingAddressCell.selectionStyle = .none
            shippingAddressCell.contentView.backgroundColor = .clear
            shippingAddressCell.layOutHeightHeader.constant = 45
            shippingAddressCell.viewHeader.isHidden = false
            
            shippingAddressCell.lblHeader.attributedText = "app_shipping_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor)
            
           
            if !isAnyPhysical{
                shippingAddressCell.lblHeader.attributedText = "app_billing_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor)
            }
            
            return shippingAddressCell
            
        case .priceDetails:
            let pricListingCell = tableView.dequeueReusableCell(withIdentifier: "PriceDetailsTableViewCell", for: indexPath) as! PriceDetailsTableViewCell
            let priceCellVm = sectionVm.priceDetails?[indexPath.row]
            pricListingCell.contentView.backgroundColor = .appBaggroundColor
            pricListingCell.setupPriceDetailsView(priceCellVm: priceCellVm)
            pricListingCell.selectionStyle = .none
            viewDetailIndexPath = indexPath
            pricListingCell.contentView.backgroundColor = .clear
            return pricListingCell
        case .billingAddress:
            let shippingAddressCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewAddressTableViewCell", for: indexPath) as! OrderReviewAddressTableViewCell
            shippingAddressCell.setupAddresview(addressVm: sectionVm.billingAddressAddress)
            //shippingAddressCell.contentView.backgroundColor = .appBaggroundColor
            shippingAddressCell.selectionStyle = .none
            shippingAddressCell.contentView.backgroundColor = .clear
            shippingAddressCell.layOutHeightHeader.constant = 45
            shippingAddressCell.viewHeader.isHidden = false
            
            shippingAddressCell.lblHeader.attributedText = "app_billing_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor)
            
           
            if !isAnyPhysical{
                shippingAddressCell.lblHeader.attributedText = "app_billing_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor)
            }
            
            return shippingAddressCell
        }
        
    }
}

extension OrderReviewViewController: CartReviewViewModelDelegate {
    func confirmOrder(_viewModel: CartReviewViewModel, checkoutConfirmOrderSucessfully message: String) {
        Utils.hideLoading()
        
        if seletedPluginVm?.plugin_code == "TransferBank" {
            let storyboard = AppStoryboard.PaymentDetails.instance
            let bankTransferVC = storyboard.instantiateViewController(withIdentifier: "BankTrnasferViewController") as!  BankTrnasferViewController
            bankTransferVC.orderId = self.orderID
            bankTransferVC.pluginCode = seletedPluginVm?.plugin_code ?? ""
            bankTransferVC.type = .fromCheckout
            bankTransferVC.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(bankTransferVC, animated: true)
        } else {
            let storyboard = AppStoryboard.PaymentDetails.instance
            let paymentDoneVC = storyboard.instantiateViewController(withIdentifier: "PaymentWebProcessVC") as!  PaymentWebProcessVC
            paymentDoneVC.webUrlString = self.viewModel.controller.checkoutInfoDetails?.orderPayment ?? ""
            paymentDoneVC.pluginCode = seletedPluginVm?.plugin_code ?? ""
            paymentDoneVC.orderId = self.orderID
            paymentDoneVC.tokenId = seletedPluginVm?.tokens?.first(where: { $0.isSeletedPaymentMethod == true })?.token ?? ""
            self.navigationController?.pushViewController(paymentDoneVC, animated: false)
        }
        
    }
    
    func noCostOrderReviewCheckout(_viewModel: CartReviewViewModel, orderPlaceSucessfully message: String) {
        Utils.hideLoading()
        self.openOrderSucessFailurePage(type: .orderPlaceSucessfully)
    }
    
    func payAmountByWallet(_viewModel: CartReviewViewModel, amountChargefromWalletSucessfully message: String) {
        Utils.hideLoading()
        self.showToast(withMessage: message)
        self.openOrderSucessFailurePage(type: .orderPlaceSucessfully)
        
    }
    
    func paymentCharge(_viewModel: CartReviewViewModel, paymentChargeSucessfully message: String) {
        guard let clientSecert = self.viewModel.stripeCardDetails?.clientSecret else { return }
        guard let cardId = self.seletdCardVm?.cardId else { return }
        guard let paymentIntentId = self.viewModel.stripeCardDetails?.paymentIntendId else { return }
        self.confirmPaymentIntents(clientSecret: clientSecert, paymentMethodId: cardId, paymentIntentID: paymentIntentId)
    }
    
    func orderPaymentSucess(_viewModel: CartReviewViewModel, orderPlaceSucessfully message: String) {
        Utils.hideLoading()
        self.openOrderSucessFailurePage(type: .orderPlaceSucessfully)
    }
    
    func fetchPickupCartReviewList(_viewModel: CartReviewViewModel, didfetchpickupReviewListSucessfully message: String) {
        print("")
    }
    
    func fetchShippingCartReviewList(_viewModel: CartReviewViewModel, didfetchShippingReviewListSucessfully message: String) {
        //bottoMView.btnPayAmount.setTitle("\("app_pay_amount".localized) (\( self.viewModel.shippingCartOrderReview?.netPayable?.value ?? ""))", for: .normal)
        self.setupBottomView(amount: "\( self.viewModel.shippingCartOrderReview?.netPayable?.value ?? "")", buttonTitle: "app_pay_amount")
        let data = viewModel.shippingOrderReviewSectionVm.filter({ $0.sections == .products})
        for item in data{
            if let prod = item.products{
                for item2 in prod {
                    if let cProd = item2.cartReviewProducts{
                        for item3 in cProd{
                            if let prods1 =  item3.products{
                                for item4 in prods1{
                                    if item4.isDigitalProduct != "1"{
                                        isAllDegital = false
                                    }
                                    if item4.isPhysicalProduct == "1"{
                                        isAnyPhysical = true
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        didTapOnProceedButton()
//        Utils.hideLoading()
        tableView.reloadData()
    }
    
    func fetchCartReview(_viewModel: CartReviewViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription )
    }
    
    
}


//MARK:- Stripe Payment API for 3D Secure


extension OrderReviewViewController {
    func confirmPaymentIntents(clientSecret:String, paymentMethodId:String,paymentIntentID: String) {
        let paymentIntentParams = STPPaymentIntentParams(clientSecret: clientSecret)
        paymentIntentParams.paymentMethodId = paymentMethodId
        paymentIntentParams.returnURL = "https://api.stripe.com" // to open your app after 3D authentication
        let paymentManager = STPPaymentHandler.shared()
        paymentManager.confirmPayment(paymentIntentParams, with: self) { (status, paymentIntent, error) in
            //Utils.hideLoading(forTargetVC: self)
            switch (status)
            {
            case .succeeded:
                self.viewModel.orderPamentSucess(orderId: self.orderID)
                
            case .canceled:
                Utils.hideLoading(forTargetVC: self)
                self.openOrderSucessFailurePage(type: .paymnetfailure)
                print("payment Cancelled")
            case .failed:
                Utils.hideLoading(forTargetVC: self)
                self.openOrderSucessFailurePage(type: .paymnetfailure)
            @unknown default:
                Utils.hideLoading(forTargetVC: self)
                break
            }
        }
    }
    
}

extension OrderReviewViewController: STPAuthenticationContext {
    func authenticationPresentingViewController() -> UIViewController {
        return self
    }
}

extension OrderReviewViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
extension OrderReviewViewController: PriceDetailBottomViewDelegate {
    func didScrollToViewDetail() {
        scrollToViewDetail()
    }
    
    func didTapOnProceedButton() {
        if isProductAmountZero {
            viewModel.noCostChargeCheckout(orderId: orderID)
        } else {
//            if seletdCardVm?.cardId != nil {
//                guard let netAmount = viewModel.shippingCartOrderReview?.orderNetAmount?.toDouble else { return }
//                var paymnetIntent = ""
//                if seletedPluginVm?.pluginId != nil {
//                    paymnetIntent = seletedPluginVm?.pluginId ?? ""
//                }
//                viewModel.confirmOrderCheckout(netAmount: netAmount, walletBalance: walletMoney, orderType: orderType, orderId: orderID, paymentMethodId: paymnetIntent, isUseWallet: isWalletSeleted ? "1": "0")
//                
//                
//                //viewModel.stripeConnectChargePayment(orderId: orderID, cardId: seletdCardVm?.cardId ?? "")
//            } else {
                guard let netAmount = viewModel.shippingCartOrderReview?.orderNetAmount?.toDouble else { return }
                var paymnetIntent = ""
                if seletedPluginVm?.pluginId != nil {
                    paymnetIntent = seletedPluginVm?.pluginId ?? ""
                }
                viewModel.confirmOrderCheckout(netAmount: netAmount, walletBalance: walletMoney, orderType: orderType, orderId: orderID, paymentMethodId: paymnetIntent, isUseWallet: isWalletSeleted ? "1": "0")
//            }
        }
    }
    func scrollToViewDetail(){
        DispatchQueue.main.async {
            let indexPath = IndexPath(row: 0, section: 4)
            self.tableView.scrollToRow(at: self.viewDetailIndexPath ?? indexPath, at: .middle, animated: true)
        }
    }
}
