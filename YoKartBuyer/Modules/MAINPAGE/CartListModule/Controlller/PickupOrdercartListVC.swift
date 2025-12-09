//
//  PickupOrdercartListVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/29/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import CarbonKit

protocol UpdateBagItemCount:AnyObject{
    func didUpdateBagItem(bagItem:String)
}
class PickupOrdercartListVC: BaseVC {
   
    @IBOutlet weak var lblAmount: UILabel!
    @IBOutlet weak var lblViewDetail: UILabel!
    @IBOutlet weak var tableView: UITableView!
   // @IBOutlet weak var payAmountBottomView: CustomButton!
    @IBOutlet weak var bottomViewHeightAnchor: NSLayoutConstraint!
    //@IBOutlet weak var viewBottom: UIView!
    @IBOutlet weak var cartEmptylbl: UILabel!
    @IBOutlet weak var continoueBtn: MSBButton!
    @IBOutlet weak var emptyView: UIView!
    @IBOutlet weak var priceDetailBottomView: PriceDetailBottomView!
    @IBOutlet weak var bottomConstraint: NSLayoutConstraint!
    
    //MARK:- Variables
    var preorderType:Int?
    var string =  ""
    var carbonTabSwipeNavigation: CarbonTabSwipeNavigation?
    weak var updateMainCartUIDelegate:UpdateMainCartUIDelegate?
    private lazy var viewModel: CartListViewModel = { [unowned self] in
        return CartListViewModel(withDelegate: self)
        }()
    var viewDetailIndexPath:IndexPath?
    var selectedPreOrder:SelectOptionsType?
    weak var updateBagItemCount:UpdateBagItemCount?
    var bottomConstant = 0.0
    var isUseWalletMoney: Bool = false
    var creditCardFormVM = CreditCardFormModel()
    var cardIndexToRemove = 0
    var messagesDataDict : [String:String] = [:]


    //MARK:- ViewController Methods
    override func viewDidLoad() {
        super.viewDidLoad()
//        self.navigationController?.isToolbarHidden = false
//        self.navigationController?.setToolbarHidden(false, animated: false)
//        self.tabBarController?.tabBar.isHidden = false
        self.emptyView.backgroundColor = .lightGrayColor
        self.tableView.estimatedSectionFooterHeight = 0.0
        self.tableView.estimatedSectionHeaderHeight = 0.0
        self.tableView.sectionFooterHeight = 0.0
        self.tableView.sectionHeaderHeight = 0.0
        self.bottomConstraint.constant = bottomConstant
        if #available(iOS 15.0, *) {
            self.tableView.sectionHeaderTopPadding = 0.0
        } else {
            // Fallback on earlier versions
        }
        _setUpcartEmptyView()
        _registertableViewCell()
       
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        apiCalls()
        print("String --------->>\(string)")
    }
    
    //MARK:- API Call
    func apiCalls() {
        
    preorderType = selectedPreOrder?.type ?? SelectOptionsType.CommingSoonProduct.type
        if let preorderType = selectedPreOrder?.type {
            viewModel.fetchCartListing(type: 1, product: preorderType)
        } else {
            viewModel.fetchCartListing(type: 1, product: 0)
        }
        //  viewModel.fetchCartListing(type: 1, product: preorderType)
        //  viewModel.fetchCartListing(type: 1, product: 4)
    }
    
    @IBAction func continoueBtnPress(_ sender: Any) {
        viewModel.cartSectionVms.removeAll()
        tableView.reloadData()
        DispatchQueue.main.async {
            if let appDelegate = UIApplication.shared.delegate as?AppDelegate{
                appDelegate.setMainRootView()
            }
        }
    }
    
    //MARK:- SETUPVIEW
//    func setupViewDetail(){
//        let amount = viewModel.cartItemsDetailsVM?.netPayable?.value
//        self.lblViewDetail.attributedText = "app_view_detail".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 11.0)!).addForgroundColor(.buttonbagroundColor)
//
//        self.lblAmount.attributedText = "\(amount ?? "")".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
//        self.lblViewDetail.isUserInteractionEnabled = true
//        self.lblViewDetail.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.didTapOnViewDetail(tapGesture:))))
//    }
    func setupBottomView(amount: String, buttonTitle: String){
        self.priceDetailBottomView.delegate = self
        self.priceDetailBottomView.setupViewDetail(amount: amount, buttonTitle: buttonTitle)
    }
    @objc func didTapOnViewDetail(tapGesture:UITapGestureRecognizer){
        self.scrollToViewDetail()
    }
//    func scrollToViewDetail(){
//        DispatchQueue.main.async {
//            let indexPath = IndexPath(row: 0, section: 4)
//            self.tableView.scrollToRow(at: self.viewDetailIndexPath ?? indexPath, at: .middle, animated: true)
//        }
//    }
    private func setupBottomView() {
        let avliableProducts = viewModel.cartSectionVms.first(where: {$0.type == .avilable})
        if avliableProducts == nil {
            priceDetailBottomView.isHidden = true
            bottomViewHeightAnchor.constant = 0
            Utils.hideLoading()
            tableView.reloadData()
        } else {
            if avliableProducts?.cellViewModels?.count == 0 {
                priceDetailBottomView.isHidden = true
                bottomViewHeightAnchor.constant = 0
            } else {
                _setupCustomView()
                priceDetailBottomView.isHidden = /*false*/ true
//                bottomViewHeightAnchor.constant = 100
                bottomViewHeightAnchor.constant = 0
            }
            Utils.hideLoading()
            tableView.reloadData()
        }
    }
    
    private func _setupView() {
        _setupCustomView()
       
        guard let avliable = viewModel.cartSectionVms.first(where: {$0.type == .avilable}) else { return }
        
        if avliable.cellViewModels?.count != 0 {
            priceDetailBottomView.isHidden = /*false*/ true
//            bottomViewHeightAnchor.constant = 100
            bottomViewHeightAnchor.constant = 0
        } else {
            priceDetailBottomView.isHidden = true
            bottomViewHeightAnchor.constant = 0
            viewModel.fetchCartListing(type: DeliveryOptionsType.shipping.type, product: SelectOptionsType.CommingSoonProduct.type)
        }
    }
      
    
    private func _setUpcartEmptyView(){
        cartEmptylbl.attributedText = "app_your_cart_is_empty".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansExtraBold, size: 16.0)!)
        continoueBtn.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
//        continoueBtn.setTitle("app_shop_now".localized, for: .normal)
        continoueBtn.setTitle("When you add products, they’ll appear here.", for: .normal)
        continoueBtn.isHidden = true
        continoueBtn.setTitleColor(UIColor.darkGray, for: .normal)
//        continoueBtn.backgroundColor = UIColor.buttonbagroundColor
        continoueBtn.backgroundColor = UIColor.clear
    }
    
   private func _setupCustomView() {
//        let amount = viewModel.cartItemsDetailsVM?.netPayable?.value
//       payAmountBottomView.btnPayAmount.setTitle("\("app_proceed_to_payment".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor))", for: .normal)
//
//        payAmountBottomView.btnPayAmount.addTarget(self, action: #selector(payAmtBtnPress), for: .touchUpInside)
       self.setupBottomView(amount: viewModel.cartItemsDetailsVM?.netPayable?.value ?? "", buttonTitle: "app_proceed_to_checkout")
       //self.setupViewDetail()
    }
    
    @objc func payAmtBtnPress(_sender: UIButton) {
        
        if UserDeafultData.loginToken != nil {
            let avliableProduct = viewModel.cartSectionVms.first(where: {$0.type == .avilable})
            
            if let avliableCartProduct = avliableProduct?.cellViewModels , avliableCartProduct.count != 0 {
                let physicalProducts = avliableCartProduct.first(where:  { $0.isPhysicalProduct == "1" })
                
                if physicalProducts?.isPhysicalProduct != nil {
                    openAddressListPage(isBillingAddress: true)
                  // openPickupOrderPage()
                } else {
                    self.showAlert(message: "app_items_are_not_available_for_pickup".localized)
                    return
                }
            } else {
                self.showAlert(message: "app_items_are_not_available_for_pickup_ship_entire_order".localized)
            }
        } else {
            openLoginPage()
        }
        
    }
    
    func openLoginPage() {
        let storyboard = AppStoryboard.UserAuthentication.instance
        let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
        loginVC.hidesBottomBarWhenPushed = true
        loginVC.isComingfromCatPage = true
        let navigationVC = UINavigationController(rootViewController: loginVC)
        navigationVC.navigationBar.isHidden = true
        self.present(navigationVC, animated: true)
    }
    
    
    func openAddressListPage(isBillingAddress: Bool) {
        let storyboard = AppStoryboard.ShippingAddress.instance
        let userAddressListVC = storyboard.instantiateViewController(withIdentifier: "UserAddressListVC") as! UserAddressListVC
        userAddressListVC.type = .isComingFromcartMode
        userAddressListVC.isComingFromPickup = true
        userAddressListVC.isBillingAddress = isBillingAddress
        userAddressListVC.netAmount = viewModel.cartItemsDetailsVM?.netPayable
        userAddressListVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(userAddressListVC, animated: true)
        
    }
    
    
    
    
    
    //MARK:- RegisterTableviewCells
    private func _registertableViewCell() {
        tableView.register(UINib.init(nibName: "CartListTableViewCell", bundle: nil), forCellReuseIdentifier: "CartListTableViewCell")
        tableView.register(UINib.init(nibName: "SaveForLaterHeaderTableViewCell", bundle: nil), forCellReuseIdentifier: "SaveForLaterHeaderTableViewCell")
        tableView.register(UINib.init(nibName: "PriceInfoTableViewCell", bundle: nil), forCellReuseIdentifier: "PriceInfoTableViewCell")
        tableView.register(UINib.init(nibName: "PromoCodeTableViewCell", bundle: nil), forCellReuseIdentifier: "PromoCodeTableViewCell")
        tableView.register(UINib.init(nibName: "PriceDetailsTableViewCell", bundle: nil), forCellReuseIdentifier: "PriceDetailsTableViewCell")
        tableView.register(UINib.init(nibName: "CartEmptyTableViewCell", bundle: nil), forCellReuseIdentifier: "CartEmptyTableViewCell")
        tableView.register(UINib.init(nibName: "PlaceOrderButtonCell", bundle: nil), forCellReuseIdentifier: "PlaceOrderButtonCell")
        
        tableView.register(SaveLaterTableViewCell.nib, forCellReuseIdentifier: SaveLaterTableViewCell.identifier)
        tableView.register(PriceDetailWithHeaderFooterCell.nib, forCellReuseIdentifier: PriceDetailWithHeaderFooterCell.identifier)
    }
    
}


//MARK:- TableView Delegate Method

extension PickupOrdercartListVC: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        let sectionVMType = viewModel.cartSectionVms[indexPath.section].type
        switch sectionVMType {
            
        case .nonDeliverable:
            return UITableView.automaticDimension
        case .avilable:
            return UITableView.automaticDimension
        case .saveforLater:
            return UITableView.automaticDimension
        case .cartPrice:
            return 55
        case .addPromoCode:
             return UITableView.automaticDimension
        case .showSaveforLaterItems:
            return 60
        case .priceDetailsArray:
            return UITableView.automaticDimension
        case .emptyCartView:
            return 220
        case .address:
            return CGFloat.leastNonzeroMagnitude
        case .tax:
            return UITableView.automaticDimension
        case .shippingGuideLine:
            return .leastNonzeroMagnitude
        case .deliveryType:
            return .leastNonzeroMagnitude
        case .rewardsPoints:
            return UITableView.automaticDimension
        case .walletMoney:
            return UITableView.automaticDimension
        case .addCardForm:
            return 275
        case .saveCardList:
            return UITableView.automaticDimension
        case .activePlugins:
            if viewModel.cartSectionVms[indexPath.section].paymentGateways?.first?.tokens?.count ?? 0 > 0 {
                if viewModel.cartSectionVms[indexPath.section].paymentGateways?.first?.isSeletedPaymentMethod == true {
                    var totalHeight = CGFloat()
                    guard !(viewModel.cartSectionVms[indexPath.section].paymentGateways?.first?.tokens?.count == 1  && viewModel.cartSectionVms[indexPath.section].paymentGateways?.first?.tokens?.last?.cardNumber == "other") else {
                        return UITableView.automaticDimension
                    }
                    if viewModel.cartSectionVms[indexPath.section].paymentGateways?.first?.tokens?.last?.cardNumber == "other" {
                        totalHeight += 78.0 //for other card cell
                    }
                    return CGFloat(((viewModel.cartSectionVms[indexPath.section].paymentGateways?.first?.tokens?.count ?? 0) - 1) * 115) + totalHeight + CGFloat(54) + CGFloat(15) //102 for card cell, 54 for credit/debit card header , 15 for bottom space
                }
                else {
                    return UITableView.automaticDimension
                }
            }
            else {
                return UITableView.automaticDimension
            }
        case .loader:
            return .leastNonzeroMagnitude
        case .placeOrderButton:
            return 100
        }
        
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        let sectionVMType = viewModel.cartSectionVms[section].type
        
        if sectionVMType == .saveforLater {
            return 50
        } else {
            return 0
        }
    }
    
}

//MARK:- TableView DataSource Method

extension PickupOrdercartListVC: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.cartSectionVms.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        let sectionVm = viewModel.cartSectionVms[section]
        
        switch sectionVm.type {
            
        case .nonDeliverable:
            if sectionVm.cellViewModels?.count != 0 {
                return 1
            } else {
                return 0
            }
        case .avilable:
            return 1
        case .saveforLater:
            return 1
        case .cartPrice:
            return 1
        case .addPromoCode:
            let avliableProducts = viewModel.cartSectionVms.first(where: {$0.type == .avilable})?.cellViewModels
            return avliableProducts?.count == 0 ? 0 : 1
        
        case .showSaveforLaterItems:
            let avliableProducts = viewModel.cartSectionVms.first(where: {$0.type == .avilable})?.cellViewModels ?? []
            let notAvliableProducts = viewModel.cartSectionVms.first(where: {$0.type == .nonDeliverable})?.cellViewModels ?? []
          
            if avliableProducts.count == 0 && notAvliableProducts.count == 0 {
                return 0
            } else {
                return 1
            }
       
        case .priceDetailsArray:
            return viewModel.cartSectionVms[section].priceDetails?.count ?? 0
//            let avliableProducts = viewModel.cartSectionVms.first(where: {$0.type == .avilable})?.cellViewModels
//            return avliableProducts?.count == 0 ? 0 :  1//viewModel.cartItemsDetailsVM?.priceDetail?.count ?? 0
        case .emptyCartView:
            return 1
        case .address:
            return 0
        case .tax:
            return 1
        case .shippingGuideLine:
            return 0
        case .deliveryType:
            return 0
        case .rewardsPoints:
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
        case .loader:
            return 0
        case .placeOrderButton:
            return 1
        }
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SaveForLaterHeaderTableViewCell") as! SaveForLaterHeaderTableViewCell
         let sectionVMType = viewModel.cartSectionVms[section]
        
        switch sectionVMType.type {

        case .saveforLater:
            cell.setupView(cellTYpe: .saveforLaterItems, count: sectionVMType.cellViewModels?.count ?? 0)
            return cell.contentView
        default:
            return nil
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let sectionItemVM = viewModel.cartSectionVms[indexPath.section]
        let sectionVMType = sectionItemVM.type
        
        switch sectionVMType {
            
        case .nonDeliverable:
            let cell = tableView.dequeueReusableCell(withIdentifier: "CartListTableViewCell", for: indexPath) as! CartListTableViewCell
            cell.notAvliableItemDelegate = self
            cell.avliableItemDelegate = self
            cell.deleteProductsCartDelegate = self
            cell.optionsType = .forPickupOnly
       //     cell.setupTableviewData(cellType: .nonDeliverable, cartItemCellVM: sectionItemVM.cellViewModels ?? [], type: DeliveryOptionsType.pickup, product: SelectOptionsType.GeneralProduct)
            cell.setupTableviewData(cellType: .nonDeliverable, cartItemCellVM: sectionItemVM.cellViewModels ?? [], type: DeliveryOptionsType.pickup, product: preorderType ?? 0)
            cell.selectionStyle = .none
            cell.updateRowHeight = { [unowned self] rowHeight in
                UIView.setAnimationsEnabled(false)
                self.tableView.beginUpdates()
                self.tableView.endUpdates()
                UIView.setAnimationsEnabled(true)
            }
            return cell
            
        case .avilable:
            let cell = tableView.dequeueReusableCell(withIdentifier: "CartListTableViewCell", for: indexPath) as! CartListTableViewCell
            cell.avliableItemDelegate = self
            cell.optionsType = .forPickupOnly
            cell.deleteProductsCartDelegate = self
            //cell.setupTableviewData(cellType: .avilable, cartItemCellVM: sectionItemVM.cellViewModels ?? [], type: DeliveryOptionsType.pickup, product: SelectOptionsType.GeneralProduct)
            cell.setupTableviewData(cellType: .avilable, cartItemCellVM: sectionItemVM.cellViewModels ?? [], type: DeliveryOptionsType.pickup, product: preorderType ?? 0)
            cell.selectionStyle = .none
            cell.updateRowHeight = { [unowned self] rowHeight in
                UIView.setAnimationsEnabled(false)
                self.tableView.beginUpdates()
                self.tableView.endUpdates()
                UIView.setAnimationsEnabled(true)
            }
            return cell
            
        case .saveforLater:
            let cell = tableView.dequeueReusableCell(withIdentifier: SaveLaterTableViewCell.identifier, for: indexPath) as! SaveLaterTableViewCell
            cell.avliableItemDelegate = self
            cell.optionsType = .forPickupOnly
            cell.deleteProductsCartDelegate = self
            cell.setupTableviewData(cellType: .saveforLater, cartItemCellVM: sectionItemVM.cellViewModels ?? [], type: DeliveryOptionsType.pickup, prodct: preorderType ?? 0)
            cell.selectionStyle = .none
            cell.updateRowHeight = { [unowned self] rowHeight in
                UIView.setAnimationsEnabled(false)
                self.tableView.beginUpdates()
                self.tableView.endUpdates()
                UIView.setAnimationsEnabled(true)
            }
            return cell
//            let cell = tableView.dequeueReusableCell(withIdentifier: "CartListTableViewCell", for: indexPath) as! CartListTableViewCell
//            cell.avliableItemDelegate = self
//            cell.optionsType = .forPickupOnly
//            cell.deleteProductsCartDelegate = self
//            cell.setupTableviewData(cellType: .saveforLater, cartItemCellVM: sectionItemVM.cellViewModels ?? [], type: DeliveryOptionsType.pickup)
//
//            cell.selectionStyle = .none
//            return cell
        case .cartPrice:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PriceInfoTableViewCell", for: indexPath) as! PriceInfoTableViewCell
            cell.selectionStyle = .none
            return cell
        case .addPromoCode:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PromoCodeTableViewCell", for: indexPath) as! PromoCodeTableViewCell
            cell.removeBtn.tag = indexPath.row
            cell.isRemovePromoCode = { isRemove in
                Utils.showListingLoading(forTargetVC: self)
                self.viewModel.removePromoCode(fulfilmentType: DeliveryOptionsType.pickup.type)
            }
            cell.setupView(coupons: sectionItemVM)
            cell.selectionStyle = .none
            return cell
        case .showSaveforLaterItems:
            let cell = tableView.dequeueReusableCell(withIdentifier: "SaveForLaterHeaderTableViewCell") as! SaveForLaterHeaderTableViewCell
            let avliableProducts = viewModel.cartSectionVms.first(where: {$0.type == .saveforLater})?.cellViewModels ?? []
            cell.setupView(cellTYpe: .saveForLaterHeader, count: avliableProducts.count)
            cell.selectionStyle = .none
            //cell.contentView.backgroundColor = .clear
            return cell
            
        case .priceDetailsArray:
            guard let priceCellVM = sectionItemVM.priceDetails else { return UITableViewCell()}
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
//            let cell = tableView.dequeueReusableCell(withIdentifier: "PriceDetailsTableViewCell") as! PriceDetailsTableViewCell
//            let priceDetails = viewModel.cartItemsDetailsVM?.priceDetail?[indexPath.row]
//            cell.setupView(priceCellVM: priceDetails)
//            return cell
        
        case .emptyCartView:
            let cell = tableView.dequeueReusableCell(withIdentifier: "CartEmptyTableViewCell") as! CartEmptyTableViewCell
            cell.selectionStyle = .none
            return cell
            
        case .address:
            return UITableViewCell()
        case .tax:
            let cell = tableView.dequeueReusableCell(withIdentifier: "SaveForLaterHeaderTableViewCell") as! SaveForLaterHeaderTableViewCell
            cell.setupView(type: .tax)
            return cell

        case .shippingGuideLine:
            return UITableViewCell()
        case .deliveryType:
            return UITableViewCell()
        case .rewardsPoints:
            let reawrdsPointCell = tableView.dequeueReusableCell(withIdentifier: "RewardPointsCell", for: indexPath) as! RewardPointsCell
            reawrdsPointCell.setupViewRewardsPoint(rewardsPoints: sectionItemVM.rewardsPoint)
            
            reawrdsPointCell.isAddRewardPoint = { points in
                let isPayFromwallet = self.isUseWalletMoney ? 1 : 0
                Utils.showLoading(forTargetVC: self)
                self.viewModel.applyRewardPoint(point: points, orderId: self.viewModel.controller.paymentSummaryDetails?.orderId ?? "", isPayFromWallet: isPayFromwallet)
            }
            
            reawrdsPointCell.isRemoveRewardPoint = { isRemove in
                self.viewModel.removeRewardPoint()
            }
            reawrdsPointCell.selectionStyle = .none
            return reawrdsPointCell

        case .walletMoney:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentWalletCell", for: indexPath) as? PaymentWalletCell else { return UITableViewCell() }
            cell.setupView(wallet: sectionItemVM.wallet, currency: viewModel.controller.paymentSummaryDetails?.currencySymbol ?? "$")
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
            cell.setupCardView(cellVm: sectionItemVM.saveCard?[indexPath.row])
            cell.selectionStyle = .none
            return cell

        case .activePlugins:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentMethodCell", for: indexPath) as? PaymentMethodCell else { return UITableViewCell() }
            cell.lblPaymentType.isHidden = false
            let isSelectedCardPayment = sectionItemVM.paymentGateways?[indexPath.row].isSeletedPaymentMethod
            cell.cardView.layer.maskedCorners = isSelectedCardPayment ?? false ? [] : [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
            cell.cardView.layer.cornerRadius = isSelectedCardPayment ?? false ? 0 : 10
            cell.reloadTable = { index in
                for (i,_) in (sectionItemVM.paymentGateways?[indexPath.row].tokens ?? []).enumerated() {
                    sectionItemVM.paymentGateways?[indexPath.row].tokens?[i].isSeletedPaymentMethod = false
                }
                sectionItemVM.paymentGateways?[indexPath.row].tokens?[index].isSeletedPaymentMethod = true
                self.tableView.reloadData()
            }
            cell.cardToken = sectionItemVM.paymentGateways?[indexPath.row].tokens
            let image = (sectionItemVM.paymentGateways?[indexPath.row].isSeletedPaymentMethod ?? false) ? UIImage(named: "radio_click") : UIImage(named: "radio_unclick")
            let color = (sectionItemVM.paymentGateways?[indexPath.row].isSeletedPaymentMethod ?? false) ? UIColor.radioSelect: UIColor.radioUnSelect
            cell.btnSelectedOption.setImage(image, for: .normal)
            cell.btnSelectedOption.tintColor = color
            cell.lblPaymentType.text = sectionItemVM.paymentGateways?[indexPath.row].pluginName
            if let urlStr = sectionItemVM.paymentGateways?[indexPath.row].pluginImage{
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
        case .loader:
            return UITableViewCell()
        case .placeOrderButton:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PlaceOrderButtonCell", for: indexPath) as! PlaceOrderButtonCell
            cell.priceDetailBottomView.setupViewDetail(amount: self.viewModel.controller.paymentSummaryDetails?.netPayable?.value ?? "", buttonTitle: "app_place_order".localized)
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let sectionItemVM = viewModel.cartSectionVms[indexPath.section].type
        
        switch sectionItemVM {
            
        case .nonDeliverable:
            break
        case .avilable:
            break
        case .saveforLater:
            break
        case .cartPrice:
            break
        case .addPromoCode:
            let storyboard = AppStoryboard.OrderReview.instance
            let popVc = storyboard.instantiateViewController(withIdentifier: "SelectCouponViewController") as!  SelectCouponViewController
            popVc.modalPresentationStyle = .overFullScreen
            popVc.delegate = self
            self.navigationController?.present(popVc, animated: true, completion: nil)
        case .showSaveforLaterItems:
            self.scrollToBottom()
        case .priceDetailsArray:
            break
        case .emptyCartView:
            break
        case .address:
            break
        case .tax:
            break
        case .shippingGuideLine:
            break
        case .deliveryType:
            break
        case .rewardsPoints:
            break
        case .walletMoney:
            if viewModel.cartSectionVms[indexPath.section].wallet?.isUseWalletBalnce ?? false {
                viewModel.fetchPaymentSummary(isWallet: 0, orderId: viewModel.controller.paymentSummaryDetails?.orderId ?? "", messagesDict: self.messagesDataDict)
            } else {
                viewModel.fetchPaymentSummary(isWallet: 1, orderId: viewModel.controller.paymentSummaryDetails?.orderId ?? "", messagesDict: self.messagesDataDict)
            }
            viewModel.cartSectionVms[indexPath.section].wallet?.isUseWalletBalnce.toggle()

        case .addCardForm:
            break
        case .saveCardList:
            if  let index = viewModel.cartSectionVms[indexPath.section].saveCard?.enumerated().first(where: {$0.element.isCardSeleted == true}) {
                viewModel.cartSectionVms[indexPath.section].saveCard?[index.offset].isCardSeleted.toggle()
                let indexPath = IndexPath(item: index.offset, section: indexPath.section)
                tableView.reloadRows(at: [indexPath], with: .none)
            }
            viewModel.cartSectionVms[indexPath.section].saveCard?[indexPath.row].isCardSeleted.toggle()
            let indexPath = IndexPath(item: indexPath.row, section: indexPath.section)
            tableView.reloadRows(at: [indexPath], with: .none)
            

        case .activePlugins:
            print("Selet")
            let sectionVm = viewModel.cartSectionVms[indexPath.section]
            if sectionVm.paymentGateways?[indexPath.row].plugin_code == "CashOnDelivery"{
                if (viewModel.controller.paymentSummaryDetails?.cartSummary?.isCodValidForNetAmt ?? "") == "0"{
                    // Create new Alert
                    let message = "app_cod_error".localized
                    var combinedMessage = ""
                    let splitedMessage = message.components(separatedBy: "%s")
                    if splitedMessage.count>2{
                        combinedMessage = "\(splitedMessage[0])\(viewModel.controller.paymentSummaryDetails?.cartSummary?.min_cod_order_limit ?? "")\(splitedMessage[1])\(viewModel.controller.paymentSummaryDetails?.cartSummary?.max_cod_order_limit ?? "")"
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
        case .loader:
            break
        case .placeOrderButton:
            break
        }
    }
    func scrollToBottom(){
        DispatchQueue.main.async {
            let indexPath = IndexPath(row: 0, section: (self.viewModel.cartSectionVms.count - 1))
            self.tableView.scrollToRow(at: indexPath, at: .bottom, animated: true)
        }
    }
    
}


//MARK:- ViewModel Delegate Methods

extension PickupOrdercartListVC: CartListViewModelDelegate {
    func updateQuantity(_manager: CartListViewModel, didUpdateCartQty qty: String, didGetError error: YKApiError) {
        print(error.localizedDescription)
    }
        
    func shippingList(_manager: CartListViewModel, didgetShippingSummarySucessfully message: String) {
        //
    }
    
    func shippingList(_manager: CartListViewModel, didGetError error: YKApiError) {
        self.showToast(withMessage: error.localizedDescription)
        tableView.reloadData()
    }
    
    func removeCard(success: Bool, repsonseMsg: String) {
        if success {
            if let (section,activePlugin) = viewModel.cartSectionVms.enumerated().first(where: { $1.type == .activePlugins }) {
                if let cell = tableView.cellForRow(at: IndexPath(item: 0, section: section)) as? PaymentMethodCell{
                    viewModel.cartSectionVms[section].paymentGateways?.first?.tokens?.remove(at: self.cardIndexToRemove)
                    self.tableView.reloadData()
                }
            }
        }
        else {
            self.showToast(withMessage: repsonseMsg)
        }
    }
    
    func fetchPaymentSummary(_viewModel: CartListViewModel, didFetchPaymentSummarySucessFully message: String) {
        print("completed all api: \(message)")
    }
    
    func fetchPaymentSummary(_viewModel: CartListViewModel, didGetError error: YKApiError) {
        print("ERROR in api: \(error.localizedDescription)")

    }

    
    func applyOrRemoveWalletMoney(isWallet: Int) {
        if isWallet == 1 {
            guard let netAmount = viewModel.controller.paymentSummaryDetails?.orderNetAmount?.toDouble else { return }
            let walletMoney = viewModel.controller.paymentSummaryDetails?.userWalletBalance?.toDouble ?? 0.0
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

    func fetchCartCouponListing(_viewModel: CartListViewModel, didGetError error: YKApiError) {
       
        DispatchQueue.main.asyncAfter(deadline: .now()+0.1){
            self.apiCalls()
            Utils.hideListingLoading(forTargetVC: self)
            Utils.hideLoading()
            self.showAlertMessage(title: "Message", message: error.localizedDescription)
        }
        
    }
    
    func deleteItemNotAvailable(_viewModel: CartListViewModel, deleteItemNotAvailableSuccesfully message: String) {
        Utils.hideLoading()
          apiCalls()
    }
    
    
    func moveToWishlist(_viewModel: CartListViewModel, moveItemToWishlistSuccesfully message: String) {
        Utils.hideLoading()
        guard let cartVM = viewModel.controller.cartListingDetails?.products else { return }
        if cartVM.available?.count == 0 && cartVM.notAvailable?.count == 0  && cartVM.saveForLater?.count == 0 {
            emptyView.isHidden = false
        } else {
            Utils.hideLoading()
            emptyView.isHidden = true
        }
        setupBottomView()
        self.showToast(withMessage: message)
    }

    
    func applyRemovePromoCode(_viewModel: CartListViewModel, message: String) {
        Utils.hideListingLoading(forTargetVC: self)
         setupBottomView()
         //self.tableView.reloadData()
        self.showToast(withMessage: message)
        DispatchQueue.main.async {
            self.apiCalls()
        }
    }
    
    func fetchCartListing(_viewModel: CartListViewModel, didfetchCartListingSuccesfully message: String) {
        Utils.hideListingLoading(forTargetVC: self)
        Utils.hideLoading()
        setupFreeDeliveryEligible(_viewModel: _viewModel)
        guard let cartVM = viewModel.controller.cartListingDetails?.products else { return }
        if cartVM.available?.count == 0 && cartVM.notAvailable?.count == 0  && cartVM.saveForLater?.count == 0 {
            emptyView.isHidden = false
        } else {
            Utils.hideLoading()
            emptyView.isHidden = true
        }
        setupBottomView()
        DispatchQueue.main.async {
            if cartVM.available?.count != 0 || cartVM.saveForLater?.count != 0 {
                //self.updateBagItemCount?.didUpdateBagItem(bagItem: "\(cartVM.available?.count ?? 0)")
                if CARTITEMCOUNT == "0"{
                    self.updateBagItemCount?.didUpdateBagItem(bagItem: "")
                }else{
                    self.updateBagItemCount?.didUpdateBagItem(bagItem: CARTITEMCOUNT)
                }
                
                NotificationCenter.default.post(name: NSNotification.Name("RefershcartCount"), object: nil)
            }

            self.tableView.reloadData()
            let physicalProductsAvailable = cartVM.available?.filter({ $0.is_physical_product == "1" })
            let physicalProductsForNotAvailable = cartVM.notAvailable?.filter({ $0.is_physical_product == "1" })
            if physicalProductsAvailable?.count == 0 && physicalProductsForNotAvailable?.count == 0{
                NotificationCenter.default.post(name: NSNotification.Name("tap_navigator"), object: nil,userInfo: ["data":DeliveryOptionsType.shipping])
                DispatchQueue.main.asyncAfter(deadline: .now()+0.1){
                    self.updateMainCartUIDelegate?.didHideHeader(isHidden: true)
                }
            }else{
                self.updateMainCartUIDelegate?.didHideHeader(isHidden: false)
            }
        }
        
    }
    
    func setupFreeDeliveryEligible(_viewModel: CartListViewModel) {
        if let parent = self.parent as?MainCartListViewController{
            if UserDeafultData.minimumOrderCartAmount == "0" {
                parent.freeDeliveryImg.isHidden = true
                parent.freeDeliveryLbl.isHidden = true
                parent.deliveryVanImg.isHidden = true
                parent.deliveryImgHeight.constant = 0
            }
            else if let freeDeliveryEligibleAmount = _viewModel.controller.cartListingDetails?.cartSummary?.isFreeShipping {
                let deliveryText = (UserDeafultData.currentLanguage?.language_code.lowercased() == "ar" ?  "توصيل مجاني على قيمة عربة التسوق التي تزيد عن $ المبلغ" : "Free delivery on cart value above $ amount").replacingOccurrences(of: "$", with: "\(viewModel.controller.cartListingDetails?.currencySymbol ?? "QR" )\(UserDeafultData.minimumOrderCartAmount ?? "")")

                parent.freeDeliveryLbl.attributedText = deliveryText.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBoldItalic, size: 12)!).addForgroundColor(.white)
                parent.deliveryImgHeight.constant = 30
                parent.freeDeliveryImg.isHidden = false
                parent.freeDeliveryLbl.isHidden = false
                parent.deliveryVanImg.isHidden = false
            }
            else {
                parent.freeDeliveryImg.isHidden = true
                parent.freeDeliveryLbl.isHidden = true
                parent.deliveryVanImg.isHidden = true
                parent.deliveryImgHeight.constant = 0
            }
        }
    }
    
    func fetchCartListing(_viewModel: CartListViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        Utils.hideListingLoading(forTargetVC: self)
        setupFreeDeliveryEligible(_viewModel: _viewModel)
        switch error {
            
        case .unauthorized:
            UserDeafultData.loginToken = nil
            prsentUserLoginPage()
        default:
            viewModel.cartSectionVms.removeAll()
            emptyView.isHidden = false
            //self.showToast(withMessage: error.localizedDescription)
        }
        self.updateMainCartUIDelegate?.didHideHeader(isHidden: true)
        self.updateBagItemCount?.didUpdateBagItem(bagItem: "")
        NotificationCenter.default.post(name: NSNotification.Name("RefershcartCount"), object: nil)
    }
    
    func updateCartListing(_viewModel: CartListViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        switch error {
        case .unauthorized:
            UserDeafultData.loginToken = nil
            prsentUserLoginPage()
        default:
            self.showToast(withMessage: error.localizedDescription)
        }
    }
}


//MARK:- Shipping Cart Item Delegate Methods

extension PickupOrdercartListVC: AvilableCartItemDelegate {
    func removeCartItemCell<T>(_class: T, didSelectItemCellVM item: CartProductCellVM?, type: CartUpdateType) where T : UITableViewCell {
        let key = item?.key ?? ""
        guard let selproductId = item?.selproductId else { return }
        
        switch type {
            
        case .movetoWishList:
            
            if UserDeafultData.loginToken != nil {
                
                if UserDeafultData.isWishlistEnable == "1" {
                    viewModel.moveCartItemtoWishList(selproductId: selproductId, rowAction: "1", cartItemModel: item, removeFromCart: 1, fulfilmentType: DeliveryOptionsType.shipping.type, product: preorderType ?? 0)
                } else {
                    viewModel.moveCartItemtoFav(selproductId: selproductId, rowAction: "1", product: preorderType ?? 0, cartItemModel: item, removeFromCart: 1, fulfilmentType: DeliveryOptionsType.shipping.type)
                }
            } else {
                self.openLoginPageAlert()
            }
         case .movetoCart:
            self.viewModel.controller.addtoCartModel.quanity = item?.miniumPurchaseQty?.toInt
            self.viewModel.controller.addtoCartModel.rowAction = 1
            self.viewModel.controller.addtoCartModel.selproductId = selproductId
            self.viewModel.controller.addtoCartModel.wishListId = item?.wishListId
            self.viewModel.itemMoveTocartFromSaveForLater(deliveryType: DeliveryOptionsType.pickup.type, product: preorderType ?? 0)
        case .delete:
            viewModel.removeItemFromCart(key: key, fulfilmentType: DeliveryOptionsType.pickup.type, product: preorderType ?? 0, cartItemModel: item)
        case .saveforLater:
            if UserDeafultData.loginToken != nil {
                viewModel.saveforLaterCartItem(selproductId: selproductId, fulfilmentType: DeliveryOptionsType.pickup.type, product: preorderType ?? 0, cartItemModel: item)
            } else {
                self.openLoginPageAlert()
            }
        case .removeItemtoSavefromLater:
            guard let wishListId = item?.wishListId else { return }
            viewModel.removeItemtoSaveforLater(selproductId: selproductId, fulfilmentType: DeliveryOptionsType.pickup.type, cartItemModel: item, rowAction: "0", wishListId: wishListId, product: preorderType ?? 0)
        case .addItemInCartFromSave4Later:
            break
        }
    }
    
//    func removeCartItemCell(_class: CartListTableViewCell, didSelectItemCellVM item: CartProductCellVM?, type: CartUpdateType) {
//        let key = item?.key ?? ""
//        guard let selproductId = item?.selproductId else { return }
//
//        switch type {
//
//        case .movetoWishList:
//
//            if UserDeafultData.loginToken != nil {
//
//                if UserDeafultData.isWishlistEnable == "1" {
//                    viewModel.moveCartItemtoWishList(selproductId: selproductId, rowAction: "1", cartItemModel: item, removeFromCart: 1, fulfilmentType: DeliveryOptionsType.shipping.type)
//                } else {
//                    viewModel.moveCartItemtoFav(selproductId: selproductId, rowAction: "1", cartItemModel: item, removeFromCart: 1, fulfilmentType: DeliveryOptionsType.shipping.type)
//                }
//            } else {
//                self.openLoginPageAlert()
//            }
//         case .movetoCart:
//            self.viewModel.controller.addtoCartModel.quanity = item?.miniumPurchaseQty?.toInt
//            self.viewModel.controller.addtoCartModel.rowAction = 1
//            self.viewModel.controller.addtoCartModel.selproductId = selproductId
//            self.viewModel.controller.addtoCartModel.wishListId = item?.wishListId
//            self.viewModel.itemMoveTocartFromSaveForLater(deliveryType: DeliveryOptionsType.shipping.type)
//        case .delete:
//            viewModel.removeItemFromCart(key: key, fulfilmentType: DeliveryOptionsType.pickup.type, cartItemModel: item)
//        case .saveforLater:
//            if UserDeafultData.loginToken != nil {
//                viewModel.saveforLaterCartItem(selproductId: selproductId, fulfilmentType: DeliveryOptionsType.pickup.type, cartItemModel: item)
//            } else {
//                self.openLoginPageAlert()
//            }
//        case .removeItemtoSavefromLater:
//            guard let wishListId = item?.wishListId else { return }
//            viewModel.removeItemtoSaveforLater(selproductId: selproductId, fulfilmentType: DeliveryOptionsType.pickup.type, cartItemModel: item, rowAction: "0", wishListId: wishListId)
//        case .addItemInCartFromSave4Later:
//            break
//        }
//    }
    
    private func openLoginPageAlert() {
        let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_login_required".localized, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
            self.presentLoginPage()
        }))
        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
        self.present(alert, animated: true)
    }
   
}


extension PickupOrdercartListVC: SelectCouponViewControllerDelegate {
    func applyCoupons(couponCode: String) {
        Utils.showListingLoading(forTargetVC: self)
        viewModel.applyPromoCode(fulfilmentType:DeliveryOptionsType.shipping.type, couponCode: couponCode)
    }
}

extension PickupOrdercartListVC: NotAvliableItemonCartDelegate {
    
    func refreshview() {
        self.carbonTabSwipeNavigation?.setCurrentTabIndex(0, withAnimation: true)
    }
    
    func notAvliableItem(_class: CartListTableViewCell, didSelectItemCellVM item: CartProductCellVM?, type: CartUpdateType) {
        
    }
}



extension PickupOrdercartListVC: DeleteProductsCartDelegate {
    
    func refreshviews() {
        let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_remove_items_not_available_for_pickup".localized, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
            self.viewModel.deleteItemsNotAvailble(type: 1)
        }))
        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
        self.present(alert, animated: true)
    }
}
extension PickupOrdercartListVC: PriceDetailBottomViewDelegate {
    func didScrollToViewDetail() {
        scrollToViewDetail()
    }
    
    func didTapOnProceedButton() {
        if UserDeafultData.loginToken != nil {
            let avliableProduct = viewModel.cartSectionVms.first(where: {$0.type == .avilable})
            
            if let avliableCartProduct = avliableProduct?.cellViewModels , avliableCartProduct.count != 0 {
                let physicalProducts = avliableCartProduct.first(where:  { $0.isPhysicalProduct == "1" })
                
                if physicalProducts?.isPhysicalProduct != nil {
                    openAddressListPage(isBillingAddress: true)
                  // openPickupOrderPage()
                } else {
                    self.showAlert(message: "app_items_are_not_available_for_pickup".localized)
                    return
                }
            } else {
                self.showAlert(message: "app_items_are_not_available_for_pickup_ship_entire_order".localized)
            }
        } else {
            openLoginPage()
        }
    }
    func scrollToViewDetail(){
        DispatchQueue.main.async {
            let indexPath = IndexPath(row: 0, section: 4)
            self.tableView.scrollToRow(at: self.viewDetailIndexPath ?? indexPath, at: .middle, animated: true)
        }
    }
}
