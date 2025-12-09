//
//  PlacedOrderReviewVC.swift
//  YoKartBuyer
//
//  Created by Mac on 11/20/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit


enum PlaceOrdertype {
    case orderPlaceSucessfully
    case paymnetfailure
    case pamentCancel
}


class PlacedOrderReviewVC: UIViewController {

    @IBOutlet weak var textViewOrderPlaced: UITextView!
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var continueBtn: UIButton!
    @IBOutlet private weak var confirmationImageView: UIImageView!
    @IBOutlet private weak var containerView: UIView!
    @IBOutlet private weak var descriptionLbl: UILabel!
    @IBOutlet private weak var titleMsge: UILabel!
    @IBOutlet weak var thankuLbl: UILabel!
    
    //MARK:- Variable
    
    private lazy var viewModel: PlaceOrderViewModel = { [unowned self] in
        return PlaceOrderViewModel(withDelegate: self)
    }()
    
    private lazy var postVm: PostVM = {
        return PostVM()
    }()
    
    //O1605951165
    
    var placeOrderType: PlaceOrdertype?
    var orderId = ""
    var isFromGift:Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        continueBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        continueBtn.backgroundColor = .buttonbagroundColor
        continueBtn.setTitleColor(.buttonTextColor, for: .normal)
        thankuLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 22.0)
        titleMsge.font = UIFont.appFont(.NunitoSansMedium, size: 14.0)
        descriptionLbl.font = UIFont.appFont(.NunitoSansMedium, size: 14.0)
        tableView.backgroundColor = .appBaggroundColor
        view.backgroundColor = .appBaggroundColor
        
        if !isFromGift{
            removeCartAPI()
            _registerTableViewCell()
            viewModel.fetchOrderReviewDetails(orderId: orderId)
        }else{
            self.setUpGiftSuccessScreen()
        }
    }
    
    
    
   override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    private func setUpGiftSuccessScreen(){
        let type = placeOrderType!
        containerView.backgroundColor = UIColor.clear
        textViewOrderPlaced.isEditable = false
        switch type {
        case .orderPlaceSucessfully:
            titleMsge.isHidden = true
            textViewOrderPlaced.isHidden = false
            thankuLbl.text = "app_thank_you".localized + "!"
//            let message = "app_your_order_has_been_placed".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14.0)!)
//            let replacedText = "%s"
//            let auderIdText = "#\(self.orderId )"
//            let auderId = "#\(self.orderId)".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14.0)!).addUnderline()
//            let range = message.mutableString.range(of: replacedText, options: .caseInsensitive)
//            if range.length > 0{
//                message.replaceCharacters(in: range, with: auderId)
//                let newRange = NSRange(location: range.lowerBound, length: auderIdText.count)
//                message.addAttribute(.link, value: "https://www.google.com", range: newRange)
//                
//            }else{
//                message.append(auderId)
//                let range = message.mutableString.range(of: auderIdText, options: .caseInsensitive)
//                message.addAttribute(.link, value: "https://www.google.com", range: range)
//                
//            }
            let auderId = "\("app_gift_card_has_been_purchased_successfully".localized)".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14.0)!).addUnderline()
            textViewOrderPlaced.attributedText = auderId//message
            //descriptionLbl.text = "app_we_have_sent_you_email_confirmation".localized
            confirmationImageView.image = UIImage(named: "order_placed")
            
        case .paymnetfailure:
            titleMsge.isHidden = false
            textViewOrderPlaced.isHidden = true
            thankuLbl.text = "app_sorry".localized + "!"
            titleMsge.text = "app_something_went_wrong".localized
            descriptionLbl.text =  "app_try_differnt_payment_method".localized
            confirmationImageView.image = UIImage(named: "order-not-placed")
        case .pamentCancel:
            titleMsge.isHidden = false
            textViewOrderPlaced.isHidden = true
            thankuLbl.text = "app_sorry".localized + "!"
            titleMsge.text = "app_something_went_wrong".localized
            descriptionLbl.text =  "app_try_differnt_payment_method".localized
            confirmationImageView.image = UIImage(named: "order-not-placed")
            
            
        }
        self.view.backgroundColor = .lightGrayColor
        self.tableView.backgroundColor = .clear
        self.tableView.estimatedSectionFooterHeight = 0.0
        self.tableView.estimatedSectionHeaderHeight = 0.0
        self.tableView.sectionFooterHeight = 0.0
        self.tableView.sectionHeaderHeight = 0.0
        if #available(iOS 15.0, *) {
            self.tableView.sectionHeaderTopPadding = 0
        } else {
            // Fallback on earlier versions
        }
    }
    private func _setupUI() {
        let type = placeOrderType!
        containerView.backgroundColor = UIColor.clear
        textViewOrderPlaced.isEditable = false
        switch type {
        case .orderPlaceSucessfully:
            titleMsge.isHidden = true
            textViewOrderPlaced.isHidden = false
            thankuLbl.text = "app_thank_you".localized + "!"
            let message = "app_your_order_has_been_placed".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14.0)!)
            let replacedText = "%s"
            let auderIdText = "#\(viewModel.orderDetailsVm?.orderDetail?.order_number ?? "")"
            let auderId = "#\(viewModel.orderDetailsVm?.orderDetail?.order_number ?? "")".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14.0)!).addUnderline()
            let range = message.mutableString.range(of: replacedText, options: .caseInsensitive)
            if range.length > 0{
                message.replaceCharacters(in: range, with: auderId)
                let newRange = NSRange(location: range.lowerBound, length: auderIdText.count)
                message.addAttribute(.link, value: "https://www.google.com", range: newRange)
                
            }else{
                message.append(auderId)
                let range = message.mutableString.range(of: auderIdText, options: .caseInsensitive)
                message.addAttribute(.link, value: "https://www.google.com", range: range)
                
            }
            textViewOrderPlaced.attributedText = message
            descriptionLbl.text = "app_we_have_sent_you_email_confirmation".localized
            confirmationImageView.image = UIImage(named: "order_placed")
            
        case .paymnetfailure:
            titleMsge.isHidden = false
            textViewOrderPlaced.isHidden = true
            thankuLbl.text = "app_sorry".localized + "!"
            titleMsge.text = "app_something_went_wrong".localized
            descriptionLbl.text =  "app_try_differnt_payment_method".localized
            confirmationImageView.image = UIImage(named: "order-not-placed")
        case .pamentCancel:
            titleMsge.isHidden = false
            textViewOrderPlaced.isHidden = true
            thankuLbl.text = "app_sorry".localized + "!"
            titleMsge.text = "app_something_went_wrong".localized
            descriptionLbl.text =  "app_try_differnt_payment_method".localized
            confirmationImageView.image = UIImage(named: "order-not-placed")
            
            
        }
        self.view.backgroundColor = .lightGrayColor
        self.tableView.backgroundColor = .clear
        self.tableView.estimatedSectionFooterHeight = 0.0
        self.tableView.estimatedSectionHeaderHeight = 0.0
        self.tableView.sectionFooterHeight = 0.0
        self.tableView.sectionHeaderHeight = 0.0
        if #available(iOS 15.0, *) {
            self.tableView.sectionHeaderTopPadding = 0
        } else {
            // Fallback on earlier versions
        }
        
    }
    
    private func _registerTableViewCell() {
        tableView.register(UINib(nibName: "PaymentSummaryHeaderViewCell", bundle: nil), forCellReuseIdentifier: "PaymentSummaryHeaderViewCell")
        tableView.register(UINib(nibName: "OrderReviewAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "OrderReviewAddressTableViewCell")
        tableView.register(UINib(nibName: "PlaceOrderProductListTableViewCell", bundle: nil), forCellReuseIdentifier: "PlaceOrderProductListTableViewCell")
        tableView.register(UINib(nibName: "PriceDetailsTableViewCell", bundle: nil), forCellReuseIdentifier: "PriceDetailsTableViewCell")
        tableView.register(UINib(nibName: "PriceDetailProductHV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductHV")
        tableView.register(UINib(nibName: "PriceDetailProductFV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductFV")
        tableView.register(UINib(nibName: "ProductShipingDetailTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductShipingDetailTableViewCell")
        tableView.register(UINib(nibName: "PlacedOrderProductTVC", bundle: nil), forCellReuseIdentifier: "PlacedOrderProductTVC")
        tableView.register(UINib(nibName: "PlacedOrderSectionTVC", bundle: nil), forCellReuseIdentifier: "PlacedOrderSectionTVC")
        
        
    }
    
    @IBAction func continueBtnPress(_ sender: Any) {
         if placeOrderType == PlaceOrdertype.orderPlaceSucessfully {
             self.tabBarController?.selectedIndex = 0
             self.navigationController?.popToRootViewController(animated: true)
         } else {
             self.navigationController?.popToRootViewController(animated: true)
         }
    
     }
}

//MARK:- TableView Delegate Methods

extension PlacedOrderReviewVC: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
         let sectionVm = viewModel.placeOrderCellVm[section] 
        
        switch sectionVm.type {
        
        case .billingAddress:
            return 45
        case .shippingAddress:
            return 45
        case .products:
            return 0
        case .priceListArray:
            return 45
        }
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        let sectionVm = viewModel.placeOrderCellVm[indexPath.section]
        
        switch sectionVm.type {
            
        case .billingAddress,.shippingAddress,.priceListArray:
            return UITableView.automaticDimension
        case .products:
            return UITableView.automaticDimension
        }
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        
        let sectionVm = viewModel.placeOrderCellVm[section]
       switch sectionVm.type {
        case .priceListArray:
            return 70
        default:
            return 0
        }
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
         let sectionVm = viewModel.placeOrderCellVm[section]
        
        
        switch sectionVm.type {
        case .billingAddress ,.shippingAddress:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentSummaryHeaderViewCell") as! PaymentSummaryHeaderViewCell
            cell.backgroundColor = .clear//.appBaggroundColor
            cell.containerView.backgroundColor = .clear//.appBaggroundColor
            cell.addNewCardBtn.isHidden = true
            cell.hedareLabel.text = sectionVm.headerTitle
            return cell
        case .products:
            return nil
        case .priceListArray:
            let view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "PriceDetailProductHV")as!PriceDetailProductHV
            view.lblTitle.attributedText = "app_order_details".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
            view.viewBack.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
            view.viewBack.layer.cornerRadius = 10
            return view
        }
       
    }
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let sectionVm = viewModel.placeOrderCellVm[section]
       
       
       switch sectionVm.type {
        case .priceListArray:
            let view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "PriceDetailProductFV")as!PriceDetailProductFV
            view.lblKey.attributedText = "app_total".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
            let totalAmount = sectionVm.priceDetails?.filter({ $0.key == "Amount"})
            if totalAmount?.count ?? 0 > 0{
                view.lblValue.attributedText = (totalAmount?[0].value ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor).setAlign(align: .right)
            }
           view.leading.constant = 20
           view.trailing.constant = 20
            view.viewBack.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
            view.viewBack.layer.cornerRadius = 10
            return view
       
        default:
            return nil
        }
    }
    
}


//MARK:- TableView Data Source

extension PlacedOrderReviewVC: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.placeOrderCellVm.count 
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
         let sectionVm = viewModel.placeOrderCellVm[section]
        switch sectionVm.type {
            
        case .billingAddress:
            return 1
        case .shippingAddress:
            return 1
        case .products:
            return sectionVm.productListing?.count ?? 0
        case .priceListArray:
            return sectionVm.priceDetails?.count ?? 0
        }
        
    }
    
   
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
         let sectionVm = viewModel.placeOrderCellVm[indexPath.section]
        
        switch sectionVm.type {
            
        case .billingAddress:
            let billingAddressCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewAddressTableViewCell", for: indexPath) as! OrderReviewAddressTableViewCell
            billingAddressCell.setupAddreesCellUI(addressVm:  sectionVm.billingAddress)
            billingAddressCell.selectionStyle = .none
            billingAddressCell.contentView.backgroundColor = .clear
            billingAddressCell.containerLeading.constant = 15
            billingAddressCell.containerTrailing.constant = 15
            billingAddressCell.containerView.layer.maskedCorners = [.layerMaxXMaxYCorner,.layerMinXMaxYCorner]
            billingAddressCell.containerView.layer.cornerRadius = 8
            return billingAddressCell
        case .shippingAddress:
            let shippingAddressCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewAddressTableViewCell", for: indexPath) as! OrderReviewAddressTableViewCell
            shippingAddressCell.setupAddreesCellUI(addressVm:  sectionVm.shippingAddress)
            shippingAddressCell.selectionStyle = .none
            shippingAddressCell.contentView.backgroundColor = .clear
            shippingAddressCell.containerLeading.constant = 15
            shippingAddressCell.containerTrailing.constant = 15
            shippingAddressCell.containerView.layer.maskedCorners = [.layerMaxXMaxYCorner,.layerMinXMaxYCorner]
            shippingAddressCell.containerView.layer.cornerRadius = 8
            return shippingAddressCell
        case .products:
            let productCell = tableView.dequeueReusableCell(withIdentifier: "PlacedOrderProductTVC", for: indexPath) as! PlacedOrderProductTVC
            productCell.contentView.backgroundColor = .clear//.appBaggroundColor
            productCell.setupDataPickupCartOrederComplete(model: sectionVm.productListing?[indexPath.row])
            productCell.selectionStyle = .none
            productCell.viewBack.layer.cornerRadius = 0
            productCell.viewLayer.isHidden = false
            productCell.viewLayerBottom.isHidden = false
            if indexPath.row == 0{
                productCell.viewLayer.isHidden = true
                productCell.viewLayerBottom.isHidden = false
                productCell.viewBack.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
                productCell.viewBack.layer.cornerRadius = 10
            }
            if indexPath.row == (sectionVm.productListing?.count ?? 0)-1{
                productCell.viewBack.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
                productCell.viewBack.layer.cornerRadius = 10
                productCell.viewLayer.isHidden = false
                productCell.viewLayerBottom.isHidden = true
            }

            return productCell
//
//            let cell = tableView.dequeueReusableCell(withIdentifier: "PlacedOrderSectionTVC", for: indexPath) as! PlacedOrderSectionTVC
//            cell.didSetPlacedOrderData(placeOrderCellVm: sectionVm)
//            cell.updateRowHeight = { [unowned self] rowHeight in
//                self.tableView.beginUpdates()
//                self.tableView.endUpdates()
//                self.tableView.layoutSubviews()
//                self.tableView.layoutIfNeeded()
//            }
//            return cell
//            let productCell = tableView.dequeueReusableCell(withIdentifier: "PlaceOrderProductListTableViewCell", for: indexPath) as! PlaceOrderProductListTableViewCell
//            productCell.contentView.backgroundColor = .appBaggroundColor
//            productCell.setUpProductListCellUI(productVm: sectionVm.productListing?[indexPath.row])
//            productCell.selectionStyle = .none
//            return productCell
        
        case .priceListArray:
            let priceDetailsCell = tableView.dequeueReusableCell(withIdentifier: "PriceDetailsTableViewCell", for: indexPath) as! PriceDetailsTableViewCell
            priceDetailsCell.contentView.backgroundColor = .appBaggroundColor
            priceDetailsCell.leading.constant = 20
            priceDetailsCell.trailing.constant = 20
            guard let priceDetailsCellVm = sectionVm.priceDetails else { return UITableViewCell() }
            
            if indexPath.row == (priceDetailsCellVm.count - 1) {
                priceDetailsCell.priceDetailKeyLbl.font = UIFont.appFont(.NunitoSansBold, size: 14.0)
                priceDetailsCell.priceDetailValueLbl.font = UIFont.appFont(.NunitoSansBold, size: 14.0)
            } else {
                priceDetailsCell.priceDetailKeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
                priceDetailsCell.priceDetailValueLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
            }
            priceDetailsCell.setupView(priceCellVM: priceDetailsCellVm[indexPath.row])
            priceDetailsCell.selectionStyle = .none
            priceDetailsCell.contentView.backgroundColor = .clear
            return priceDetailsCell
        }
    }
    
    
}


//MARK:- View Model Delegate Methods

extension PlacedOrderReviewVC: PlaceOrderViewModelDelegate {
    func fetchOrderDetails(_viewModel: PlaceOrderViewModel, didfetchOrderDetailSucessfully message: String) {
        Utils.hideLoading()
        _setupUI()
        tableView.reloadData()
    }
    
    func fetchOrderDetails(_viewModel: PlaceOrderViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
    }
    
    
}


//MARK:- Remove Cart Item API

extension PlacedOrderReviewVC {
    
    func removeCartAPI() {
        postVm.removeCartItem(key: "all") { (sucess, message, error) in
            if error != nil {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }else {
                CARTITEMCOUNT = "0"
            }
        }
    }
    
}
extension PlacedOrderReviewVC:UITextViewDelegate {
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
        print("Clicked Link")
        if self.isFromGift{
            let storyboard = UIStoryboard(name: "GiftCards", bundle: nil)
            let vc = storyboard.instantiateViewController(withIdentifier: "GiftCardListViewController")as!GiftCardListViewController
            self.navigationController?.pushViewController(vc, animated: true)
        }else{
            let storyboard = UIStoryboard(name: "orders", bundle: nil)
            let vc = storyboard.instantiateViewController(withIdentifier: "OrderListVC")as!OrderListVC
            vc.isFromOrderPlaced = true
            vc.orderID = self.orderId
            vc.orderNumber = viewModel.orderDetailsVm?.orderDetail?.order_number ?? ""
            self.navigationController?.pushViewController(vc, animated: true)
        }
        
        return false
    }
}
