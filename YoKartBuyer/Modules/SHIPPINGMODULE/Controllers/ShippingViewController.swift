//
//  ShippingViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 8/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

enum cellTypeVM {
    case sellerShippingCell
    case productbaseShipping
    case groupTypeShipping
    case priceDetailsCell
}

class ShippingViewController: UIViewController {
    
    //MARK:- IBOutlets
    @IBOutlet weak var delivryAllProductLbl: UILabel!
    @IBOutlet weak var checkImg: UIImageView!
    @IBOutlet weak var checkBtn: UIButton!
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var totalAmtKeyLbl: UILabel!
    @IBOutlet private weak var totalAmtValueLbl: UILabel!
    @IBOutlet private weak var footerView: MSBView!
    @IBOutlet private weak var proceedBtn: MSBButton!
    @IBOutlet weak var priceDetailBottomView: PriceDetailBottomView!
    var viewDetailIndexPath:IndexPath?
    var isChecked: Bool?
    //MARK:- Variables
    var selectedCheckedIds : [String:String] = [:]
    var checkoutType: CheckoutType?
    var productType: ProductListType?
    var shippingAddress: AddressCellVM?
    var billingAddress: AddressCellVM?
    var productsArr : [ProductItems]?
    //var productsArr: CartItemProductModel?
    var preOrder:Int?
    var isAvailableForShipping = true
    var productRowHeight:CGFloat?
    var messagesDataDict : [String:String] = [:]
  
    var productCount:Int?
    var isAllProductsChecked = false
    var newAddressCellVMs: AddressCellVM?
    var preorderType: Int?

    
    private lazy var viewModel: ShippingListViewModel = { [unowned self] in
        return ShippingListViewModel(withDelegate: self)
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupNavigationView()
        self.view.backgroundColor = .lightGrayColor
        footerView.backgroundColor = .lightGrayColor
        _registertableViewCell()
        _fetchShippingSummary()
        tableView.reloadData()
        setupHeaderView()
        self.tableView.removeAllSpace()
        //NotificationCenter.default.post(name: NSNotification.Name("selectProductStatus"),object: nil,userInfo: ["data": ["id": "product_1"]])
        
        // To unselect a product
        //NotificationCenter.default.post(name: NSNotification.Name("unSelectProductStatus"),object: nil,userInfo: ["data": ["id": "product_1"]])
        
       // NotificationCenter.default.addObserver(self, selector: #selector(self.didUpdateChecks(notification:)), name: NSNotification.Name("sel_unsel_prod"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.didUpdateMessages(notification:)), name: NSNotification.Name("updateMessage"), object: nil)
    }
//    @objc func didUpdateChecks(notification:Notification){
//        if let userInfo = notification.userInfo as?[String:AnyObject]{
//            if let notificationData = userInfo["data"]as?[String:AnyObject]{
//                if let id = notificationData["id"] as?String{
//                    if let is_selected = notificationData["is_selected"] as?Bool{
//                        if is_selected == true{
//                            let sectionVM = viewModel.shippingSectionVM.filter {$0.type == .products}
//                            for i in 0...sectionVM.count-1{
//                                for j in 0...sectionVM[i].shopsCellVMs.count-1{
//                                    for k in 0...sectionVM[i].shopsCellVMs[j].shopProductsGroups.count-1{
//                                        for p in 0...sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products.count-1{
//                                            if sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products[p].productModel?.selprod_id == id{
//                                                sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products[p].isSelected = false
//                                            }
//                                        }
//                                    }
//                                }
//                            }
//                            self.tableView.reloadData()
//                            isAllProductsChecked = false
//                            let imageName = isAllProductsChecked ? "checkbox" : "uncheck_box"
//                            checkImg.image = UIImage(named: imageName)?.withRenderingMode(.alwaysTemplate)
//                            checkImg.tintColor = .black
//                        }else{
//                            var isAllSelected = true
//                            let sectionVM = viewModel.shippingSectionVM.filter {$0.type == .products}
//                            for i in 0...sectionVM.count-1{
//                                for j in 0...sectionVM[i].shopsCellVMs.count-1{
//                                    for k in 0...sectionVM[i].shopsCellVMs[j].shopProductsGroups.count-1{
//                                        for p in 0...sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products.count-1{
//                                            if sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products[p].productModel?.selprod_id == id{
//                                                sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products[p].isSelected = true
//                                            }
//                                            if sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products[p].isSelected == false{
//                                                isAllSelected = false
//                                            }
//                                        }
//                                    }
//                                }
//                            }
//                            self.tableView.reloadData()
//                            isAllProductsChecked = isAllSelected
//                            let imageName = isAllProductsChecked ? "checkbox" : "uncheck_box"
//                            checkImg.image = UIImage(named: imageName)?.withRenderingMode(.alwaysTemplate)
//                            checkImg.tintColor = .black
//                        }
//                    }
//                }
//            }
//        }
//    }
    @objc func didUpdateMessages(notification:Notification){
        if let userInfo = notification.userInfo as?[String:AnyObject]{
            if let notificationData = userInfo["data"]as?[String:AnyObject]{
                if let id = notificationData["id"] as?String{
                    if let message = notificationData["message"] as?String{
                        let key = "op_comments[\(id)]"
                        self.messagesDataDict[key] = message
                    }
                }
            }
        }
    }
    @objc func didUpdateDeliverAllProduct(notification:Notification){
        let isChecked = checkImg.image == UIImage(named: "checkbox")
        
        checkImg.image = UIImage(named: isChecked ? "uncheck_box" : "checkbox")?.withRenderingMode(.alwaysTemplate)
        
        checkImg.tintColor = .black
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    private func _fetchShippingSummary() {
       // viewModel.fetchShippingSummary(fulfilmentType: DeliveryOptionsType.shipping.type, condition: preOrder ?? 0)
        viewModel.fetchShippingSummary(fulfilmentType: DeliveryOptionsType.shipping.type, conditionType: "\(preOrder ?? 0)", condition: selectedCheckedIds)
    }
    
    private func _shippingChargeAPI(charges: JSONDictionary) {
        viewModel.shippingChargeSummary(charges: charges)
    }
    
    private func _setupView(amount: String) {
        proceedBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        proceedBtn.setTitle("\("app_proceed_to_payment".localized) (\(amount))", for: .normal)
        proceedBtn.setTitleColor(.buttonTextColor, for: .normal)
        proceedBtn.backgroundColor = .red
        // proceedBtn.backgroundColor = .buttonbagroundColor.withAlphaComponent(0.5)
    }
    func setupHeaderView(){
        headerView.delegate = self
        if self.productType != .digitalProduct{
            headerView.setTitleHeader(title: "app_shipping_summery")
        }else{
            headerView.setTitleHeader(title: "app_add_comment")
        }
    }
    func setupBottomView(amount: String, buttonTitle: String){
        self.priceDetailBottomView.delegate = self
        self.priceDetailBottomView.setupViewDetail(amount: amount, buttonTitle: buttonTitle)
        self.priceDetailBottomView.payAmountBottomView.btnPayAmount.backgroundColor = .buttonbagroundColor.withAlphaComponent(0.5)
    }
    private func _setupNavigationView() {
        if self.productType != .digitalProduct{
            navigationItem.title = "app_shipping_summery".localized
        }else{
            navigationItem.title = "app_add_comment".localized
        }
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 17)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        
    }
    
    private func _registertableViewCell() {
        
        tableView.register(UINib(nibName: "ShippingGuidLineTVC", bundle: nil), forCellReuseIdentifier: "ShippingGuidLineTVC")
        tableView.register(UINib(nibName: "AddShippingTableViewCell", bundle: nil), forCellReuseIdentifier: "AddShippingTableViewCell")
        tableView.register(UINib(nibName: "PriceDetailsTableViewCell", bundle: nil), forCellReuseIdentifier: "PriceDetailsTableViewCell")
        tableView.register(UINib(nibName: "PriceDetailProductHV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductHV")
        tableView.register(UINib(nibName: "PriceDetailProductFV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductFV")
        tableView.register(UINib(nibName: "DefaultAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "DefaultAddressTableViewCell")
        tableView.register(UINib(nibName: "PromoCodeTableViewCell", bundle: nil), forCellReuseIdentifier: "PromoCodeTableViewCell")
        tableView.register(UINib(nibName: "SaveForLaterHeaderTableViewCell", bundle: nil), forCellReuseIdentifier: "SaveForLaterHeaderTableViewCell")
        
    }
    
    
    //MARK:- Button Press
    
    @IBAction func proceedBtnPress(_ sender: Any) {
        if self.productType != .digitalProduct{
            self.openCheckoutPage()
        }else{
            checkoutSummary()
        }
    }
    @IBAction func didPressDeliveryAllProductBtb(_ sender: Any) {
        
//        let sectionVM = viewModel.shippingSectionVM.filter {$0.type == .products}
//        for i in 0...sectionVM.count-1{
//            for j in 0...sectionVM[i].shopsCellVMs.count-1{
//                for k in 0...sectionVM[i].shopsCellVMs[j].shopProductsGroups.count-1{
//                    for p in 0...sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products.count-1{
//                        if !isAllProductsChecked{
//                            sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products[p].isSelected = true
//                            let id = "condition_ids[\(sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products[p].productModel?.selprod_id ?? "")]"
//                            selectedCheckedIds[id] = sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products[p].productModel?.selprod_id ?? ""
//                        }else{
//                            sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products[p].isSelected = false
//                            let id = "condition_ids[\(sectionVM[i].shopsCellVMs[j].shopProductsGroups[k].products[p].productModel?.selprod_id ?? "")]"
//                            selectedCheckedIds.removeValue(forKey: id)
//                        }
//                    }
//                }
//            }
//        }
//        self.tableView.reloadData()
//        isAllProductsChecked.toggle()
//        let imageName = isAllProductsChecked ? "checkbox" : "uncheck_box"
//        checkImg.image = UIImage(named: imageName)?.withRenderingMode(.alwaysTemplate)
//        checkImg.tintColor = .black
        //        isAllProductsChecked.toggle()
        //
        //           let imageName = isAllProductsChecked ? "checkbox" : "uncheck_box"
        //           checkImg.image = UIImage(named: imageName)?.withRenderingMode(.alwaysTemplate)
        //           checkImg.tintColor = .black
        //
        //           let notificationName = isAllProductsChecked ? "selectProductStatus" : "unSelectProductStatus"
        //        if let products = productsArr?.first?.data?.first?.products {
        //            // Iterate over all products
        //            for product in products {
        //                if let productID = product.selprod_id {
        //                    // Post notification for each product ID
        //                    NotificationCenter.default.post(
        //                        name: NSNotification.Name(notificationName),
        //                        object: nil,
        //                        userInfo: ["data": ["id": productID]]
        //                    )
        //                }
        //            }
        //        } else {
        //            // Handle case where there are no products
        //            print("No products found to post notifications for.")
        //        }
    }
    func checkoutSummary() {
        let selectedShipings:[RatesDataArrya]? = viewModel.shippingSectionVM
            .first(where: {$0.type == .products})?
            .shopsCellVMs
            .map({
                $0.shopProductsGroups
                    .compactMap({$0.selectedShipping})
            }).flatMap{ $0 }
        
        let combineProductCode = viewModel.shippingSectionVM
            .first(where: {$0.type == .products})?
            .shopsCellVMs.map({$0.shopProductsGroups.compactMap({$0.combineItemsCode})
            }).flatMap({ $0 })
        
        var shippingMethodsDic: [String: Any] = [:]
        
        guard let shippingChargesList = selectedShipings else { return }
        guard let productCombineCodes = combineProductCode else { return }
        
        
        let zipShippingCharges = zip(shippingChargesList, productCombineCodes)
        
        for zipDic in zipShippingCharges {
            var value = ""
            if viewModel.shippingSummeryModel?.isShippingPluginActive == "1" {
                value = zipDic.0.service_code ?? ""
            } else {
                value = zipDic.0.id ?? ""
            }
            shippingMethodsDic["shipping_services[\(zipDic.1)]"] = value
            
        }
        
        shippingMethodsDic.updateValue(DeliveryOptionsType.shipping.type, forKey: "fulfilmentType")
        //shippingMethodsDic = shippingMethodsDic.merge(filteredMessages)
        print(shippingMethodsDic)
        self._shippingChargeAPI(charges: shippingMethodsDic)
        
    }
    
    func openAddressListPage(isBillingAddress: Bool,preOrder:Int) {
        let storyboard = AppStoryboard.ShippingAddress.instance
        let userAddressListVC = storyboard.instantiateViewController(withIdentifier: "UserAddressListVC") as! UserAddressListVC
        userAddressListVC.selectedCheckedIds = selectedCheckedIds
        userAddressListVC.type = .isComingFromcartMode
        userAddressListVC.isBillingAddress = isBillingAddress
        userAddressListVC.preOrder = preOrder
        userAddressListVC.netAmount = viewModel.shippingSummeryModel?.netPayable
        userAddressListVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(userAddressListVC, animated: true)
    }

    
    
}
//MARK:- TableView Delegate Methods

extension ShippingViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        let sectionVM = viewModel.shippingSectionVM[indexPath.section]
        switch sectionVM.type {
        case .price:
            return 30
            
        default:
            //            if let height = self.productRowHeight{
            //                return height
            //            }else{
            return UITableView.automaticDimension
            //           }
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        let sectionVM = viewModel.shippingSectionVM[section]
        switch sectionVM.type {
        case .price,.address,.coupon:
            return 60
        default:
            return .leastNonzeroMagnitude
        }
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let sectionVM = viewModel.shippingSectionVM[section]
        let cell = tableView.dequeueReusableCell(withIdentifier: "SaveForLaterHeaderTableViewCell") as! SaveForLaterHeaderTableViewCell

        switch sectionVM.type {
        case .coupon , .address ,.price,.tax:
            cell.setupNewView(type: sectionVM.type)
            return cell.contentView
        default:
            return nil
        }
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        
//        let sectionVM = viewModel.shippingSectionVM[section]
//        switch sectionVM.type {
//        case .coupon , .address ,.price,.tax:
//            return 60
//        default:
//            return .leastNonzeroMagnitude
//        }
        
        return .leastNonzeroMagnitude
    }
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let sectionVM = viewModel.shippingSectionVM[section]
        switch sectionVM.type {
        case .price:
            let view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "PriceDetailProductFV")as!PriceDetailProductFV
            view.lblKey.attributedText = "app_total".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
            view.lblValue.attributedText = (viewModel.shippingSummeryModel?.netPayable?.value ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor).setAlign(align: .right)
            view.viewBack.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
            view.viewBack.layer.cornerRadius = 10
            return view
        default:
            return nil
        }
    }
}

//MARK:- TableView DataSource

extension ShippingViewController: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.shippingSectionVM.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let sectionVM = viewModel.shippingSectionVM[section]
        
        switch sectionVM.type {
        case .products:
            return sectionVM.shopsCellVMs.count
        case .price:
            return sectionVM.priceSectionVM?.priceDetails?.count ?? 0
        case .shippingGuideLine:
            return 1
        case .address:
            return 1
        case .coupon:
            return 1
        case .tax:
            return 1
        }
        
    }
   
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let sectionVM = viewModel.shippingSectionVM[indexPath.section]
        
        switch sectionVM.type {
            
        case .products:
            let addShippingCell = tableView.dequeueReusableCell(withIdentifier: "AddShippingTableViewCell", for: indexPath) as! AddShippingTableViewCell
            let shopCellVM = sectionVM.shopsCellVMs[indexPath.row]
            
            addShippingCell.setupShippingSummaryView(viewModel: shopCellVM, productCount: productCount ?? 0)
            addShippingCell.selectionStyle = .none
            addShippingCell.contentView.backgroundColor = .clear
            //addShippingCell.updateHeightDelegate = self
            addShippingCell.updateRowHeight = { [unowned self] rowHeight in
                UIView.setAnimationsEnabled(false)
                self.tableView.beginUpdates()
                self.tableView.endUpdates()
                //   self.tableView.reloadRows(at: [indexPath], with: .automatic)
                UIView.setAnimationsEnabled(true)
                self.tableView.layoutSubviews()
                self.tableView.layoutIfNeeded()
            }
            addShippingCell.notAvailableForShipping = { [unowned self] in
                self.isAvailableForShipping = false
            }
            return addShippingCell
        case .price:
            guard let priceCellVM = sectionVM.priceSectionVM?.priceDetails else { return UITableViewCell()}
            let priceDetailsCell = tableView.dequeueReusableCell(withIdentifier: "PriceDetailsTableViewCell", for: indexPath) as! PriceDetailsTableViewCell
            priceDetailsCell.setupView(priceCellVM: priceCellVM[indexPath.row])
            if indexPath.row == 0 {
               priceDetailsCell.mainView.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
               priceDetailsCell.mainView.layer.cornerRadius = 15
           }
            else if indexPath.row == priceCellVM.count - 1 {
                priceDetailsCell.mainView.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
                priceDetailsCell.mainView.layer.cornerRadius = 15
            }
            else {
                priceDetailsCell.mainView.roundCorners(corners: .allCorners,radius: 0)
            }
            priceDetailsCell.selectionStyle = .none
            self.viewDetailIndexPath = indexPath
            return priceDetailsCell
        case .shippingGuideLine:
            guard let shippingGuide = sectionVM.shippingGuidelines else {
                print("No shipping guidelines data available.")
                return UITableViewCell() // This will avoid crashing but no cell will appear
            }
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "ShippingGuidLineTVC", for: indexPath) as! ShippingGuidLineTVC
            cell.selectionStyle = .none
            cell.delegate = self
            cell.selectionStyle = .none
            if let htmlContent = shippingGuide.epageContent?.convertHTMLToAttributedString() {
                cell.shippingDecriptionLbl.attributedText = htmlContent
            } else {
                cell.shippingDecriptionLbl.text = "No description available."
            }
            
            let titleText = shippingGuide.epageLabel ?? "Shipping Guidelines"
            let titleFont = UIFont(name: "Montserrat-Bold", size: 13.0) ?? UIFont.boldSystemFont(ofSize: 13.0)
            let titleAttributes: [NSAttributedString.Key: Any] = [
                .font: titleFont,
                .foregroundColor: UIColor.textBlackColor
            ]
            cell.headerLbl.attributedText = titleText.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14)!)
            cell.shippingGuideLineTitleLbl.attributedText = NSAttributedString(string: titleText, attributes: titleAttributes)
            self.viewDetailIndexPath = indexPath
            return cell
        case .address:
            let defaultCell = tableView.dequeueReusableCell(withIdentifier: "DefaultAddressTableViewCell", for: indexPath) as! DefaultAddressTableViewCell
            defaultCell.leading.constant = 20
            defaultCell.trailing.constant = 20
            defaultCell.mainView.shadowOpacity = 0
            guard let newAddressCellVMs = sectionVM.address.map({AddressCellVM(address: $0)}) else {
                let addAddressCell = tableView.dequeueReusableCell(withIdentifier: "AddAddressTableCell", for: indexPath) as! AddAddressTableCell
                addAddressCell.addAddressBtn.setAttributedTitle("app_add_address".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 15)!), for: .normal)
                addAddressCell.addAddress = {
                    let storyboard = UIStoryboard(name: "Address", bundle: nil)
                    let addAddressViewController = storyboard.instantiateViewController(withIdentifier: "AddAddressViewController") as! AddAddressViewController
                    self.navigationController?.pushViewController(addAddressViewController, animated: true)
                }
                return addAddressCell
            }
            self.newAddressCellVMs = newAddressCellVMs
            
            defaultCell.setupUI(withAddressCellVM: newAddressCellVMs)
            defaultCell.editBtn.tag = indexPath.row
            defaultCell.editAddress = { index in
                self.openAddressListPage(isBillingAddress: false, preOrder: self.preorderType ?? 0)
            }
            defaultCell.selectionStyle = .none
            return defaultCell

        case .coupon:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PromoCodeTableViewCell", for: indexPath) as! PromoCodeTableViewCell
            cell.leading.constant = 20
            cell.trailing.constant = 20
            cell.removeBtn.tag = indexPath.row
            cell.isRemovePromoCode = { isRemove in
//                self.scrollToBottom()
                self.removePromoCode()
            }
            cell.isApplyPromoCode = { couponCode in
//                self.scrollToBottom()
                self.applyPromoCode(code: couponCode)
            }
            cell.didEndEditing = {
//                self.scrollToBottom()
            }
            cell.setupView(cartSummary: sectionVM)
            cell.selectionStyle = .none
            return cell

        case .tax:
            let cell = tableView.dequeueReusableCell(withIdentifier: "SaveForLaterHeaderTableViewCell") as! SaveForLaterHeaderTableViewCell
            cell.setupNewView(type: .tax)
            return cell
        }
    }
    
    func openCheckoutPage() {
        let storyboard = AppStoryboard.PaymentDetails.instance
        let paymentCheckoutVC = storyboard.instantiateViewController(withIdentifier: "PaymentCheckoutViewController") as!  PaymentCheckoutViewController
        paymentCheckoutVC.checkoutType = .shippingCheckout
        if self.productType != .digitalProduct{
            paymentCheckoutVC.productType = .physicalProductsforShipping
            paymentCheckoutVC.shippingAddress = shippingAddress
            paymentCheckoutVC.billingAddress = billingAddress
        }else{
            paymentCheckoutVC.productType = .digitalProduct
        }
        let filteredMessages = self.messagesDataDict.filter {
            $0.value.trimmingCharacters(in: .whitespacesAndNewlines) != ""
        }
        paymentCheckoutVC.messagesDataDict = filteredMessages
        self.navigationController?.pushViewController(paymentCheckoutVC, animated: true)
    }
}


//MARK:- Shipping View Model Delegate Methods

extension ShippingViewController: ShippingViewModelDelegate {
    func applyRemovePromoCode(_viewModel: ShippingListViewModel, message: String) {
        Utils.hideListingLoading(forTargetVC: self)
        self.showToast(withMessage: message)
        DispatchQueue.main.async {
            self._fetchShippingSummary()
        }
    }
    
    func shippingSummary(_viewModel: ShippingListViewModel, didShippingChargesApplySuccessfully message: String) {
        Utils.hideLoading()
        self.openCheckoutPage()
        //        let storyboard = AppStoryboard.PaymentDetails.instance
        //        let paymentCheckoutVC = storyboard.instantiateViewController(withIdentifier: "PaymentCheckoutViewController") as!  PaymentCheckoutViewController
        //        paymentCheckoutVC.productType = .physicalProductsforShipping
        //        paymentCheckoutVC.checkoutType = .shippingCheckout
        //        paymentCheckoutVC.billingAddress = billingAddress
        //        paymentCheckoutVC.shippingAddress = shippingAddress
        //        let filteredMessages = self.messagesDataDict.filter {
        //            $0.value.trimmingCharacters(in: .whitespacesAndNewlines) != ""
        //        }
        //        paymentCheckoutVC.messagesDataDict = filteredMessages
        //        self.navigationController?.pushViewController(paymentCheckoutVC, animated: true)
    }
    
    func shippingSummery(_viewModel: ShippingListViewModel, didGetShippingListSucessfully message: String) {
        Utils.hideLoading()
        
        //        _setupView(amount: viewModel.shippingSummeryModel?.netPayable?.value ?? "")
        //        totalAmtKeyLbl.attributedText = viewModel.shippingSummeryModel?.netPayable?.key?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
        //        totalAmtValueLbl.attributedText = viewModel.shippingSummeryModel?.netPayable?.value?.toAttributedString().setFont(font: .appFont(.NunitoSansExtraBold, size: 20.0)!)
        self.setupBottomView(amount: viewModel.shippingSummeryModel?.netPayable?.value ?? "", buttonTitle: "app_proceed_to_checkout")
        let proCount = viewModel.shippingSummeryModel?.ProductsCount ?? ""
        self.productCount = proCount.toInt
        self.productsArr = viewModel.productItems
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { // Adjust the delay time as needed
            self.tableView.reloadData()
            self.tableView.layoutIfNeeded()
        }
    }
    
    func shipppingSummery(_viewModel: ShippingListViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription)
    }
}


extension ShippingViewController: ShippingViewCellDelegate {
    
    func checkMarkToggled(_ cell: ShippingGuidLineTVC, isChecked: Bool) {
        self.isChecked = isChecked
        
        // Update the button's background color and interaction state based on isChecked
        let buttonBackgroundColor = isChecked ? UIColor.buttonbagroundColor : UIColor.buttonbagroundColor.withAlphaComponent(0.5)
        priceDetailBottomView.payAmountBottomView.btnPayAmount.backgroundColor = buttonBackgroundColor
        priceDetailBottomView.payAmountBottomView.btnPayAmount.isUserInteractionEnabled = isChecked
    }
}

extension ShippingViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
extension ShippingViewController: PriceDetailBottomViewDelegate {
    func didScrollToViewDetail() {
       
        scrollToViewDetail()
    }
    
    //    func didTapOnProceedButton() {
    //        if self.productType != .digitalProduct{
    //            self.isAvailableForShipping ? checkoutSummary() : self.showToast(withMessage: "app_shipping_not_available_msg".localized)
    //        }else{
    //            self.openCheckoutPage()
    //        }
    //
    //    }
    func didTapOnProceedButton() {
        // Ensure the checkmark is toggled before proceeding
        guard let isChecked = self.isChecked, isChecked else {
            self.showToast(withMessage: "Please accept the shipping guidelines to proceed.")
            return
        }
        
        // Proceed based on product type and shipping availability
        if self.productType != .digitalProduct {
            self.isAvailableForShipping
            ? checkoutSummary()
            : self.showToast(withMessage: "app_shipping_not_available_msg".localized)
        } else {
            self.openCheckoutPage()
        }
    }
    func scrollToViewDetail(){
        isAvailableForShipping = true
        DispatchQueue.main.async {
            let indexPath = IndexPath(row: 0, section: 4)
            self.tableView.scrollToRow(at: self.viewDetailIndexPath ?? indexPath, at: .middle, animated: true)
        }
    }
}


extension String {
    func convertHTMLToAttributedString() -> NSAttributedString? {
        guard let data = self.data(using: .utf8) else { return nil }
        do {
            return try NSAttributedString(data: data,
                                          options: [.documentType: NSAttributedString.DocumentType.html,
                                                    .characterEncoding: String.Encoding.utf8.rawValue],
                                          documentAttributes: nil)
        } catch {
            print("Error converting HTML to AttributedString: \(error)")
            return nil
        }
    }
}

//Apply Promo Code Delegate

extension ShippingViewController: SelectCouponViewControllerDelegate {
    func applyCoupons(couponCode: String) {
        applyPromoCode(code: couponCode)
      //  apiCalls()
    }
    
    func applyPromoCode(code: String) {
       // Utils.showListingLoading(forTargetVC: self)
        viewModel.applyPromoCode(fulfilmentType:DeliveryOptionsType.shipping.type, couponCode: code)
    }
    
    func removePromoCode() {
        Utils.showListingLoading(forTargetVC: self)
        viewModel.removePromoCode(fulfilmentType: DeliveryOptionsType.shipping.type)
    }
    
}

