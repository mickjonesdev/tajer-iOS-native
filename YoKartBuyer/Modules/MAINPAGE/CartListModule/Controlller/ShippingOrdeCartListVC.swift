import UIKit
import Network
import CarbonKit
extension UITableView{
    func removeAllSpace(){
        self.estimatedSectionFooterHeight = 0.0
        self.estimatedSectionHeaderHeight = 0.0
        self.sectionFooterHeight = 0.0
        self.sectionHeaderHeight = 0.0
        if #available(iOS 15.0, *) {
            self.sectionHeaderTopPadding = 0
        } else {
            // Fallback on earlier versions
        }
    }
}
enum DeliveryOptionsType {
    
    case shipping
    case pickup
    
    var type: Int {
        switch self {
         case .shipping:
            return 2
        case .pickup:
            return 1
        }
    }
}
enum SelectOptionsType {
    
    case CommingSoonProduct
    case GeneralProduct
    
    var type: Int {
        switch self {
         case .CommingSoonProduct:
            return 4
        case .GeneralProduct:
            return 5
        }
    }
}
protocol UpdateMainCartUIDelegate:AnyObject {
    func didHideHeader(isHidden:Bool)
}

class ShippingOrdeCartListVC: BaseVC {
   
    //MARK:- IBOulets
    //@IBOutlet weak var viewBottom: UIView!
    //@IBOutlet weak var lblViewDetail: UILabel!
    //@IBOutlet weak var lblAmount: UILabel!
    @IBOutlet weak var tableView: UITableView!
    //@IBOutlet weak var payAmountBottomView: CustomButton!
    @IBOutlet weak var bottomViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var emptyView: UIView!
    @IBOutlet weak var cartEmptyLbl: UILabel!
    @IBOutlet weak var continoueBtn: MSBButton!
    var carbonTabSwipeNavigation: CarbonTabSwipeNavigation?
    var selectedPreOrder:SelectOptionsType?
    var viewDetailIndexPath:IndexPath?
    @IBOutlet weak var priceDetailBottomView: PriceDetailBottomView!
    @IBOutlet weak var bottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var tableBottom: NSLayoutConstraint!
    
    
    //MARK:- Variables
    lazy var viewModel: CartListViewModel = { [unowned self] in
        return CartListViewModel(withDelegate: self)
        }()
    var nonDeliverable:((_ height:CGFloat)->(CGFloat))?
    var availabel:((_ height:CGFloat)->(CGFloat))?
    var preorderType: Int?
    var availableCount: Int = 0
    var notAvailableCount: Int = 0
    var saveForLaterCount: Int = 0
    var isAllProductsChecked = false
    var selectedCheckedIds : [String:String] = [:]
    weak var updateBagItemCount:UpdateBagItemCount?
    weak var updateMainCartUIDelegate:UpdateMainCartUIDelegate?
    var bottomConstant = 0.0
    var newAddressCellVMs: AddressCellVM?
    var messagesDataDict : [String:String] = [:]
    var isChecked: Bool?
    var shippingMethodsDic: [String: Any] = [:]
    var isUseWalletMoney: Bool = false
    var cardIndexToRemove = 0
    var creditCardFormVM = CreditCardFormModel()
    var isPaymentSummaryFetchSucessfully: Bool = false
    var checkoutType: CheckoutType? = .shippingCheckout
    var isBillingAddressSame = true
    var errorInSettingShipping = false
    var isApplyCoupon = false

    override func viewDidLoad() {
        super.viewDidLoad()
       // NotificationCenter.default.addObserver(self, selector: #selector(didupallChecks(notification:)), name: NSNotification.Name("allProduct"), object: nil)

           NotificationCenter.default.addObserver(self,
                                                  selector: #selector(didUpdateChecks(notification:)),
                                                  name: NSNotification.Name("Sel_Unsel_prod"),
                                                  object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self._refreshData), name: .YKUserSucessLogin, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.didUpdateMessages(notification:)), name: NSNotification.Name("updateMessage"), object: nil)
//        self.tableView.backgroundColor = .white
//        self.navigationController?.isToolbarHidden = false
//        self.navigationController?.setToolbarHidden(false, animated: false)
//        self.tabBarController?.tabBar.isHidden = false
        self.emptyView.backgroundColor = .lightGrayColor
        self.bottomConstraint.constant = bottomConstant
//        let tabBarHeight = tabBarController?.tabBar.frame.height ?? 0
//        let safeAreaBottom = view.safeAreaInsets.bottom
//        let totalHeight = tabBarHeight + safeAreaBottom
//        tableBottom.constant = totalHeight
        self.tableView.removeAllSpace()
        _setUpcartEmptyView()
        _registertableViewCell()
     //   viewModel.fetchCartListing(type: 2, product: 4)
        self.setupViewDetail()
        self.tableView.reloadData()
        viewDidLayoutSubviews()
        priceDetailBottomView.payAmountBottomView.btnPayAmount.backgroundColor = UIColor.buttonbagroundColor.withAlphaComponent(0.5)
        priceDetailBottomView.payAmountBottomView.btnPayAmount.isUserInteractionEnabled = false
    }
   
    @objc func _refreshData() {
        Utils.showLoading()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.apiCalls()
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
        self.tableView.reloadData()
        viewDidLayoutSubviews()
    }

    func isSelectAll(isSelected: Bool) {
        selectedShippingIndex = 0
        isAllProductsChecked = isSelected
        
        let sectionVM = viewModel.cartSectionVms.filter { $0.type == .avilable }
        
        for i in 0..<sectionVM.count {
            for j in 0..<(sectionVM[i].cellViewModels?.count ?? 0) {
                sectionVM[i].cellViewModels?[j].isSelected = isSelected
                if let productId = sectionVM[i].cellViewModels?[j].selproductId {
                    let key = "condition_ids[\(productId)]"
                    if isSelected {
                        selectedCheckedIds[key] = productId
                    } else {
                        selectedCheckedIds.removeValue(forKey: key)
                    }
                }
            }
        }
        viewModel.fetchCartListing(type: 2, product: preorderType ?? 4,fulfilmentType: DeliveryOptionsType.shipping.type,conditionType: "\(preorderType ?? 4)", condition: selectedCheckedIds,shippingMethodsDic: shippingMethodsDic,isAllProductSelected: isAllProductsChecked)
        self.tableView.reloadData()
        viewDidLayoutSubviews()
    }
//                  if let productId = sectionVM[i].cellViewModels?[j].selproductId {
//                      let key = "condition_ids[\(productId)]"
//                      selectedCheckedIds[key] = productId
//                  }
//              }
//          }
//
//          self.tableView.reloadData()
//
//    }
//


    @objc func didUpdateChecks(notification: Notification) {
        if let userInfo = notification.userInfo as? [String: Any],
           let notificationData = userInfo["data"] as? [String: Any],
           let id = notificationData["id"] as? String {

            let is_selected = notificationData["is_selected"] as? Bool ?? false
            print("ID: \(id), is_selected: \(is_selected)")

            if is_selected {
                let sectionVM = viewModel.cartSectionVms.filter { $0.type == .avilable }
                for i in 0..<sectionVM.count {
                    for j in 0..<(sectionVM[i].cellViewModels?.count ?? 0) {
                        if sectionVM[i].cellViewModels?[j].selproductId == id {
                            sectionVM[i].cellViewModels?[j].isSelected = false
                            if let productId = sectionVM[i].cellViewModels?[j].selproductId {
                                let key = "condition_ids[\(productId)]"
                               // selectedCheckedIds[key] = productId
                                selectedCheckedIds.removeValue(forKey: key)
                            }
                        }
                    }
                }
                self.tableView.reloadData()
                viewDidLayoutSubviews()
                isAllProductsChecked = false
            } else {
                var isAllSelected = true
                let sectionVM = viewModel.cartSectionVms.filter { $0.type == .avilable }
                for i in 0..<sectionVM.count {
                    for j in 0..<(sectionVM[i].cellViewModels?.count ?? 0) {
                        if sectionVM[i].cellViewModels?[j].selproductId == id {
                            sectionVM[i].cellViewModels?[j].isSelected = true
                            if let productId = sectionVM[i].cellViewModels?[j].selproductId {
                                let key = "condition_ids[\(productId)]"
                                selectedCheckedIds[key] = productId
                            }
                            
                        }
                        if sectionVM[i].cellViewModels?[j].isSelected == false {
//                            if let productId = sectionVM[i].cellViewModels?[j].selproductId {
//                                let key = "condition_ids[\(productId)]"
//                                selectedCheckedIds[key] = productId
//                            }
                            isAllSelected = false
                        }
                    }
                }
                self.tableView.reloadData()
                viewDidLayoutSubviews()
                isAllProductsChecked = isAllSelected
               // isSelectAll(isSelected: isAllSelected)
               
            }
        } else {
            print("⚠️ Notification parsing failed: \(notification.userInfo ?? [:])")
        }
        NotificationCenter.default.post(
            name: NSNotification.Name("allProduct"),
            object: nil,
            userInfo: ["is_selected": isAllProductsChecked]
        )
    }

    

    func setupBottomView(amount: String, buttonTitle: String){
        self.priceDetailBottomView.delegate = self
        self.priceDetailBottomView.setupViewDetail(amount: amount, buttonTitle: buttonTitle)
    }
    func setupViewDetail(){
       
//        self.viewBottom.ticketView()
//        let amount = viewModel.cartItemsDetailsVM?.netPayable?.value
//        self.lblViewDetail.attributedText = "app_view_detail".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 11.0)!).addForgroundColor(.buttonbagroundColor)
//
//        self.lblAmount.attributedText = "\(amount ?? "")".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
//        self.lblViewDetail.isUserInteractionEnabled = true
//        self.lblViewDetail.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.didTapOnViewDetail(tapGesture:))))
//        self.setupBottomView(amount: viewModel.cartItemsDetailsVM?.netPayable?.value ?? "", buttonTitle: "app_place_order".localized)
        

        let amount = self.viewModel.controller.paymentSummaryDetails?.netPayable?.value ?? ""
        if amount.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            priceDetailBottomView.priceBackView.isHidden = true
            priceDetailBottomView.priceLeading.constant = -50
        } else {
            priceDetailBottomView.priceBackView.isHidden = false
            priceDetailBottomView.priceLeading.constant = 20
        }

        self.setupBottomView(amount: self.viewModel.controller.paymentSummaryDetails?.netPayable?.value ?? "", buttonTitle: "app_place_order".localized)
    }
    @objc func didTapOnViewDetail(tapGesture:UITapGestureRecognizer){
        self.scrollToViewDetail()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        apiCalls()
    }

    override func viewWillDisappear(_ animated: Bool) {
        isChecked = false
        viewModel.controller.errorMsg = ""
    }
    
    override func viewDidLayoutSubviews() {
        DispatchQueue.main.async {
            self.tableView.layoutIfNeeded()
        }
    }
    
    func apiCalls() {
        isChecked = false
        checkMarkToggled(ShippingGuidLineTVC(),isChecked: false)
        Utils.showListingLoading(forTargetVC: self)

        preorderType = selectedPreOrder?.type ?? SelectOptionsType.GeneralProduct.type
        if let preorderType = selectedPreOrder?.type {
            viewModel.fetchCartListing(type: 2, product: preorderType,fulfilmentType: DeliveryOptionsType.shipping.type,conditionType: "\(preorderType)", condition: selectedCheckedIds,shippingMethodsDic: shippingMethodsDic,isAllProductSelected: isAllProductsChecked)
        } else {
            viewModel.fetchCartListing(type: 2, product: 0,fulfilmentType: DeliveryOptionsType.shipping.type,conditionType: "0", condition: selectedCheckedIds,shippingMethodsDic: shippingMethodsDic,isAllProductSelected: isAllProductsChecked)
        }
        
        
    }
    private func setupBottomView() {
        // ADDED CHECK FOR DIABLE PICKUP TAB
        if viewModel.selectedItemType == "" || viewModel.selectedItemType == "0" {
            carbonTabSwipeNavigation?.carbonSegmentedControl?.isUserInteractionEnabled = false
            carbonTabSwipeNavigation?.pagesScrollView?.isScrollEnabled = false
        } else {
            carbonTabSwipeNavigation?.carbonSegmentedControl?.isUserInteractionEnabled = false
            carbonTabSwipeNavigation?.pagesScrollView?.isScrollEnabled = true
        }
        
        let avliableProducts = viewModel.cartSectionVms.first(where: {$0.type == .avilable})
        if avliableProducts == nil {
            priceDetailBottomView.isHidden = true
            bottomViewHeightAnchor.constant = 0
            Utils.hideLoading()
            let offset = tableView.contentOffset
            tableView.reloadData()
            tableView.layoutIfNeeded()
            tableView.setContentOffset(offset, animated: true)
        } else {
            if avliableProducts?.cellViewModels?.count == 0 {
                priceDetailBottomView.isHidden = true
                bottomViewHeightAnchor.constant = 0
            } else {
                _setupCustomView()
                priceDetailBottomView.isHidden = /*false*/ true
//                bottomViewHeightAnchor.constant = 80
                bottomViewHeightAnchor.constant = 0
            }
            Utils.hideLoading()
            let offset = tableView.contentOffset
            tableView.reloadData()
            tableView.layoutIfNeeded()
            tableView.setContentOffset(offset, animated: true)
        }
    }
    
    private func _setUpcartEmptyView(){
        cartEmptyLbl.attributedText = "app_your_cart_is_empty".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansExtraBold, size: 16.0)!)
        continoueBtn.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
//        continoueBtn.setTitle("app_shop_now".localized, for: .normal)
        continoueBtn.setTitle("When you add products, they’ll appear here.", for: .normal)
        continoueBtn.isHidden = true
        continoueBtn.setTitleColor(UIColor.darkGray, for: .normal)
//        continoueBtn.backgroundColor = UIColor.buttonbagroundColor
        continoueBtn.backgroundColor = UIColor.clear
    }
    
    
    private func _setupView() { //_setupView
        
        guard let avliable = viewModel.cartSectionVms.first(where: {$0.type == .avilable}) else { return }
        _setupCustomView()
        if avliable.cellViewModels?.count != 0 {
            priceDetailBottomView.isHidden = /*false*/ true
//            bottomViewHeightAnchor.constant = 80
            bottomViewHeightAnchor.constant = 0
        } else {
            priceDetailBottomView.isHidden = true
            bottomViewHeightAnchor.constant = 0
            Utils.showListingLoading(forTargetVC: self)
            viewModel.fetchCartListing(type: DeliveryOptionsType.shipping.type, product: preorderType ?? 0)
        }
    }
      
   
//    func scrollToViewDetail(){
//        DispatchQueue.main.async {
//            let indexPath = IndexPath(row: 0, section: 4)
//            self.tableView.scrollToRow(at: self.viewDetailIndexPath ?? indexPath, at: .middle, animated: true)
//        }
//    }
    private func _setupCustomView() {
//        let amount = viewModel.cartItemsDetailsVM?.netPayable?.value
//        payAmountBottomView.btnPayAmount.setTitle("\("app_proceed_to_payment".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor)))", for: .normal)
//
//        payAmountBottomView.btnPayAmount.addTarget(self, action: #selector(payAmtBtnPress), for: .touchUpInside)
     //   self.setupViewDetail()
    }
    
    func scrollToBottom(){
        DispatchQueue.main.async {
            let indexPath = IndexPath(row: 0, section: (self.viewModel.cartSectionVms.count - 1))
            self.tableView.scrollToRow(at: indexPath, at: .bottom, animated: true)
        }
    }
    
    func scrollToSaveForLater(){
        DispatchQueue.main.async {
        if let section = self.viewModel.cartSectionVms.firstIndex(where: { $0.type == .saveforLater }) {
            let indexPath = IndexPath(row: 0, section: section)
            self.tableView.scrollToRow(at: indexPath, at: .bottom, animated: true)
        }
        }
    }
    func scrollToUp(){
        DispatchQueue.main.async {
            let indexPath = IndexPath(row: 0, section: 0)
            self.tableView.scrollToRow(at: indexPath, at: .bottom, animated: true)
        }
    }
    func shakeTableView(){
        self.scrollToBottom()
        DispatchQueue.main.asyncAfter(deadline: .now()+0.5){
            self.scrollToUp()
        }
        self.tableView.reloadData()
        viewDidLayoutSubviews()
    }
    
    @objc func payAmtBtnPress(_sender: UIButton) {
        
        
        if UserDeafultData.loginToken != nil {
            
            let avliableProduct = viewModel.cartSectionVms.first(where: {$0.type == .avilable})
            
            if let avliableCartProduct = avliableProduct?.cellViewModels , avliableCartProduct.count != 0 {
                let physicalProducts = avliableCartProduct.first(where:  { $0.isPhysicalProduct == "1" })
                
                if physicalProducts?.isPhysicalProduct != nil {
                    openAddressListPage(isBillingAddress: false, preOrder: preorderType ?? 0)
                } else {
                    openAddressListPage(isBillingAddress: true, preOrder: preorderType ?? 0)
                }
            } else {
                self.showAlert(message: "app_item_not_available_for_shipping_pickup_entire_order".localized)
            }
        } else {
            openLoginPage()
        }
    }
    
    @IBAction func continoueBtnPress(_ sender: Any) {
  
         
          tabBarController?.selectedIndex = 0
          
          if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
              appDelegate.setMainRootView()
          }
      }
    
    func  openLoginPage() {
        let storyboard = AppStoryboard.UserAuthentication.instance
        let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
        loginVC.hidesBottomBarWhenPushed = true
        loginVC.isComingfromCatPage = true
        let navigationVC = UINavigationController(rootViewController: loginVC)
        navigationVC.navigationBar.isHidden = true
        self.present(navigationVC, animated: true)
    }
    
    func openAddressListPage(isBillingAddress: Bool,preOrder:Int) {
//        guard (UserDeafultData.userEmail != "" && UserDeafultData.userEmail != nil) else {
//            self.showAlertWithOkCompliton(message: "app_please_add_email_to_proceed_further".localized) {
//                let storyboard = AppStoryboard.Profile.instance
//                let editPhoneVC = storyboard.instantiateViewController(withIdentifier: "UpdateMobileNumberVC") as! UpdateMobileNumberVC
//                editPhoneVC.isUpdatingEmailViaPhone = true
//                editPhoneVC.hidesBottomBarWhenPushed = true
//                self.navigationController?.pushViewController(editPhoneVC, animated: true)
//            }
//            return
//        }
        
        let storyboard = AppStoryboard.ShippingAddress.instance
        let userAddressListVC = storyboard.instantiateViewController(withIdentifier: "UserAddressListVC") as! UserAddressListVC
        userAddressListVC.selectedCheckedIds = selectedCheckedIds
        userAddressListVC.type = .isComingFromcartMode
        userAddressListVC.isBillingAddress = isBillingAddress
        userAddressListVC.preOrder = preOrder
        userAddressListVC.netAmount = viewModel.cartItemsDetailsVM?.netPayable
        userAddressListVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(userAddressListVC, animated: true)
    }
    
    func openshippingVC(isBillingAddress: Bool,preOrder:Int) {
//        let storyboard = AppStoryboard.ShippingAddress.instance
//        let userAddressListVC = storyboard.instantiateViewController(withIdentifier: "UserAddressListVC") as! UserAddressListVC
//        userAddressListVC.selectedCheckedIds = selectedCheckedIds
//        userAddressListVC.type = .isComingFromcartMode
//        userAddressListVC.isBillingAddress = isBillingAddress
//        userAddressListVC.preOrder = preOrder
//        userAddressListVC.netAmount = viewModel.cartItemsDetailsVM?.netPayable
//        userAddressListVC.hidesBottomBarWhenPushed = true
//        self.navigationController?.pushViewController(userAddressListVC, animated: true)
        
//        let storyboard = AppStoryboard.NewShippingModule.instance
//        let shippingVC = storyboard.instantiateViewController(withIdentifier: "ShippingViewController") as! ShippingViewController
//        shippingVC.billingAddress = newAddressCellVMs
//        shippingVC.preOrder = preOrder
//        shippingVC.selectedCheckedIds = selectedCheckedIds
//        shippingVC.shippingAddress = newAddressCellVMs
//        shippingVC.hidesBottomBarWhenPushed = true
//        self.navigationController?.pushViewController(shippingVC, animated: true)
        
        let storyboard = AppStoryboard.PaymentDetails.instance
        let paymentCheckoutVC = storyboard.instantiateViewController(withIdentifier: "PaymentCheckoutViewController") as! PaymentCheckoutViewController
        paymentCheckoutVC.checkoutType = .shippingCheckout
        paymentCheckoutVC.productType = .physicalProductsforShipping
        paymentCheckoutVC.shippingAddress = newAddressCellVMs
        paymentCheckoutVC.billingAddress = newAddressCellVMs
        let filteredMessages = self.messagesDataDict.filter {
            $0.value.trimmingCharacters(in: .whitespacesAndNewlines) != ""
        }
        paymentCheckoutVC.messagesDataDict = filteredMessages
        paymentCheckoutVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(paymentCheckoutVC, animated: true)
    }
    
    private func _registertableViewCell() {
        tableView.register(UINib.init(nibName: "CartListTableViewCell", bundle: nil), forCellReuseIdentifier: "CartListTableViewCell")
        tableView.register(UINib.init(nibName: "SaveForLaterHeaderTableViewCell", bundle: nil), forCellReuseIdentifier: "SaveForLaterHeaderTableViewCell")
        tableView.register(UINib.init(nibName: "PriceInfoTableViewCell", bundle: nil), forCellReuseIdentifier: "PriceInfoTableViewCell")
        tableView.register(UINib.init(nibName: "PromoCodeTableViewCell", bundle: nil), forCellReuseIdentifier: "PromoCodeTableViewCell")
        tableView.register(UINib.init(nibName: "PriceDetailsTableViewCell", bundle: nil), forCellReuseIdentifier: "PriceDetailsTableViewCell")
        tableView.register(UINib.init(nibName: "CartEmptyTableViewCell", bundle: nil), forCellReuseIdentifier: "CartEmptyTableViewCell")
        tableView.register(UINib.init(nibName: "DefaultAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "DefaultAddressTableViewCell")
        tableView.register(UINib.init(nibName: "ShippingGuidLineTVC", bundle: nil), forCellReuseIdentifier: "ShippingGuidLineTVC")
        tableView.register(UINib.init(nibName: "ShippingTypeCell", bundle: nil), forCellReuseIdentifier: "ShippingTypeCell")
        tableView.register(UINib(nibName: "RewardPointsCell", bundle: nil), forCellReuseIdentifier: "RewardPointsCell")
        tableView.register(UINib(nibName: "PaymentWalletCell", bundle: nil), forCellReuseIdentifier: "PaymentWalletCell")
        tableView.register(UINib(nibName: "AddCardFormTableViewCell", bundle: nil), forCellReuseIdentifier: "AddCardFormTableViewCell")
        tableView.register(UINib(nibName: "CardDetailCell", bundle: nil), forCellReuseIdentifier: "CardDetailCell")
        tableView.register(UINib(nibName: "PaymentMethodCell", bundle: nil), forCellReuseIdentifier: "PaymentMethodCell")
        tableView.register(UINib(nibName: "PaymentSummaryHeaderViewCell", bundle: nil), forCellReuseIdentifier: "PaymentSummaryHeaderViewCell")
        tableView.register(UINib(nibName: "PriceDetailProductFV", bundle: nil), forHeaderFooterViewReuseIdentifier: "PriceDetailProductFV")
        tableView.register(UINib(nibName: "LoaderTableCell", bundle: nil), forCellReuseIdentifier: "LoaderTableCell")
        tableView.register(UINib(nibName: "PlaceOrderButtonCell", bundle: nil), forCellReuseIdentifier: "PlaceOrderButtonCell") 

        
        tableView.register(SaveLaterTableViewCell.nib, forCellReuseIdentifier: SaveLaterTableViewCell.identifier)
        tableView.register(PriceDetailWithHeaderFooterCell.nib, forCellReuseIdentifier: PriceDetailWithHeaderFooterCell.identifier)
    }
    
}


//MARK:- TableView Delegate Method

extension ShippingOrdeCartListVC: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
       
        let sectionVMType = viewModel.cartSectionVms[indexPath.section].type
        
        switch sectionVMType {
            
        case .nonDeliverable:
//            self.nonDeliverable = { [] height in
//                return height
//            }
            self.tableView.rowHeight = UITableView.automaticDimension
            return UITableView.automaticDimension
        case .avilable:
//            self.availabel = { [] height in
//                return height
//            }
            self.tableView.rowHeight = UITableView.automaticDimension
            return UITableView.automaticDimension
        case .address:
//            self.availabel = { [] height in
//                return height
//            }
//            self.tableView.rowHeight = UITableView.automaticDimension
            return UITableView.automaticDimension
        case .saveforLater:
            self.tableView.rowHeight = UITableView.automaticDimension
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
        case .tax:
            return UITableView.automaticDimension
        case .shippingGuideLine:
            return UITableView.automaticDimension
        case .deliveryType:
            return UITableView.automaticDimension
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
                else if isUseWalletMoney {
                    return UITableView.automaticDimension
                }
                else {
                    return UITableView.automaticDimension
                }
            }
            else if isUseWalletMoney {
                return UITableView.automaticDimension
            }
            else {
                return UITableView.automaticDimension
            }

        case .loader:
            if viewModel.controller.errorMsg == "" {
                return 50
            }
            else {
                return CGFloat.leastNonzeroMagnitude
            }
        case .placeOrderButton:
//            let cellHeight = 80.0
//            let tabBarHeight = tabBarController?.tabBar.frame.height ?? 0
//            let safeAreaBottom = view.safeAreaInsets.bottom
//            let totalHeight = tabBarHeight + safeAreaBottom + cellHeight
            return UITableView.automaticDimension
        }
        
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        let sectionVMType = viewModel.cartSectionVms[section].type
        let hasWallet = viewModel.cartSectionVms.contains(where: { $0.type == .walletMoney })
        let hasActivePlugins = viewModel.cartSectionVms.contains(where: { $0.type == .activePlugins })
                
        if sectionVMType == .address || sectionVMType == .addPromoCode || sectionVMType == .priceDetailsArray || sectionVMType == .saveforLater {
            return 50
        }
        else if sectionVMType == .walletMoney && hasWallet && hasActivePlugins  {
//            return isUseWalletMoney == true ? 0.0 : 45.0
            return 45.0
        }
        else if sectionVMType == .activePlugins && hasWallet == false && hasActivePlugins == true  {
            return 45.0
        }
        else if sectionVMType == .walletMoney && hasWallet == true && hasActivePlugins == false  {
            return 45.0
        }
        else {
            return CGFloat.leastNonzeroMagnitude
        }
    }
}

extension ShippingOrdeCartListVC: ShippingViewCellDelegate {
    
    func checkMarkToggled(_ cell: ShippingGuidLineTVC, isChecked: Bool) {
        self.isChecked = isChecked
        
        // Update the button's background color and interaction state based on isChecked
        let buttonBackgroundColor = isChecked ? UIColor.buttonbagroundColor : UIColor.buttonbagroundColor.withAlphaComponent(0.5)
        priceDetailBottomView.payAmountBottomView.btnPayAmount.backgroundColor = buttonBackgroundColor
        priceDetailBottomView.payAmountBottomView.btnPayAmount.isUserInteractionEnabled = isChecked
    }
}


//MARK:- TableView DataSource Method

extension ShippingOrdeCartListVC: UITableViewDataSource {
    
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
        case .address:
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
            
            return avliableProducts.count == 0 && notAvliableProducts.count == 0 ? 0 : 1
            
        case .priceDetailsArray:
           return viewModel.cartSectionVms[section].priceDetails?.count ?? 0
//            let avliableProducts = viewModel.cartSectionVms.first(where: {$0.type == .avilable})?.cellViewModels
//            return avliableProducts?.count == 0 ? 0 :  1//viewModel.cartItemsDetailsVM?.priceDetail?.count ?? 0
        case .emptyCartView:
            return 1
        case .tax:
            return 1
        case .shippingGuideLine:
            return 1
        case .deliveryType:
            return 1
        case .rewardsPoints:
            return 1
        case .walletMoney:
            return 1
        case .addCardForm:
            return 1
        case .saveCardList:
            return sectionVm.saveCard?.count ?? 0
        case .activePlugins:
//            if isUseWalletMoney {
//                return 0
//            } else {
                 return sectionVm.paymentGateways?.count ?? 0
//            }
        case .loader:
            return 1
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
            cell.contentView.layoutIfNeeded()
            cell.contentView.layoutSubviews()
            return cell.contentView
        case .addPromoCode , .address ,.priceDetailsArray:
            cell.setupView(type: sectionVMType.type)
            cell.contentView.layoutIfNeeded()
            cell.contentView.layoutSubviews()
            return cell.contentView
        case .walletMoney,.saveCardList,.activePlugins:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PaymentSummaryHeaderViewCell") as! PaymentSummaryHeaderViewCell
            cell.addNewCardBtn.isHidden = true
            cell.hedareLabel.isHidden = false
            cell.hedareLabel.text = "app_choose_payment_method".localized
            return cell.contentView
        default:
            return nil
        }
        
        
    }
    
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let sectionVM = viewModel.cartSectionVms[section]
        switch sectionVM.type {
        case .priceDetailsArray:
            let view = tableView.dequeueReusableHeaderFooterView(withIdentifier: "PriceDetailProductFV")as!PriceDetailProductFV
            view.lblKey.attributedText = "app_total".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
            let totalAmount = sectionVM.priceDetails?.filter {
                if let key = $0.key {
                    return key.contains("Sub Total")
                }
                return false
            }
            if totalAmount?.count ?? 0 > 0{
                view.lblValue.attributedText = (self.viewModel.controller.paymentSummaryDetails?.netPayable?.value ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor).setAlign(align: .right)
            }
            view.viewBack.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
            view.viewBack.layer.cornerRadius = 10
            return view
        case .placeOrderButton:
            let view = UIView(frame: .zero)
            tableView.tableFooterView = view
            return view
        default:
            return nil
        }
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        
        let sectionVM = viewModel.cartSectionVms[section]
        switch sectionVM.type {
        case .priceDetailsArray:
            let totalAmount = sectionVM.priceDetails?.filter {
                if let key = $0.key {
                    return key.contains("Sub Total")
                }
                return false
            }
            if totalAmount?.count ?? 0 > 0{
                return 75
            }
            return .leastNonzeroMagnitude
        case .placeOrderButton:
            return .leastNonzeroMagnitude
        default:
            return .leastNonzeroMagnitude
        }
    }


    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let sectionItemVM = viewModel.cartSectionVms[indexPath.section]
        let sectionVMType = sectionItemVM.type
        
        switch sectionVMType {
            
        case .nonDeliverable:
            let cell = tableView.dequeueReusableCell(withIdentifier: "CartListTableViewCell", for: indexPath) as! CartListTableViewCell
            cell.avliableItemDelegate = self
            cell.optionsType = .shipping
            cell.notAvliableItemDelegate = self
            cell.deleteProductsCartDelegate = self
            // cell.setupTableviewData(cellType: .nonDeliverable, cartItemCellVM: sectionItemVM.cellViewModels ?? [], type: DeliveryOptionsType.shipping, product: SelectOptionsType.CommingSoonProduct)
            cell.setupTableviewData(cellType: .nonDeliverable, cartItemCellVM: sectionItemVM.cellViewModels ?? [], type: DeliveryOptionsType.shipping, product: preorderType ?? 0)
            cell.updateRowHeight = { [unowned self] rowHeight in
                UIView.setAnimationsEnabled(false)
                self.tableView.beginUpdates()
                self.tableView.endUpdates()
                UIView.setAnimationsEnabled(true)
            }
            cell.selectionStyle = .none
            return cell
            
        case .avilable:
            let cell = tableView.dequeueReusableCell(withIdentifier: "CartListTableViewCell", for: indexPath) as! CartListTableViewCell
            
            cell.avliableItemDelegate = self
            cell.notAvliableItemDelegate = self
            cell.deleteProductsCartDelegate = self
            cell.optionsType = .shipping
            cell.regulerOptionSelected = preorderType
            cell.isAllDeliveryOptionSelected = isAllProductsChecked
            cell.productShipingModelArray = viewModel.controller.shippingSummeryDetails?.productItems?.first?.data
            // cell.setupTableviewData(cellType: .avilable, cartItemCellVM: sectionItemVM.cellViewModels ?? [], type: DeliveryOptionsType.shipping, product: SelectOptionsType.CommingSoonProduct)
            
            cell.setupTableviewData(cellType: .avilable, cartItemCellVM: sectionItemVM.cellViewModels ?? [], type: DeliveryOptionsType.shipping, product: preorderType ?? 0)
            cell.aviuableData =  viewModel.cartItemsDetailsVM?.products?.available?.count ?? 0
            cell.messagesDataDict = self.messagesDataDict
            cell.selectionStyle = .none
            cell.updateRowHeight = { [unowned self] rowHeight in
                UIView.setAnimationsEnabled(false)
                self.tableView.beginUpdates()
                self.tableView.endUpdates()
                UIView.setAnimationsEnabled(true)
            }
            cell.addCommentAct = { selProId in
                let cartStoryboard = UIStoryboard(name: "Cart", bundle: nil)
                let addCommentVC = cartStoryboard.instantiateViewController(withIdentifier: "AddCommentVC") as! AddCommentVC
                addCommentVC.modalPresentationStyle = .overCurrentContext
                addCommentVC.idSelProd = selProId
                addCommentVC.messagesDataDict = self.messagesDataDict
                self.tabBarController?.present(addCommentVC, animated: true)
            }
            cell.tableView.reloadData()
            cell.layoutSubviews()
            cell.layoutIfNeeded()
            return cell
        case .address:
            let defaultCell = tableView.dequeueReusableCell(withIdentifier: "DefaultAddressTableViewCell", for: indexPath) as! DefaultAddressTableViewCell
            defaultCell.mainView.shadowOpacity = 0
            guard let newAddressCellVMs = sectionItemVM.address.map({AddressCellVM(address: $0)}) else {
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
            
        case .saveforLater:
            let cell = tableView.dequeueReusableCell(withIdentifier: SaveLaterTableViewCell.identifier, for: indexPath) as! SaveLaterTableViewCell
            cell.avliableItemDelegate = self
            cell.saveforLaterItemDelegate = self
            cell.optionsType = .forPickupOnly
            cell.deleteProductsCartDelegate = self
            cell.setupTableviewData(cellType: .saveforLater, cartItemCellVM: sectionItemVM.cellViewModels ?? [], type: DeliveryOptionsType.pickup, prodct: preorderType ?? 0)
            cell.tableView.reloadData()
            cell.tableView.layoutSubviews()
            cell.tableView.layoutIfNeeded()
            cell.selectionStyle = .none
            //            cell.updateRowHeight = { [unowned self] rowHeight in
            //                UIView.setAnimationsEnabled(false)
            //                self.tableView.beginUpdates()
            //                self.tableView.endUpdates()
            //                UIView.setAnimationsEnabled(true)
            //            }
            cell.layoutIfNeeded()
            cell.layoutSubviews()
            return cell
        case .cartPrice:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PriceInfoTableViewCell", for: indexPath) as! PriceInfoTableViewCell
            cell.selectionStyle = .none
            return cell
        case .addPromoCode:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PromoCodeTableViewCell", for: indexPath) as! PromoCodeTableViewCell
            cell.removeBtn.tag = indexPath.row
            cell.isRemovePromoCode = { isRemove in
                self.removePromoCode()
            }
            cell.isApplyPromoCode = { couponCode in
                self.isApplyCoupon = true
                self.applyPromoCode(code: couponCode)
            }
            cell.setupView(coupons: sectionItemVM)
            cell.selectionStyle = .none
            return cell
        case .showSaveforLaterItems:
            let cell = tableView.dequeueReusableCell(withIdentifier: "SaveForLaterHeaderTableViewCell") as! SaveForLaterHeaderTableViewCell
            let avliableProducts = viewModel.cartSectionVms.first(where: {$0.type == .saveforLater})?.cellViewModels ?? []
            cell.setupView(cellTYpe: .saveForLaterHeader, count: avliableProducts.count)
            cell.selectionStyle = .none
            return cell
            
            //        case .priceDetails:
            //
            //            let cell = tableView.dequeueReusableCell(withIdentifier: PriceDetailWithHeaderFooterCell.identifier) as! PriceDetailWithHeaderFooterCell
            //            cell.setupCellUI(cartItemsDetailsVM: viewModel.controller.paymentSummaryDetails)
            //
            //            self.viewDetailIndexPath = indexPath
            //            cell.selectionStyle = .none
            //            cell.mainHeader.isHidden = true
            //            cell.mainHeaderHeight.constant = 0
            //            cell.leading = 15.0
            //            cell.trailing = 15.0
            //            cell.updateRowHeight = { [unowned self] rowHeight in
            //                UIView.setAnimationsEnabled(false)
            //                self.tableView.beginUpdates()
            //                self.tableView.endUpdates()
            //                UIView.setAnimationsEnabled(true)
            //            }
            //            return cell
        case .emptyCartView:
            let cell = tableView.dequeueReusableCell(withIdentifier: "CartEmptyTableViewCell") as! CartEmptyTableViewCell
            cell.selectionStyle = .none
            cell.didClickOnShowNow = {[weak self] in
                guard let `self` = self else { return }
                self.tabBarController?.selectedIndex = 0
                
                if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
                    appDelegate.setMainRootView()
                }
            }
            return cell
        case .tax:
            let cell = tableView.dequeueReusableCell(withIdentifier: "SaveForLaterHeaderTableViewCell") as! SaveForLaterHeaderTableViewCell
            cell.setupView(type: .tax)
            return cell
        case .shippingGuideLine:
            guard let shippingGuide = sectionItemVM.shippingGuidelines else {
                print("No shipping guidelines data available.")
                return UITableViewCell() // This will avoid crashing but no cell will appear
            }
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "ShippingGuidLineTVC", for: indexPath) as! ShippingGuidLineTVC
            cell.selectionStyle = .none
            cell.delegate = self
            if let htmlContent = shippingGuide.epageContent?.convertHTMLToAttributedString() {
                cell.shippingDecriptionLbl.attributedText = htmlContent
            } else {
                cell.shippingDecriptionLbl.text = "No description available."
            }
            cell.leading.constant = 15
            cell.trailing.constant = 15
            cell.headerLeading.constant = 15
            cell.headerTrailing.constant = 15
            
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
            
        case .deliveryType:
            let shippingTypeCell = tableView.dequeueReusableCell(withIdentifier: "ShippingTypeCell", for: indexPath) as! ShippingTypeCell
            //            let selectedShipping = sectionItemVM.deliveryType?.data?.filter({ element in
            //                 return element.service_code == shippingSelectedValue
            //            }).first
            shippingTypeCell.productsType = selectedPreOrder?.type ?? 5
            if (sectionItemVM.deliveryType?.data?.count ?? 0) > 0 {
                shippingTypeCell.selectedShipping = sectionItemVM.deliveryType?.data?[selectedShippingIndex]
            }
            shippingTypeCell.errorInSettingShipping = errorInSettingShipping
            shippingTypeCell.errorMsg = viewModel.controller.errorMsg
            shippingTypeCell.setupView(cartShopProductsVM: sectionItemVM.deliveryType?.data ?? [])
            shippingTypeCell.shippingCode = sectionItemVM.deliveryType?.code ?? ""
            shippingTypeCell.delegate = self
            shippingTypeCell.isShippingPluginActive = "1"
            shippingTypeCell.selectionStyle = .none
            return shippingTypeCell
            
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
            //            cell.cardView.layer.maskedCorners = isUseWalletMoney ? [.layerMaxXMaxYCorner,.layerMinXMaxYCorner] : []
            //            cell.cardView.layer.cornerRadius = isUseWalletMoney ? 10 : 0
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
            cell.cardView.layer.maskedCorners = (isSelectedCardPayment ?? false && sectionItemVM.paymentGateways?.count == 0) ? [] : [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
            cell.cardView.layer.cornerRadius = (isSelectedCardPayment ?? false && sectionItemVM.paymentGateways?.count == 0) ? 0 : 10
            cell.reloadTable = { [self] index in
                for (i,_) in (sectionItemVM.paymentGateways?[indexPath.row].tokens ?? []).enumerated() {
                    sectionItemVM.paymentGateways?[indexPath.row].tokens?[i].isSeletedPaymentMethod = false
                }
                sectionItemVM.paymentGateways?[indexPath.row].tokens?[index].isSeletedPaymentMethod = true
                self.tableView.reloadData()
                self.viewDidLayoutSubviews()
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
            cell.tableView.layoutSubviews()
            cell.tableView.layoutIfNeeded()
            
            cell.selectionStyle = .none
            return cell
            
        case .priceDetailsArray:
            guard let priceCellVM = sectionItemVM.priceDetails else { return UITableViewCell()}
            let priceDetailsCell = tableView.dequeueReusableCell(withIdentifier: "PriceDetailsTableViewCell", for: indexPath) as! PriceDetailsTableViewCell
            priceDetailsCell.setupView(priceCellVM: priceCellVM[indexPath.row])
            priceDetailsCell.selectionStyle = .none
            self.viewDetailIndexPath = indexPath
            priceDetailsCell.selectionStyle = .none
            

            if indexPath.row == priceCellVM.count - 1 && (viewModel.controller.paymentSummaryDetails?.isFreeDelCoupon == "1"  || viewModel.controller.cartupdateModel?.isFreeDelCoupon == "1") {
                priceDetailsCell.priceDetailKeyLbl.textColor = UIColor.systemGreen
//                priceDetailsCell.priceDetailValueLbl.textColor = UIColor.systemGreen
                priceDetailsCell.priceDetailValueLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14)
                let attributeString = NSMutableAttributedString(string: priceCellVM[indexPath.row].value ?? "")
                attributeString.addAttribute(.strikethroughStyle,
                                             value: NSUnderlineStyle.single.rawValue,
                                             range: NSMakeRange(0, attributeString.length))
                priceDetailsCell.priceDetailValueLbl.attributedText = attributeString
            }
            priceDetailsCell.mainView.layer.maskedCorners = (indexPath.row == 0) ?  [.layerMinXMinYCorner, .layerMaxXMinYCorner] : []
            priceDetailsCell.mainView.layer.cornerRadius = ( indexPath.row == 0) ? 10 : 0
            return priceDetailsCell
            
        case .loader:
            if viewModel.controller.errorMsg == "" {
                let loaderCell = tableView.dequeueReusableCell(withIdentifier: "LoaderTableCell", for: indexPath) as! LoaderTableCell
                loaderCell.contentView.backgroundColor = .clear
                loaderCell.backgroundColor = .clear
                loaderCell.activityIndicator.style = .large
                loaderCell.activityIndicator.startAnimating()
                return loaderCell
            }
            else {
                return UITableViewCell()
            }
            
        case .placeOrderButton:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PlaceOrderButtonCell", for: indexPath) as! PlaceOrderButtonCell
            cell.priceDetailBottomView.setupViewDetail(amount: self.viewModel.controller.paymentSummaryDetails?.netPayable?.value ?? "", buttonTitle: "app_place_order".localized)
            cell.delegate = self
            cell.priceDetailBottomView.payAmountBottomView.btnPayAmount.backgroundColor = (self.isChecked ?? false) ? UIColor.buttonbagroundColor : UIColor.buttonbagroundColor.withAlphaComponent(0.5)
            cell.priceDetailBottomView.payAmountBottomView.btnPayAmount.isUserInteractionEnabled = self.isChecked ?? false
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
            openAddressListPage(isBillingAddress: false, preOrder: preorderType ?? 0)
        case .addPromoCode:
//            let storyboard = AppStoryboard.OrderReview.instance
//            let popVc = storyboard.instantiateViewController(withIdentifier: "SelectCouponViewController") as!  SelectCouponViewController
//            popVc.modalPresentationStyle = .overFullScreen
//            popVc.delegate = self
//            self.navigationController?.present(popVc, animated: true, completion: nil)
            break
        case .showSaveforLaterItems:
            scrollToSaveForLater()
        case .priceDetailsArray:
            break
        case .emptyCartView:
            break
        case .address:
            openAddressListPage(isBillingAddress: false, preOrder: preorderType ?? 0)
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
                viewModel.fetchPaymentSummary(isWallet: 0,walletApplyChange: true, orderId: viewModel.controller.paymentSummaryDetails?.orderId ?? "", messagesDict: self.messagesDataDict)
            } else {
                let netAmount = viewModel.controller.paymentSummaryDetails?.orderNetAmount?.toDouble ?? 0.0
                let walletAmount = viewModel.controller.paymentSummaryDetails?.userWalletBalance?.toDouble ?? 0.0
                if netAmount < walletAmount {
                    let index = viewModel.cartSectionVms.enumerated().first(where: { $0.element.type == .activePlugins })?.offset ?? 0
                    viewModel.cartSectionVms.first(where: { $0.type == .activePlugins })?.paymentGateways?.first?.isSeletedPaymentMethod.toggle()
                    let indexPath = IndexPath(item: index, section: indexPath.section)
                    tableView.reloadRows(at: [indexPath], with: .none)
                }
                viewModel.fetchPaymentSummary(isWallet: 1,walletApplyChange: true, orderId: viewModel.controller.paymentSummaryDetails?.orderId ?? "", messagesDict: self.messagesDataDict)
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
            // unselect wallet if wallet available balance is higher than cart value if user wants to change payment method
            let netAmount = viewModel.controller.paymentSummaryDetails?.orderNetAmount?.toDouble ?? 0.0
            let walletAmount = viewModel.controller.paymentSummaryDetails?.userWalletBalance?.toDouble ?? 0.0
            if netAmount < walletAmount {
                if viewModel.cartSectionVms.first(where: { $0.type == .walletMoney })?.wallet?.isUseWalletBalnce ?? false {
                    viewModel.fetchPaymentSummary(isWallet: 0,walletApplyChange: true, orderId: viewModel.controller.paymentSummaryDetails?.orderId ?? "", messagesDict: self.messagesDataDict)
                    viewModel.cartSectionVms.first(where: { $0.type == .walletMoney })?.wallet?.isUseWalletBalnce.toggle()
                }
            }
            /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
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
    
}


//MARK:- ViewModel Delegate Methods

extension ShippingOrdeCartListVC: CartListViewModelDelegate {
    func updateQuantity(_manager: CartListViewModel,didUpdateCartQty qty: String, didGetError error: YKApiError) {
        print(error.localizedDescription)
        print("QUANTITY UPDATE ERROR:- \(qty)")
        self.showToast(withMessage: error.localizedDescription)
        
        self.viewModel.cartSectionVms.first(where: { $0.type == .avilable })?.cellViewModels?[0].itemQuantity = (qty.toInt ?? 0) - 1
        self.tableView.reloadData()
        
    }
    
    func shippingList(_manager: CartListViewModel, didgetShippingSummarySucessfully message: String) {
        errorInSettingShipping = false
        tableView.reloadData()
    }
    
    func shippingList(_manager: CartListViewModel, didGetError error: YKApiError) {
        viewModel.controller.errorMsg = error.localizedDescription
//        self.showToast(withMessage: error.localizedDescription)
        errorInSettingShipping = true
        tableView.reloadData()
        switch error {
        case .unauthorized:
            UserDeafultData.loginToken = nil
            prsentUserLoginPage()
        default:
            break
         
            //self.showToast(withMessage: error.localizedDescription)
        }
    }
    
    func removeCard(success: Bool, repsonseMsg: String) {
        if success {
            if let (section,_) = viewModel.cartSectionVms.enumerated().first(where: { $1.type == .activePlugins }) {
                if let _ = tableView.cellForRow(at: IndexPath(item: 0, section: section)) as? PaymentMethodCell{
                    viewModel.cartSectionVms[section].paymentGateways?.first?.tokens?.remove(at: self.cardIndexToRemove)
                    self.tableView.reloadData()
                    viewDidLayoutSubviews()
                }
            }
        }
        else {
            self.showToast(withMessage: repsonseMsg)
        }
    }
    
    func fetchPaymentSummary(_viewModel: CartListViewModel, didFetchPaymentSummarySucessFully message: String) {
        print("completed all api: \(message)")
        isPaymentSummaryFetchSucessfully = true
        errorInSettingShipping = false
        Utils.hideLoading(forTargetVC: self)
        Utils.hideLoading()
        let payamount = self.viewModel.controller.paymentSummaryDetails?.netPayable?.value
        let orderID = viewModel.controller.paymentSummaryDetails?.orderId ?? ""
        
        let amount = self.viewModel.controller.paymentSummaryDetails?.orderNetAmount
        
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
//            self.setupBottomView(amount: "\(payamount ?? "")", buttonTitle: "app_review_order")
            self.tableView.reloadData()
            viewDidLayoutSubviews()
        }

    }
    
    func fetchPaymentSummary(_viewModel: CartListViewModel, didGetError error: YKApiError) {
        print("ERROR in api: \(error.localizedDescription)")
        Utils.hideLoading()
         self.showToast(withMessage: error.localizedDescription )
        errorInSettingShipping = true
        self.viewModel.controller.errorMsg = error.localizedDescription
//        if isPaymentSummaryFetchSucessfully == false {
//           self.navigationController?.popViewController(animated: true)
//        }
        self.tableView.reloadData()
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
        self.tableView.reloadData()
        viewDidLayoutSubviews()
        print("ADD or Remove")
    }

    func fetchCartCouponListing(_viewModel: CartListViewModel, didGetError error: YKApiError) {
        errorInSettingShipping = false
        DispatchQueue.main.asyncAfter(deadline: .now()+0.2){
            self.apiCalls()
          //  self.tableView.reloadData()
            Utils.hideLoading()
            Utils.hideListingLoading(forTargetVC: self)
            self.showAlertMessage(title: "Message", message: error.localizedDescription)
        }
    }
    
    func deleteItemNotAvailable(_viewModel: CartListViewModel, deleteItemNotAvailableSuccesfully message: String) {
        errorInSettingShipping = false
        Utils.hideLoading()
        apiCalls()
    }
    
    
    func moveToWishlist(_viewModel: CartListViewModel, moveItemToWishlistSuccesfully message: String) {
        errorInSettingShipping = false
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
        viewModel.controller.paymentSummaryDetails?.isFreeDelCoupon = viewModel.controller.cartupdateModel?.isFreeDelCoupon
        errorInSettingShipping = false
        Utils.hideListingLoading(forTargetVC: self)
        self.showToast(withMessage: message)
        setupBottomView()
        self.tableView.reloadData()
        viewDidLayoutSubviews()
        // self.tableView.reloadData()
    }
    
    func fetchCartListing(_viewModel: CartListViewModel, didfetchCartListingSuccesfully message: String) {
        errorInSettingShipping = false
      //  self.tableView.reloadData()
        let netAmount = viewModel.controller.paymentSummaryDetails?.orderNetAmount?.toDouble ?? 0.0
        let walletMoney = viewModel.controller.paymentSummaryDetails?.userWalletBalance?.toDouble ?? 0.0
        if netAmount < walletMoney {
            isUseWalletMoney = true
        }

        Utils.hideLoading()
        Utils.hideListingLoading(forTargetVC: self)
        //viewModel = _viewModel
        setupFreeDeliveryEligible(_viewModel: _viewModel)

        guard let cartVM = viewModel.controller.cartListingDetails?.products else { return }
        if selectedPreOrder == .CommingSoonProduct{
            if let parent = self.parent as?MainCartListViewController{
                if (cartVM.available?.count ?? 0) == 0 && (cartVM.notAvailable?.count ?? 0) == 0 && (cartVM.saveForLater?.count ?? 0) == 0{
                    parent.isEmptyIscomming = true
                }else{
                    parent.isEmptyIscomming = false
                }
            }
        }
        if selectedPreOrder == .GeneralProduct{
            if let parent = self.parent as?MainCartListViewController{
                if (cartVM.available?.count ?? 0) == 0 && (cartVM.notAvailable?.count ?? 0) == 0 && (cartVM.saveForLater?.count ?? 0) == 0{
                    parent.isEmptyGeneral = true
                }else{
                    parent.isEmptyGeneral = false
                }
            }
        }
    //    availableCount = cartVM.available?.count ?? 0
      //  notAvailableCount = cartVM.notAvailable?.count ?? 0
        availableCount = cartVM.available?.count ?? 0
        notAvailableCount = cartVM.notAvailable?.count ?? 0
        
//        if selectedPreOrder == .CommingSoonProduct{
//            if cartVM.available?.count == 0 && cartVM.notAvailable?.count == 0  && cartVM.saveForLater?.count == 0 {
//                if let parent = self.parent as? MainCartListViewController {
//                    parent.viewCommingSoon.isHidden = true
//                }
//            }
//        }
//        if selectedPreOrder == .GeneralProduct{
//            if cartVM.available?.count == 0 && cartVM.notAvailable?.count == 0  && cartVM.saveForLater?.count == 0 {
//                if let parent = self.parent as? MainCartListViewController {
//                    parent.viewCommingSoon.isHidden = true
//                }
//            }
//        }
        
        if selectedPreOrder == .CommingSoonProduct{
            if let parent = self.parent as? MainCartListViewController {
                if cartVM.available?.count ?? 0 >= 2 {
                    parent.deliverAllProductView.isHidden = false
                    parent.deliveryAllProducrLayoutHeight.constant = 40
                } else {
                    parent.deliverAllProductView.isHidden = true
                    parent.deliveryAllProducrLayoutHeight.constant = 0
                }
            }
        }
//            if let parent = self.parent as? MainCartListViewController {
//                let isFewItems = (cartVM.available?.count ?? 0) >= 2
//                    parent.deliverAllProductView.isHidden = isFewItems
//                    parent.deliveryAllProducrLayoutHeight.constant = isFewItems ? 0 : 50
//                }
//            }
         
        
        if selectedPreOrder == .CommingSoonProduct{
            if cartVM.available?.count == 0 && cartVM.notAvailable?.count == 0 {
                if let parent = self.parent as?MainCartListViewController{
                  //  parent.deliverAllProductView.isHidden = true
                    parent.CartCountState()
                    parent.isFirstTime = false
                    
                }
                //NotificationCenter.default.post(name: NSNotification.Name("AvailableAndNotAvailableEmpty"), object: nil)

            }
        }
        if selectedPreOrder == .CommingSoonProduct{
            if cartVM.available?.count == 0 && cartVM.notAvailable?.count == 0 {
                if let parent = self.parent as?MainCartListViewController{
                  //  parent.deliverAllProductView.isHidden = true
                    parent.CartCountState()
                    parent.isFirstTime = false
                    
                }
                //NotificationCenter.default.post(name: NSNotification.Name("AvailableAndNotAvailableEmpty"), object: nil)

            }
        }
        
        
        if cartVM.available?.count == 0 && cartVM.notAvailable?.count == 0  && cartVM.saveForLater?.count == 0 {
            emptyView.isHidden = false
          
        } else {
            emptyView.isHidden = true
        }
        setupBottomView()
        
        DispatchQueue.main.async { [self] in
            if cartVM.available?.count != 0 || cartVM.saveForLater?.count != 0 {
                //self.updateBagItemCount?.didUpdateBagItem(bagItem: "\(cartVM.available?.count ?? 0)")
                if CARTITEMCOUNT == "0"{
                    self.updateBagItemCount?.didUpdateBagItem(bagItem: "")
                }else{
                    self.updateBagItemCount?.didUpdateBagItem(bagItem: CARTITEMCOUNT)
                }
                
                NotificationCenter.default.post(name: NSNotification.Name("RefershcartCount"), object: nil)
            }
            let offset = tableView.contentOffset
            tableView.reloadData()
            tableView.layoutIfNeeded()
            tableView.setContentOffset(offset, animated: true)
            
            let physicalProductsAvailable = cartVM.available?.filter({ $0.is_physical_product == "1" })
            let physicalProductsForNotAvailable = cartVM.notAvailable?.filter({ $0.is_physical_product == "1" })
            if physicalProductsAvailable?.count == 0 && physicalProductsForNotAvailable?.count == 0{
                
                self.updateMainCartUIDelegate?.didHideHeader(isHidden: true)
            }else{
                self.updateMainCartUIDelegate?.didHideHeader(isHidden: isAllProductsChecked)
            }
            
            if let parent = self.parent as?MainCartListViewController{
                if parent.isEmptyIscomming == true && parent.isEmptyGeneral == true{
                    parent.didHideHeader(isHidden: true)
                }else{
                    parent.didHideHeader(isHidden: isAllProductsChecked)
                }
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
       // self.showToast(withMessage: error.localizedDescription)
       // self.tableView.reloadData()
        Utils.hideLoading()
      //  apiCalls()
        setupFreeDeliveryEligible(_viewModel: _viewModel)
        Utils.hideListingLoading(forTargetVC: self)
        if selectedPreOrder == .CommingSoonProduct{
            if let parent = self.parent as?MainCartListViewController{
                parent.CartCountState()
                parent.isFirstTime = false
            }
        }
        if selectedPreOrder == .CommingSoonProduct{
            if let parent = self.parent as?MainCartListViewController{
                parent.isEmptyIscomming = true
            }
        }
        if selectedPreOrder == .GeneralProduct{
            if let parent = self.parent as?MainCartListViewController{
                parent.isEmptyGeneral = true
            }
        }
        switch error {
        case .unauthorized:
            UserDeafultData.loginToken = nil
            prsentUserLoginPage()
        default:
            viewModel.cartSectionVms.removeAll()
//            errorInSettingShipping = true
//            viewModel.controller.errorMsg = error.localizedDescription
          emptyView.isHidden = false
         
            //self.showToast(withMessage: error.localizedDescription)
        }
//        if selectedPreOrder == .GeneralProduct{
//            if availableCount == 0 && notAvailableCount == 0  && saveForLaterCount == 0 {
//                if let parent = self.parent as? MainCartListViewController {
//                    parent.viewCommingSoon.isHidden = true
//                }
//            }
//        }
//        if selectedPreOrder == .CommingSoonProduct{
//            if availableCount == 0 && notAvailableCount == 0  && saveForLaterCount == 0 {
//                if let parent = self.parent as? MainCartListViewController {
//                    parent.viewCommingSoon.isHidden = true
//                }
//            }
//        }
//        availableCount = viewModel.cartItemsDetailsVM?.products?.available?.count ?? 0
        availableCount = viewModel.cartItemsDetailsVM?.products?.available?.count ?? 0
        notAvailableCount = viewModel.cartItemsDetailsVM?.products?.notAvailable?.count ?? 0
        saveForLaterCount = viewModel.cartItemsDetailsVM?.products?.saveForLater?.count ?? 0
        CARTITEMCOUNT = "0"
        self.tableView.reloadData()
        viewDidLayoutSubviews()
        //self.updateBagItemCount?.didUpdateBagItem(bagItem: "")
        //self.updateMainCartUIDelegate?.didHideHeader(isHidden: true)
        self.updateBagItemCount?.didUpdateBagItem(bagItem: "")
        NotificationCenter.default.post(name: NSNotification.Name("RefershcartCount"), object: nil)
        if let parent = self.parent as?MainCartListViewController{
            if parent.isEmptyIscomming == true && parent.isEmptyGeneral == true{
                parent.didHideHeader(isHidden: true)
            }else{
                parent.didHideHeader(isHidden: false)
            }
        }
        
    }
    
    func updateCartListing(_viewModel: CartListViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
      //  self.tableView.reloadData()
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

extension ShippingOrdeCartListVC: AvilableCartItemDelegate {
    func removeCartItemCell<T>(_class: T, didSelectItemCellVM item: CartProductCellVM?, type: CartUpdateType) where T : UITableViewCell {
        let key = item?.key ?? ""
        guard let selproductId = item?.selproductId else { return }
        switch type {
        case .movetoWishList:
            if UserDeafultData.loginToken != nil {
                
                if UserDeafultData.isWishlistEnable == "1" {
                    viewModel.moveCartItemtoWishList(selproductId: selproductId, rowAction: "1", cartItemModel: item, removeFromCart: 1, fulfilmentType: DeliveryOptionsType.shipping.type, product:preorderType ?? 0)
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
            self.viewModel.itemMoveTocartFromSaveForLater(deliveryType: DeliveryOptionsType.shipping.type, product: preorderType ?? 0)
            
        
        case .delete:
            viewModel.removeItemFromCart(key: key, fulfilmentType: DeliveryOptionsType.shipping.type, product:preorderType ?? 0, cartItemModel: item)
        case .saveforLater:
            if  UserDeafultData.loginToken != nil {
                viewModel.saveforLaterCartItem(selproductId: selproductId, fulfilmentType: DeliveryOptionsType.shipping.type, product: preorderType ?? 0, cartItemModel: item)
             } else {
                 self.openLoginPageAlert()
            }
        case .removeItemtoSavefromLater:
            guard let wishListId = item?.wishListId else { return }
            viewModel.removeItemtoSaveforLater(selproductId: selproductId, fulfilmentType: DeliveryOptionsType.shipping.type, cartItemModel: item, rowAction: "0", wishListId: wishListId, product: preorderType ?? 0)
        case .addItemInCartFromSave4Later:
            break
        }
    }
    
//    func removeCartItemCell(_class: CartListTableViewCell, didSelectItemCellVM item: CartProductCellVM?, type: CartUpdateType) {
//        let key = item?.key ?? ""
//        guard let selproductId = item?.selproductId else { return }
//
//
//        switch type {
//        case .movetoWishList:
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
//
//        case .movetoCart:
//            self.viewModel.controller.addtoCartModel.quanity = item?.miniumPurchaseQty?.toInt
//            self.viewModel.controller.addtoCartModel.rowAction = 1
//            self.viewModel.controller.addtoCartModel.selproductId = selproductId
//            self.viewModel.controller.addtoCartModel.wishListId = item?.wishListId
//            self.viewModel.itemMoveTocartFromSaveForLater(deliveryType: DeliveryOptionsType.shipping.type)
//
//
//        case .delete:
//            viewModel.removeItemFromCart(key: key, fulfilmentType: DeliveryOptionsType.shipping.type, cartItemModel: item)
//        case .saveforLater:
//            if  UserDeafultData.loginToken != nil {
//            viewModel.saveforLaterCartItem(selproductId: selproductId, fulfilmentType: DeliveryOptionsType.shipping.type, cartItemModel: item)
//             } else {
//                 self.openLoginPageAlert()
//            }
//        case .removeItemtoSavefromLater:
//            guard let wishListId = item?.wishListId else { return }
//            viewModel.removeItemtoSaveforLater(selproductId: selproductId, fulfilmentType: DeliveryOptionsType.shipping.type, cartItemModel: item, rowAction: "0", wishListId: wishListId)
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


//Apply Promo Code Delegate

extension ShippingOrdeCartListVC: SelectCouponViewControllerDelegate {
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

extension ShippingOrdeCartListVC: NotAvliableItemonCartDelegate {
    
    func refreshview() {
        self.carbonTabSwipeNavigation?.setCurrentTabIndex(1, withAnimation: true)
    }

    func notAvliableItem(_class: CartListTableViewCell, didSelectItemCellVM item: CartProductCellVM?, type: CartUpdateType) {
        
    }
}

extension ShippingOrdeCartListVC: DeleteProductsCartDelegate {
    
    func refreshviews() {
        let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_remove_items_not_available_for_shipping".localized, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
            self.viewModel.deleteItemsNotAvailble(type: 2)
        }))
        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
        self.present(alert, animated: true)
    }
}
extension ShippingOrdeCartListVC: SaveForLaterItemDelegate {
    func saveforLaterItem(_class: SaveLaterTableViewCell, didSelectItemCellVM item: CartProductCellVM?, type: CartUpdateType) {
        
    }
    
}

extension ShippingOrdeCartListVC: PriceDetailBottomViewDelegate {
    func didScrollToViewDetail() {
        scrollToViewDetail()
    }
    
    func didTapOnProceedButton() {
//        if UserDeafultData.loginToken != nil {
//            
//            let avliableProduct = viewModel.cartSectionVms.first(where: {$0.type == .avilable})
//            
//            if let avliableCartProduct = avliableProduct?.cellViewModels , avliableCartProduct.count != 0 {
//                let physicalProducts = avliableCartProduct.first(where:  { $0.isPhysicalProduct == "1" })
//                
//                if physicalProducts?.isPhysicalProduct != nil {
//                    openshippingVC(isBillingAddress: false, preOrder: preorderType ?? 0)
////                    openAddressListPage(isBillingAddress: false, preOrder: preorderType ?? 0)
//                } else {
//                    openAddressListPage(isBillingAddress: true, preOrder: preorderType ?? 0)
//                }
//            } else {
//                self.showAlert(message: "app_item_not_available_for_shipping_pickup_entire_order".localized)
//            }
//        } else {
//            openLoginPage()
//        }
        
        
        guard let checkout = checkoutType else { return }
        let orderID = viewModel.controller.paymentSummaryDetails?.orderId ?? ""
        
        let payAmount = Double(viewModel.controller.paymentSummaryDetails?.orderNetAmount ?? "0") ?? 0.0
        
        if payAmount == 0 {
            openShippingOrderReviewPage(seletedCard: nil, seletedPluginMethod: nil, orderId: orderID, isUseWallet: false, walletMoney:  "", walletMoneyFormatted: "", isProductAmountZero: false)
        } else {
            var seletedCard: SavedCardListViewModel?
            var seletedPlugin: PaymentGatewaysViewModel?
            
            
            let stripeConnect = viewModel.controller.paymentSummaryDetails?.paymentMethods?.first(where: {$0.plugin_code == "StripeConnect"})
            
            
            let wallet = viewModel.cartSectionVms.compactMap({$0.wallet})
            let payAmount = Double(viewModel.controller.paymentSummaryDetails?.orderNetAmount ?? "0") ?? 0.0
            let walletBalance = Double(wallet.first?.userWalletbalnce ?? "0") ?? 0.0
            
            for i in viewModel.cartSectionVms {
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


extension ShippingOrdeCartListVC: ShippingMethodDelegate {
    func didSelectShippingMethod(_ data: [String: Any]) {
        print("Received: \(data)")
        
        Utils.showLoading()
        self.shippingMethodsDic = data
        let payFromWallet = (viewModel.cartSectionVms.first(where: { $0.type == .walletMoney })?.wallet?.isUseWalletBalnce ?? false) ? 1 : 0
        
        
        if preorderType == 4 {
            var conditions = [String:String]()
            if isAllProductsChecked {
                self.viewModel.controller.cartListingDetails?.products?.available?.forEach({ cartItem in
                    conditions["condition_ids[\(cartItem.selprod_id ?? "")]"] = cartItem.selprod_id
                })
                viewModel.shippingShummeryAPI(fulfilmentType: 2, conditionType: "4", condition: conditions, isAllProductSelected: isAllProductsChecked)
            }
            else {
                viewModel.shippingShummeryAPI(fulfilmentType: 2, conditionType: "4", condition: [:], isAllProductSelected: isAllProductsChecked)
            }
        }
        else {
            viewModel.setShippingType(shippingCharges: shippingMethodsDic, payFromWallet: payFromWallet, orderId: viewModel.controller.paymentSummaryDetails?.orderId ?? "", messagesDict: messagesDataDict)
        }
    }
}


extension ShippingOrdeCartListVC {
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
        orderReviewVC.orderType = viewModel.controller.paymentSummaryDetails?.orderType ?? ""
        self.hidesBottomBarWhenPushed = true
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
        orderReviewVC.orderType = viewModel.controller.paymentSummaryDetails?.orderType ?? ""
        orderReviewVC.viewModel.isBillingAddressSame = isBillingAddressSame
        self.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(orderReviewVC, animated: true)
    }

}
