//
//  PickAddressVC.swift
//  YoKartBuyer
//
//  Created by Mac on 8/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import QuartzCore
import PureLayout

enum pickupAdressModel {
    case selectAddress
    case selectedAddress
    case priceDetails
}


class PickAddressVC: UIViewController {
    
    //MARK:- IBOulets
    @IBOutlet weak var checkBoxBtn: UIButton!
    @IBOutlet weak var checkBoxImg: UIImageView!
    @IBOutlet weak var deliverAllProductLbl: UILabel!
    @IBOutlet private weak var tableView: UITableView!
    //@IBOutlet private weak var bottomView: UIView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var priceDetailBottomView: PriceDetailBottomView!
    //MARK:- Variables
    var selectedCheckedIds : [String:String] = [:]
    var pickupAddressVM: [pickupAdressModel] = []
    var productType: ProductListType?
    var messagesDataDict : [String:String] = [:]
    var isAllProductsChecked = false
    private lazy var viewModel: PickupCartListViewModel = { [unowned self] in
        return PickupCartListViewModel(withDelegate: self)
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .lightGrayColor
        self.tableView.removeAllSpace()
        self.pickupAddressVM = [pickupAdressModel.selectAddress,.selectAddress,.selectedAddress,.selectedAddress,.priceDetails]
        _registertableViewCell()
        _tableViewMethods()
        _setupNavigationView()
        self.setupHeaderView()
        _callApi()
        NotificationCenter.default.addObserver(self, selector: #selector(self.didUpdateChecks(notification:)), name: NSNotification.Name("sel_unsel_prod"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.didUpdateMessages(notification:)), name: NSNotification.Name("updateMessage"), object: nil)
        
        // Do any additional setup after loading the view.
    }
    @objc func didUpdateChecks(notification: Notification) {
        if let userInfo = notification.userInfo as? [String: AnyObject],
           let notificationData = userInfo["data"] as? [String: AnyObject],
           let id = notificationData["id"] as? String,
           let is_selected = notificationData["is_selected"] as? Bool {
            
            let sectionVM = viewModel.pickupSectionVM.filter { $0.type == .products }
        
            print("Filtered sections: \(sectionVM.count) sections found")
            
            if sectionVM.isEmpty {
                print("No sections found for products.")
                return
            }
        
            for section in sectionVM {
                guard let productsVM = section.productsVM else { continue }
                
                for productSection in productsVM {
                    for product in productSection.products ?? [] {
                
                        if product.productVM?.selprod_id == id {
                         
                            product.isSelected = is_selected
                            print("Product \(product.selproductTitle ?? "") selection updated to \(is_selected)")
                        }
                    }
                }
            }
            
            self.tableView.reloadData()
            
            let isAllProductsChecked = sectionVM.flatMap { $0.productsVM ?? [] }
                .flatMap { $0.flatMap { $0.products ?? [] } }
                .allSatisfy { $0.isSelected }
            
            // Update the checkbox image based on all selection
            let imageName = isAllProductsChecked ? "checkbox" : "uncheck_box"
            checkBoxImg.image = UIImage(named: imageName)?.withRenderingMode(.alwaysTemplate)
            checkBoxImg.tintColor = .black
        }
    }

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
    func setupBottomView(amount: String, buttonTitle: String){
        self.priceDetailBottomView.delegate = self
        self.priceDetailBottomView.setupViewDetail(amount: amount, buttonTitle: buttonTitle)
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
        notificationObservers()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_pickup_detail")
    }
    
    @IBAction func didPressCheckBoxBtnAct(_ sender: Any) {
        
    }
    
    
//    override func viewWillAppear(_ animated: Bool) {
//        notificationObservers()
//    }
    
    private func _callApi() {
        viewModel.fetchpickupCartSummary(fulfilmentType: DeliveryOptionsType.pickup.type, conditionType: "", condition: selectedCheckedIds)
    }
    
    //MARK:- Notification Observer
    func notificationObservers() {
        NotificationCenter.default.addObserver(self, selector: #selector(self.selectParticularShopPickupSlot), name: .selectPickupSlot, object: nil)
    }
    
    //
    @objc func selectParticularShopPickupSlot(notificationData: NSNotification) {
        tableView.reloadData()
    }
    
    func setupBottomView(netPay: NetPayable?) {
//        let bottomSheetView = ProceedBottomView(frame: bottomView.bounds)
//        bottomView.addSubview(bottomSheetView)
//        bottomSheetView.proceedBtn.setTitle("\("app_proceed_to_payment".localized)", for: .normal)
//        bottomSheetView.proceedBtn.setTitleColor(.buttonTextColor, for: .normal)
//        bottomSheetView.proceedBtn.backgroundColor = .buttonbagroundColor
//        bottomSheetView.proceedBtn.addTarget(self, action: #selector(self.proceedButtonAction(_:)), for: .touchUpInside)
//        bottomSheetView.totalAmtvalueLbl.text = netPay?.value
//        bottomSheetView.totalAmountKeyLbl.text = netPay?.key
//        bottomSheetView.autoPinEdgesToSuperviewEdges()
//        bottomView.layoutIfNeeded()
        self.setupBottomView(amount: netPay?.value ?? "", buttonTitle: "app_proceed_to_payment")
    }
    
    private func _tableViewMethods() {
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    private func _registertableViewCell() {
        tableView.register(UINib(nibName: "ProductPickupAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductPickupAddressTableViewCell")
        tableView.register(UINib(nibName: "PriceDetailsTableViewCell", bundle: nil), forCellReuseIdentifier: "PriceDetailsTableViewCell")
        tableView.register(UINib(nibName: "PriceDetailProductHV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductHV")
        tableView.register(UINib(nibName: "PriceDetailProductFV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductFV")
    }
    
    private func _setupNavigationView() {
        navigationItem.title = "app_pickup_order".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 17)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        
    }
    
    func pickupSlots() {
        var slotDic:[String:Any] = [:]
        
        guard let seltedAddressForPhysicalProd = viewModel.pickupSectionVM.first?.productsVM?.filter({$0.products?.first?.productVM?.is_physical_product == "1"})else { return }//?.filter({$0.products?.first(where: {$0.productVM?.is_physical_product == "1" }) })//viewModel.pickupSectionVM.first?.productsVM?.map({$0.products?.first(where: {$0.productVM?.is_physical_product == "1" })})  else { return }
        //seltedAddressForPhysicalProd.first?.pickupAddress
        let seltedAddress = seltedAddressForPhysicalProd.map({$0.pickupAddress?.first(where: {$0.isSeletedAddress == true })})
        
        if seltedAddress.count != seltedAddressForPhysicalProd.count {
            self.showToast(withMessage: "app_please_select_pickup_address".localized)
            return
        }
        let pickupby = seltedAddressForPhysicalProd.map({$0.pickupBy})
        
        let zipAddress = zip(seltedAddress, pickupby)
        
        for slotID in zipAddress {
            guard let pickupBy = slotID.1 else { return }
            slotDic["slot_id[\(pickupBy)]"] = slotID.0?.timeSlotId
        }
        
        for slotTime in zipAddress {
            guard let pickupBy = slotTime.1 else { return }
            slotDic["slot_date[\(pickupBy)]"] = slotTime.0?.pickupTime?.localized
        }
        if slotDic.count == 0 {
            if let shopName = seltedAddressForPhysicalProd.first?.shopName?.replacingOccurrences(of: "\'", with: "", options: NSString.CompareOptions.literal, range:nil){
                //let alertMessage = String(format: "app_error_pickup_address_select".localized,shopName ?? "")
                let msgError = "app_error_pickup_address_select".localized
                let combineMessage = msgError.replacingOccurrences(of: "%s", with: shopName)
               // let alertMsg = "\(msgError) \(shopName ?? "")"
                // let alertMessage = "app_error_pickup_address_select".localizeWithFormat(arguments: shopName ?? "")
                self.showToast(withMessage: combineMessage)
            }
            
            return
        }
        viewModel.pickupCheckout(pickupSlot: slotDic)
    }
    
    
    @objc func proceedButtonAction(_ sender : UIButton){
        pickupSlots()
    }
}





//MARK:- TableView Delegate Methods

extension PickAddressVC: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        let sectionVM = viewModel.pickupSectionVM[indexPath.section]
        switch sectionVM.type {
            
        case .price:
            return UITableView.automaticDimension
        case .products:
            return UITableView.automaticDimension
        case .shippingGuideLine:
            return 0
        case .address:
            return CGFloat.leastNonzeroMagnitude
        case .coupon:
            return CGFloat.leastNonzeroMagnitude
        case .tax:
            return CGFloat.leastNonzeroMagnitude
        }
    }
    
//    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
//        return 0
//    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        let sectionVM = viewModel.pickupSectionVM[section]
        switch sectionVM.type {
        case .price:
            return 45
        default:
            return 20
        }
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let sectionVM = viewModel.pickupSectionVM[section]
        switch sectionVM.type {
        case .price:
            let view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "PriceDetailProductHV")as!PriceDetailProductHV
            view.lblTitle.attributedText = "app_order_details".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
            view.viewBack.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
            view.viewBack.layer.cornerRadius = 10
            return view
        default:
            return nil
        }
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        
        let sectionVM = viewModel.pickupSectionVM[section]
        switch sectionVM.type {
//        case .products:
//            return 20
        case .price:
            return 45
        default:
            return .leastNonzeroMagnitude
        }
    }
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let sectionVM = viewModel.pickupSectionVM[section]
        switch sectionVM.type {
        case .price:
            let view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "PriceDetailProductFV")as!PriceDetailProductFV
            view.lblKey.attributedText = "app_total".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.textBlackColor)
            let totalAmount = sectionVM.cartpriceVM?.priceDetails?.filter({ $0.key == "Sub Total"})
            if totalAmount?.count ?? 0 > 0{
                view.lblValue.attributedText = (viewModel.controller.pickupSummaryDetails?.netPayable?.value ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor).setAlign(align: .right)
            }
            view.viewBack.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
            view.viewBack.layer.cornerRadius = 10
            return view
        
        default:
            return nil
        }
    }
}

//MARK:- TableView DataSource Method

extension PickAddressVC: UITableViewDataSource {
    
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.pickupSectionVM.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        let sectionVM = viewModel.pickupSectionVM[section]
        
        switch sectionVM.type {
            
        case .products:
            return sectionVM.productsVM?.count ?? 0
        case .price:
            return sectionVM.cartpriceVM?.priceDetails?.count ?? 0
            
        case .shippingGuideLine:
            return 0
        case .address:
            return 0
        case .coupon:
            return 0
        case .tax:
            return 0
        }
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let sectionVM = viewModel.pickupSectionVM[indexPath.section]
        
        switch sectionVM.type {
            
        case .products:
            let cell = tableView.dequeueReusableCell(withIdentifier: "ProductPickupAddressTableViewCell", for: indexPath) as! ProductPickupAddressTableViewCell
            cell.messagesDataDict = self.messagesDataDict
            cell.setupPickupSummaryView(viewModel: sectionVM.productsVM?[indexPath.row], pickupProductItems: viewModel.controller.pickupSummaryDetails?.productItems)
            cell.selectionStyle = .none
            cell.updateRowHeight = { [unowned self] rowHeight in
                UIView.setAnimationsEnabled(false)
                self.tableView.beginUpdates()
                self.tableView.endUpdates()
                UIView.setAnimationsEnabled(true)
                self.tableView.layoutSubviews()
                self.tableView.layoutIfNeeded()
            }
            cell.layoutBottomTable.constant = 10
            if indexPath.row == (sectionVM.productsVM?.count ?? 0)-1{
                cell.layoutBottomTable.constant = 5
            }
            return cell
        case .price:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PriceDetailsTableViewCell", for: indexPath) as! PriceDetailsTableViewCell
            guard let priceCellVM = sectionVM.cartpriceVM?.priceDetails else { return UITableViewCell()}
            cell.setupView(priceCellVM: priceCellVM[indexPath.row])
            cell.selectionStyle = .none
            return cell
        case .shippingGuideLine:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PriceDetailsTableViewCell", for: indexPath) as! PriceDetailsTableViewCell
            guard let priceCellVM = sectionVM.cartpriceVM?.priceDetails else { return UITableViewCell()}
            cell.setupView(priceCellVM: priceCellVM[indexPath.row])
            cell.selectionStyle = .none
            return cell
        case .address:
            return UITableViewCell()
        case .coupon:
            return UITableViewCell()
        case .tax:
            return UITableViewCell()
        }
    }
}


//MARK:- ViewModel Delegate Methods

extension PickAddressVC: PickupCartListViewModelDelegate {
    func pickupSummary(_viewModel: PickupCartListViewModel, didPickupCheckoutSucessfully message: String) {
        Utils.hideLoading()
        let storyboard = AppStoryboard.PaymentDetails.instance
        let paymentCheckoutVC = storyboard.instantiateViewController(withIdentifier: "PaymentCheckoutViewController") as!  PaymentCheckoutViewController
        paymentCheckoutVC.checkoutType = .pickupCheckout
        paymentCheckoutVC.productType = .physicalproductforPickup
        let filteredMessages = self.messagesDataDict.filter {
            $0.value.trimmingCharacters(in: .whitespacesAndNewlines) != ""
        }
        paymentCheckoutVC.messagesDataDict = filteredMessages
        self.navigationController?.pushViewController(paymentCheckoutVC, animated: true)
        
    }
    
    func pickupSummery(_viewModel: PickupCartListViewModel, didGetPickupCartListSucessfully message: String) {
        Utils.hideLoading()
        setupBottomView(netPay: viewModel.controller.pickupSummaryDetails?.netPayable)
        tableView.reloadData()
    }
    
    func pickupSummery(_viewModel: PickupCartListViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
    }
    
    
}


//MARK:- Delegate

extension PickAddressVC: SelectTimeSlotDelegate {
    func fetchTimeSlot(addressModel: PickUpAddressCellViewModel?, slotModel: TimeSlots?) {
        print("Fetch..")
        
    }
}
extension PickAddressVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
extension PickAddressVC: PriceDetailBottomViewDelegate {
    func didScrollToViewDetail() {
       // scrollToViewDetail()
    }
    
    func didTapOnProceedButton() {
        //checkoutSummary()
        pickupSlots()
    }
//    func scrollToViewDetail(){
//        DispatchQueue.main.async {
//            let indexPath = IndexPath(row: 0, section: 4)
//            self.tableView.scrollToRow(at: self.viewDetailIndexPath ?? indexPath, at: .middle, animated: true)
//        }
//    }
}
