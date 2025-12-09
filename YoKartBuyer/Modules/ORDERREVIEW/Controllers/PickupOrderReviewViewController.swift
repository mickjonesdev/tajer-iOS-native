//
//  PickupOrderReviewViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 11/9/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import Stripe

class PickupOrderReviewViewController: UIViewController {
    
    //MARK:- IBOutlets
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet weak var bottomView: CustomButton!
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var priceDetailBottomView: PriceDetailBottomView!
    //MARK:- Variables
    
    private lazy var viewModel: CartReviewViewModel = { [unowned self] in
        return CartReviewViewModel(withDelegate: self)
    } ()
    
    var isWalletSeleted: Bool = false
    var walletMoney = ""
    var seletdCardVm: SavedCardListViewModel?
    var seletedPluginVm: PaymentGatewaysViewModel?
    var orderID = ""
    var orderType = ""
    var isProductAmountZero: Bool = false
    var walletMoneyFormatted = ""
    var viewDetailIndexPath:IndexPath?

    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupUI()
        
        // Do any additional setup after loading the view.
    }
    func setupUI(){
        bottomView.btnPayAmount.addTarget(self, action: #selector(btnPayAmountTapped(_:)), for: .touchUpInside)
        _registerTableViewCell()
        //_setupNavigationUI()
        self.setupHeaderView()
        tableView.backgroundColor = .clear
        view.backgroundColor = .lightGrayColor
        viewModel.fetchPickupOrderReviewListing()
        self.tableView.estimatedSectionFooterHeight = 0.0
        self.tableView.estimatedSectionHeaderHeight = 0.0
        self.tableView.sectionFooterHeight = 0.0
        self.tableView.sectionHeaderHeight = 0.0
        if #available(iOS 15.0, *) {
            tableView.sectionHeaderTopPadding = 0
        } else {
            // Fallback on earlier versions
        }
    }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }

    func setupHeaderView(){
            headerView.delegate = self
            headerView.setTitleHeader(title: "app_cart_review")
        }

    func setupBottomView(amount: String, buttonTitle: String){
            self.priceDetailBottomView.delegate = self
            self.priceDetailBottomView.setupViewDetail(amount: amount, buttonTitle: buttonTitle)
        }
    //MARK:- Setup UI
    
    private func _setupNavigationUI() {
        navigationItem.title = "app_cart_review".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    //MARK:- Register Tableview Cells
    
    private func _registerTableViewCell() {
        tableView.register(UINib(nibName: "OrderReviewListingTableViewCell", bundle: nil), forCellReuseIdentifier: "OrderReviewListingTableViewCell")
        tableView.register(UINib(nibName: "OrderReviewAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "OrderReviewAddressTableViewCell")
        tableView.register(UINib(nibName: "PriceDetailsTableViewCell", bundle: nil), forCellReuseIdentifier: "PriceDetailsTableViewCell")
        tableView.register(UINib(nibName: "UsingPaymentMethodTableViewCell", bundle: nil), forCellReuseIdentifier: "UsingPaymentMethodTableViewCell")
        tableView.register(UINib(nibName: "CartListHeaderView", bundle: nil), forCellReuseIdentifier: "CartListHeaderView")
        tableView.register(UINib(nibName: "PaymentSummaryHeaderViewCell", bundle: nil), forCellReuseIdentifier: "PaymentSummaryHeaderViewCell")
        tableView.register(UINib(nibName: "CardDetailCell", bundle: nil), forCellReuseIdentifier: "CardDetailCell")
        tableView.register(UINib(nibName: "PriceDetailProductFV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductFV")
        tableView.register(UINib(nibName: "PriceDetailProductHV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductHV")
        
        
    }
    
    @objc func btnPayAmountTapped(_ sender : Any) {
        
        if isProductAmountZero {
            viewModel.noCostChargeCheckout(orderId: orderID)
        } else {
            if seletdCardVm?.cardId != nil {
                viewModel.stripeConnectChargePayment(orderId: orderID, cardId: seletdCardVm?.cardId ?? "")
            } else {
                guard let netAmount = viewModel.pickorderReviewDetails?.orderNetAmount?.toDouble else { return }
                var paymnetIntent = ""
                if seletedPluginVm?.pluginId != nil {
                    paymnetIntent = seletedPluginVm?.pluginId ?? ""
                }
                viewModel.confirmOrderCheckout(netAmount: netAmount, walletBalance: walletMoney, orderType: orderType, orderId: orderID, paymentMethodId: paymnetIntent, isUseWallet: isWalletSeleted ? "1": "0")
            }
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

extension PickupOrderReviewViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        let sectionVm = viewModel.pickupOrderReviewSectionVm[section].sectionType
        
        switch sectionVm {
        case .shippingAddress:
            return .leastNonzeroMagnitude
        case .payment:
            return .leastNonzeroMagnitude
        case .products:
            return 20
        case .priceDetailsList:
            return 50
        }
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
   
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        
        let sectionVm = viewModel.pickupOrderReviewSectionVm[section]
        switch sectionVm.sectionType {
        case .priceDetailsList:
            return 50
        default:
            return .leastNormalMagnitude
        }
    }
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let sectionVm = viewModel.pickupOrderReviewSectionVm[section]
        switch sectionVm.sectionType {
        case .priceDetailsList:
            let view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "PriceDetailProductFV")as!PriceDetailProductFV
            view.lblKey.attributedText = "app_total".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
//            let totalAmount = sectionVm.priceDetails?.filter({ $0.key == "Sub Total"})
//            if totalAmount?.count ?? 0 > 0{
                view.lblValue.attributedText = (self.viewModel.pickorderReviewDetails?.netPayable?.value ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor).setAlign(align: .right)
 //           }
            view.viewBack.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
            view.viewBack.layer.cornerRadius = 10
            return view
            
        default:
            return nil
        }
    }
    
    
}

//MARK:- Tableview DataSource Methods

extension PickupOrderReviewViewController: UITableViewDataSource {
    
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.pickupOrderReviewSectionVm.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let sectionVm = viewModel.pickupOrderReviewSectionVm[section]
        switch sectionVm.sectionType {
            
        case .products:
            return sectionVm.products?.count ?? 0
        case .shippingAddress:
            return 1
        case .payment:
            return 1
        case .priceDetailsList:
            return sectionVm.priceDetails?.count ?? 0
        }
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let sectionVm = viewModel.pickupOrderReviewSectionVm[section]
       
        switch sectionVm.sectionType {
            
        case .products:
            return nil
        case .shippingAddress:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentSummaryHeaderViewCell") as! PaymentSummaryHeaderViewCell
            cell.containerView.backgroundColor = .clear
            cell.addNewCardBtn.isHidden = true
            cell.hedareLabel.text = "app_billing_details".localized
            return cell
        case .payment:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentSummaryHeaderViewCell") as! PaymentSummaryHeaderViewCell
            cell.containerView.backgroundColor = .clear
            cell.addNewCardBtn.isHidden = true
            cell.hedareLabel.text = "app_payment".localized
            return cell
        case .priceDetailsList:
            let view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "PriceDetailProductHV")as!PriceDetailProductHV
            view.lblTitle.attributedText = "app_order_details".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
            view.viewBack.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
            view.viewBack.layer.cornerRadius = 10
            return view
        }
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let sectionVm = viewModel.pickupOrderReviewSectionVm[indexPath.section]
        
        switch sectionVm.sectionType {
            
        case .products:
            let cell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewListingTableViewCell", for: indexPath) as! OrderReviewListingTableViewCell
            cell.isTypePickup = true
            guard let cartItemVm = sectionVm.products?[indexPath.row] else { return UITableViewCell() }
            
            cell.isReloadtableview = { isReload in
               tableView.reloadData()
            }
            
            cell.setupView(cartModel: cartItemVm)
            cell.selectionStyle = .none
            cell.updateRowHeight = { [unowned self] rowHeight in
                UIView.setAnimationsEnabled(false)
                self.tableView.beginUpdates()
                self.tableView.endUpdates()
                UIView.setAnimationsEnabled(true)
                self.tableView.layoutSubviews()
                self.tableView.layoutIfNeeded()
            }
            cell.isReloadtableview = { [unowned self] isReload in
                if isReload{
                    //sectionVm.products?[indexPath.row].pickupInfo.isExandable?.toggle()
                    self.tableView.beginUpdates()
                    self.tableView.endUpdates()
                    self.tableView.layoutSubviews()
                    self.tableView.layoutIfNeeded()
                }
            }
            return cell
       
        case .shippingAddress:
            let shippingAddressCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewAddressTableViewCell", for: indexPath) as! OrderReviewAddressTableViewCell
            shippingAddressCell.setupAddresview(addressVm: sectionVm.shippingAddres)
            shippingAddressCell.selectionStyle = .none
            shippingAddressCell.layOutHeightHeader.constant = 45
            shippingAddressCell.viewHeader.isHidden = false
            shippingAddressCell.lblHeader.text = "app_billing_details".localized
            return shippingAddressCell
        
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
                return cell
            } else {
                let paymentCell = tableView.dequeueReusableCell(withIdentifier: "UsingPaymentMethodTableViewCell", for: indexPath) as! UsingPaymentMethodTableViewCell
                guard let netAmount = viewModel.pickorderReviewDetails?.orderNetAmount?.toDouble else { return UITableViewCell() }
                paymentCell.setupSeletedPaymentDetailsView(paymentVm: seletedPaymentVm, netAmount: netAmount, paymentGatewayCharges: viewModel.pickorderReviewDetails?.cartSummary?.orderPaymentGatewayCharges ?? "", currcencySymbol: viewModel.pickorderReviewDetails?.currencySymbol ?? "")
                paymentCell.selectionStyle = .none
                paymentCell.layOutHeightHeader.constant = 45
                paymentCell.viewHeader.isHidden = false
                paymentCell.lblHeader.text = "app_payment".localized
                return paymentCell
            }
        
        case .priceDetailsList:
            let pricListingCell = tableView.dequeueReusableCell(withIdentifier: "PriceDetailsTableViewCell", for: indexPath) as! PriceDetailsTableViewCell
            let priceCellVm = sectionVm.priceDetails?[indexPath.row]
            pricListingCell.setupPriceDetailsView(priceCellVm: priceCellVm)
            pricListingCell.selectionStyle = .none
            viewDetailIndexPath = indexPath
            return pricListingCell
        }
    }
    
    
}


//MARK:- View Model Delegate Methods

extension PickupOrderReviewViewController: CartReviewViewModelDelegate {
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
            self.navigationController?.pushViewController(paymentDoneVC, animated: true)
        }
        
        
    }
    
    func noCostOrderReviewCheckout(_viewModel: CartReviewViewModel, orderPlaceSucessfully message: String) {
        Utils.hideLoading()
        openOrderSucessFailurePage(type: .orderPlaceSucessfully)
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
         //bottomView.btnPayAmount.setTitle("\("app_pay_amount".localized)(\( self.viewModel.pickorderReviewDetails?.netPayable?.value ?? ""))", for: .normal)
        self.setupBottomView(amount: self.viewModel.pickorderReviewDetails?.netPayable?.value ?? "", buttonTitle: "app_pay_amount")
        Utils.hideLoading()
        tableView.reloadData()
    }
    
    func fetchShippingCartReviewList(_viewModel: CartReviewViewModel, didfetchShippingReviewListSucessfully message: String) {
        print("")
    }
    
    func fetchCartReview(_viewModel: CartReviewViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription )
    }
    
    
}



//MARK:- Stripe Payment API for 3D Secure


extension PickupOrderReviewViewController {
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
            case .failed:
                Utils.hideLoading(forTargetVC: self)
                self.openOrderSucessFailurePage(type: .paymnetfailure)
                print("payment Failes")
            @unknown default:
                Utils.hideLoading(forTargetVC: self)
                break
            }
        }
    }
    
}

extension PickupOrderReviewViewController: STPAuthenticationContext {
    func authenticationPresentingViewController() -> UIViewController {
        return self
    }
}

extension PickupOrderReviewViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
extension PickupOrderReviewViewController: PriceDetailBottomViewDelegate {
    func didScrollToViewDetail() {
        scrollToViewDetail()
    }
    
    func didTapOnProceedButton() {
        if isProductAmountZero {
            viewModel.noCostChargeCheckout(orderId: orderID)
        } else {
            if seletdCardVm?.cardId != nil {
                viewModel.stripeConnectChargePayment(orderId: orderID, cardId: seletdCardVm?.cardId ?? "")
            } else {
                guard let netAmount = viewModel.pickorderReviewDetails?.orderNetAmount?.toDouble else { return }
                var paymnetIntent = ""
                if seletedPluginVm?.pluginId != nil {
                    paymnetIntent = seletedPluginVm?.pluginId ?? ""
                }
                viewModel.confirmOrderCheckout(netAmount: netAmount, walletBalance: walletMoney, orderType: orderType, orderId: orderID, paymentMethodId: paymnetIntent, isUseWallet: isWalletSeleted ? "1": "0")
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
