//
//  UserAddressListVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/30/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import PureLayout
import CoreLocation
enum AddressPageOpenFrom {
    case isComingFromcartMode
    case isComingFromAccount
}

protocol UserAddressListDelegate: AnyObject {
    func billingAddress(_class: UserAddressListVC, didSelectBillingAddress: AddressCellVM?)
}


class UserAddressListVC: UIViewController  {
    
    //MARK:- IBOulets
    @IBOutlet weak var addAddressLbl: UILabel!
    @IBOutlet weak var viewTableHeader: UIView!
    @IBOutlet weak var viewHeaderVC: UIView!
    @IBOutlet weak var viewBtnAddNew: UIView!
    @IBOutlet weak var lblTableTitle: UILabel!
    @IBOutlet weak var addNewAddressLbl: UILabel!
    @IBOutlet weak var addressTableView: UITableView!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var bottomViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var emptyView: UIView!
    @IBOutlet weak var addressBtn: UIButton!
    @IBOutlet weak var lblTitleVC: UILabel!
    @IBOutlet weak var backBtn: UIButton!
    
    
    private lazy var viewModel: AddressViewModel = { [unowned self] in
        return AddressViewModel(withDelegate: self)
    }()
    var selectedCheckedIds : [String:String] = [:]
    var delegate: UserAddressListDelegate?
    var updateBillingAddress: Bool = false
    var netAmount: NetPayable?
    var type:AddressPageOpenFrom?
    var shippingAddress: AddressCellVM?
    var isBillingAddress: Bool = false
    var preOrder:Int?
    var isComingFromPickup: Bool = false
    var isChnageBillingAddres: Bool = false
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupUI()
        backBtn.setImage(UIImage(named: "back"), for: .normal)
        view.backgroundColor = .lightGrayColor
        addressTableView.backgroundColor = .clear
        addressTableView.removeAllSpace()
        bottomView.backgroundColor = .appBaggroundColor
        addNewAddressLbl.attributedText = "app_add_a_new_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
        addAddressLbl.attributedText =
        "app_add_a_new_address".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
       _registerTableViewCell()
        _setupNavigationUI()
        setBottomView()
        if UserDeafultData.isGeoLocationEnable == "1" {
            if UserDeafultData.geoLocationData?.geoLat == nil {
                self.showToast(withMessage: "app_please_add_location".localized)
                DispatchQueue.main.asyncAfter(deadline: .now()+1) {
                    //self.navigationController?.popToRootViewController(animated: true)
                    self.openLocationView()
                }
                return
            }
        }
        _apiCalls()
        
        emptyView.isHidden = true
    }
    private func openLocationView() {
        let storyboard = AppStoryboard.Location.instance
        let locationSearchVC = storyboard.instantiateViewController(withIdentifier: "LocationSearchVC") as! LocationSearchVC
        locationSearchVC.isComingFromMapView = true
        locationSearchVC.modalPresentationStyle = .overCurrentContext
        locationSearchVC.hidesBottomBarWhenPushed = true
        locationSearchVC.delegate = self
        locationSearchVC.backHandler = { [unowned self] in
            if UserDeafultData.isGeoLocationEnable == "1" {
                if UserDeafultData.geoLocationData?.geoLat == nil {
                    self.showToast(withMessage: "app_please_add_location".localized)
//                    DispatchQueue.main.asyncAfter(deadline: .now()+1) {
//                        self.navigationController?.popToRootViewController(animated: true)
//                    }
                }else{
                    self._apiCalls()
                    self.emptyView.isHidden = true
                }
            }
        }
        self.navigationController?.pushViewController(locationSearchVC, animated: true)
    }
    func setupHeaderView(){
        var titleText = ""
        if type == AddressPageOpenFrom.isComingFromcartMode {
            let text = isBillingAddress ? "app_billing_address".localized : "app_shipping_address".localized
            titleText = text
        } else {
            if type == AddressPageOpenFrom.isComingFromAccount && isBillingAddress == false {
                titleText = "app_addresses".localized
            } else {
                let text = isBillingAddress ? "app_billing_address".localized : "app_shipping_address".localized
                titleText = text
            }
        }
        self.lblTitleVC.attributedText = titleText.localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        self.viewHeaderVC.ticketView()
    }
    func setupTableHeaderView(){
//        self.lblTableTitle.attributedText = "app_saved_addresses".localized.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 16.0)!).addForgroundColor(.lightBlack)
        self.lblTableTitle.attributedText = "app_deliver_to".localized.toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 16.0)!).addForgroundColor(.lightBlack)
//        self.viewBtnAddNew.layer.cornerRadius = 5
//        self.viewBtnAddNew.layer.borderColor = UIColor.black.cgColor
//        self.viewBtnAddNew.layer.borderWidth = 1
        viewTableHeader.backgroundColor = .lightGrayColor
        viewTableHeader.scrollEffectView()
    }
    func setupUI(){
        addAddressLbl.layer.cornerRadius = 15
        addAddressLbl.clipsToBounds = true
        self.setupHeaderView()
        self.setupTableHeaderView()
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    
    @IBAction func btnBackPressed(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    private func _apiCalls() {
        Utils.showLoading(forTargetVC: self)
        viewModel.fetchAddressList()
    }
    
    
    @IBAction func addNewAddressBtnPress(_ sender: Any) {
        let storyboard = AppStoryboard.ShippingAddress.instance
        let addAddressVC = storyboard.instantiateViewController(withIdentifier: "AddAddressViewController") as!  AddAddressViewController
        addAddressVC.addAddressDelegate = self
        addAddressVC.verifiedNumber = viewModel.controller.addressListingBaseVM?.verifiedNumbers ?? []
        self.navigationController?.pushViewController(addAddressVC, animated: true)
    }
    
    func setBottomView() {
        self.bottomView.ticketView()
        if type == AddressPageOpenFrom.isComingFromAccount || updateBillingAddress {
            bottomView.isHidden = true
            bottomViewHeightAnchor.constant = 0
        } else {
//            bottomView.isHidden = false
//            bottomViewHeightAnchor.constant = 72
            bottomView.isHidden = true
            bottomViewHeightAnchor.constant = 0
            setupBottomView()
        }
    }
    
    
    func setupBottomView() {
        let bottomSheetView = ProceedBottomView(frame: bottomView.bounds)
        bottomView.addSubview(bottomSheetView)
        bottomSheetView.totalAmountKeyLbl.text = netAmount?.key
        if isBillingAddress {
            if isComingFromPickup {
               bottomSheetView.proceedBtn.setAttributedTitle("app_proceed_to_pickup".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor), for: .normal)
                    
            } else {
               bottomSheetView.proceedBtn.setAttributedTitle("app_please_add_comment".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor), for: .normal)
                    
            }
         } else {
             bottomSheetView.proceedBtn.setAttributedTitle("app_proceed_to_shipping".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor), for: .normal)
        }
        bottomSheetView.totalAmtvalueLbl.text = netAmount?.value
        bottomSheetView.proceedBtn.backgroundColor = .buttonbagroundColor
        bottomSheetView.proceedBtn.setTitleColor(.buttonTextColor, for: .normal)
        bottomSheetView.proceedBtn.addTarget(self, action: #selector(self.proceedButtonAction(_:)), for: .touchUpInside)
        bottomSheetView.autoPinEdgesToSuperviewEdges()
         bottomView.layoutIfNeeded()
    }
    
    @objc func proceedButtonAction(_ sender : UIButton) {
        
        let shippingAddress = viewModel.addressListingCellVMs.first(where: {$0.isShippingAddress == true})
        
        if shippingAddress?.isShippingAddress != nil {
            
            if isComingFromPickup {
                openPickupOrderPage()
            } else {
                if isBillingAddress {
                    //openCheckoutPage()
                    let storyboard = AppStoryboard.NewShippingModule.instance
                    let shippingVC = storyboard.instantiateViewController(withIdentifier: "ShippingViewController") as! ShippingViewController
                    //shippingVC.billingAddress = shippingAddress
                    //shippingVC.shippingAddress = shippingAddress
                    shippingVC.productType = .digitalProduct
                    shippingVC.selectedCheckedIds = selectedCheckedIds
                    shippingVC.checkoutType = .shippingCheckout
                    self.navigationController?.pushViewController(shippingVC, animated: true)
                } else {
                    let storyboard = AppStoryboard.NewShippingModule.instance
                    let shippingVC = storyboard.instantiateViewController(withIdentifier: "ShippingViewController") as! ShippingViewController
                    shippingVC.billingAddress = shippingAddress
                    shippingVC.preOrder = preOrder
                    shippingVC.selectedCheckedIds = selectedCheckedIds
                    shippingVC.shippingAddress = shippingAddress
                    self.navigationController?.pushViewController(shippingVC, animated: true)
                }
            }
        } else {
            let errrorTxt = isBillingAddress ? "app_please_select_billing_address".localized : "app_please_select_shipping_address".localized
           // self.showToast(withMessage: errrorTxt)
        }
    }
    
    func openCheckoutPage() {
        let storyboard = AppStoryboard.PaymentDetails.instance
        let paymentCheckoutVC = storyboard.instantiateViewController(withIdentifier: "PaymentCheckoutViewController") as!  PaymentCheckoutViewController
        paymentCheckoutVC.hidesBottomBarWhenPushed = true
        paymentCheckoutVC.productType = .digitalProduct
        paymentCheckoutVC.checkoutType = .shippingCheckout
        self.navigationController?.pushViewController(paymentCheckoutVC, animated: true)
    }
    
    func openPickupOrderPage() {
        let storyboard = AppStoryboard.PickupModule.instance
        let pickupVC = storyboard.instantiateViewController(withIdentifier: "PickAddressVC") as! PickAddressVC
        pickupVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(pickupVC, animated: true)
    }
    
    
    //MARK:- Naviagtion UI //"app_billing_address"
    
    private func _setupNavigationUI() {
        var title = ""
        if type == AddressPageOpenFrom.isComingFromcartMode {
            let text = isBillingAddress ? "app_billing_address".localized : "app_shipping_address".localized
            title = text
        } else {
            if type == AddressPageOpenFrom.isComingFromAccount && isBillingAddress == false {
                title = "app_addresses".localized
            } else {
                let text = isBillingAddress ? "app_billing_address".localized : "app_shipping_address".localized
                title = text
            }
        }
        navigationItem.title = title
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    private func _registerTableViewCell() {
         addressTableView.register(UINib(nibName: "DefaultAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "DefaultAddressTableViewCell")
         addressTableView.register(UINib(nibName: "OtherAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "OtherAddressTableViewCell")
    }
    
    
    //Open add Address Controller
    
    func editAddress(model: AddressCellVM) {
        let storyboard = AppStoryboard.ShippingAddress.instance
        let addAddressVC = storyboard.instantiateViewController(withIdentifier: "AddAddressViewController") as!  AddAddressViewController
        addAddressVC.isEditAddress = true
        addAddressVC.addAddressDelegate = self
        addAddressVC.viewModel.country = model.country
        addAddressVC.verifiedNumber = viewModel.controller.addressListingBaseVM?.verifiedNumbers ?? []
        addAddressVC.viewModel.controller.addAddressDataModel = AddAddressModel(addressModel: model.address)
        self.navigationController?.pushViewController(addAddressVC, animated: true)
    }

    
    
    //MARK:- Set Default Address
    
    private func _setDefaultAddress(indexPath: IndexPath) {
        guard let index = viewModel.addressListingCellVMs.firstIndex(where: {$0.address?.addr_is_default == "1"}) else { return }
        viewModel.addressListingCellVMs[index].address?.addr_is_default = "0"
        viewModel.addressListingCellVMs[index].isDefaultAddress = false
        viewModel.addressListingCellVMs[indexPath.row].address?.addr_is_default = "1"
        viewModel.addressListingCellVMs[indexPath.row].isDefaultAddress = true
        let addressIndexPath = IndexPath(row: index, section: 0)
        UIView.setAnimationsEnabled(false)
        addressTableView.reloadRows(at: [addressIndexPath], with: .none)
        addressTableView.reloadRows(at: [indexPath], with: .none)
        UIView.setAnimationsEnabled(true)
    }
    
    //MARK:- Set Shipping Address
    private func _setShppingAddress(indexPath: IndexPath) {
         let index = viewModel.addressListingCellVMs.firstIndex(where: {$0.address?.isShippingAddress == "1"})
        
        if index != nil {
            viewModel.addressListingCellVMs[index!].address?.isShippingAddress = "0"
            viewModel.addressListingCellVMs[index!].isShippingAddress = false
            viewModel.addressListingCellVMs[indexPath.row].address?.isShippingAddress = "1"
            viewModel.addressListingCellVMs[indexPath.row].isShippingAddress = true
            let addressIndexPath = IndexPath(row: index!, section: 0)
            UIView.setAnimationsEnabled(false)
            addressTableView.reloadRows(at: [addressIndexPath], with: .none)
            addressTableView.reloadRows(at: [indexPath], with: .none)
            UIView.setAnimationsEnabled(true)
        } else {
            viewModel.addressListingCellVMs[indexPath.row].address?.isShippingAddress = "1"
            viewModel.addressListingCellVMs[indexPath.row].isShippingAddress = true
            UIView.setAnimationsEnabled(false)
            addressTableView.reloadRows(at: [indexPath], with: .none)
            UIView.setAnimationsEnabled(true)
        }
    }
}

extension UserAddressListVC : UpdateUserLocationDelegate {
    func updateUserLocation(_class: LocationSearchVC) {
        _apiCalls()
        emptyView.isHidden = true
    }
    
    func updateAddress(selectedAddress: String, coordinates: CLLocationCoordinate2D) {
        _apiCalls()
        emptyView.isHidden = true
    }
}
//MARK:- TableView Delegate Methods

extension UserAddressListVC: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK:- TableViewdataSource Method

extension UserAddressListVC: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.addressListingCellVMs.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard viewModel.addressListingCellVMs.count > 0 else { return UITableViewCell() }
            let addressCellVM = viewModel.addressListingCellVMs[indexPath.row]
            
            if type == .isComingFromcartMode {
                if addressCellVM.isShippingAddress {
                    let defaultCell = tableView.dequeueReusableCell(withIdentifier: "DefaultAddressTableViewCell", for: indexPath) as! DefaultAddressTableViewCell
                    defaultCell.setupUI(withAddressCellVM: addressCellVM)
                    defaultCell.editBtn.tag = indexPath.row
                    defaultCell.editAddress = { index in
                        let addressVM = self.viewModel.addressListingCellVMs[index]
                        self.editAddress(model: addressVM)
                    }
                    defaultCell.selectionStyle = .none
                    defaultCell.mainView.shadowOpacity = 0
                    return defaultCell
                    
                } else {
                    let otherCell = tableView.dequeueReusableCell(withIdentifier: "OtherAddressTableViewCell", for: indexPath) as! OtherAddressTableViewCell
                    otherCell.setupUI(withAddressCellVM: addressCellVM)
                    otherCell.deleteBtn.tag = indexPath.row
                    otherCell.editBtn.tag = indexPath.row
                    otherCell.selectAddress = { index in
                        guard let addressId = self.viewModel.addressListingCellVMs[index].address?.addr_id?.toInt else { return }
                        let indexPath = IndexPath(row: index, section: 0)
                        self.viewModel.removeAddressApi(id: addressId, indexPath: indexPath)
                    }
                    
                    otherCell.editAddress = { index in
                        let addressVM = self.viewModel.addressListingCellVMs[index]
                        self.editAddress(model: addressVM)
                    }
                    otherCell.selectionStyle = .none
                    return otherCell
                }
            } else {
                if addressCellVM.isDefaultAddress {
                    let defaultCell = tableView.dequeueReusableCell(withIdentifier: "DefaultAddressTableViewCell", for: indexPath) as! DefaultAddressTableViewCell
                    defaultCell.setupUI(withAddressCellVM: addressCellVM)
                    defaultCell.editBtn.tag = indexPath.row
                    defaultCell.editAddress = { index in
                        let addressVM = self.viewModel.addressListingCellVMs[index]
                        self.editAddress(model: addressVM)
                    }
                    defaultCell.mainView.shadowOpacity = 0
                    defaultCell.selectionStyle = .none
                    return defaultCell
                    
                } else {
                    let otherCell = tableView.dequeueReusableCell(withIdentifier: "OtherAddressTableViewCell", for: indexPath) as! OtherAddressTableViewCell
                    otherCell.setupUI(withAddressCellVM: addressCellVM)
                    otherCell.deleteBtn.tag = indexPath.row
                    otherCell.editBtn.tag = indexPath.row
                    otherCell.selectAddress = { index in
                        guard let addressId = self.viewModel.addressListingCellVMs[index].address?.addr_id?.toInt else { return }
                        let indexPath = IndexPath(row: index, section: 0)
                        self.viewModel.removeAddressApi(id: addressId, indexPath: indexPath)
                    }
                    
                    otherCell.editAddress = { index in
                        let addressVM = self.viewModel.addressListingCellVMs[index]
                        self.editAddress(model: addressVM)
                    }
                    otherCell.selectionStyle = .none
                    return otherCell
                }
            }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let _ = viewModel.addressListingCellVMs.count as? Int else { return }
        guard let addressId = viewModel.addressListingCellVMs[indexPath.row].address?.addr_id?.toInt else { return }
        if type == AddressPageOpenFrom.isComingFromAccount {
            viewModel.setDefaultAddress(id: addressId, indexPath: indexPath)
        } else {
            if isChnageBillingAddres == false {
                 viewModel.setShippingAddress(shippingAddressId: addressId, billingAddressId: addressId, indexPath: indexPath)
            } else {
                viewModel.setBillingAddress( billingAddressId: addressId, indexPath: indexPath)
            }
        }
    }
    
}


//MARK:- AddressViewModel Delegate Methods

extension UserAddressListVC: AddressListingViewModelDelegate {
  
    func addressListing(_viewModel: AddressViewModel, didSetDeafultAddressSuccessfully message: String?, indexPaths: IndexPath) {
        Utils.hideLoading()
        //self.showToast(withMessage: message ?? "")
        if !isChnageBillingAddres {
            self._setDefaultAddress(indexPath: indexPaths)
        }
    }
    
    func addressListing(_viewModel: AddressViewModel, didSetShippingAddressSuccessfully message: String?, indexPaths: IndexPath) {
        //self.showToast(withMessage: message ?? "")
        Utils.hideLoading()
        
        if isChnageBillingAddres {
            self.delegate?.billingAddress(_class: self, didSelectBillingAddress: self.viewModel.addressListingCellVMs[indexPaths.row])
            self.navigationController?.popViewController(animated: true)
        } else {
             self._setShppingAddress(indexPath: indexPaths)
//            self.navigationController?.popViewController(animated: true)
        }
    }
    
    func deleteAddress(_viewModel: AddressViewModel, removeAddressSuccessfully message: String, indexPaths: IndexPath) {
        Utils.hideLoading()
       // self.showToast(withMessage: message)
        self.viewModel.addressListingCellVMs.remove(at: indexPaths.row)
        UIView.setAnimationsEnabled(false)
        self.addressTableView.reloadData{
            UIView.setAnimationsEnabled(true)
        }
    }
    
    
    func addressListing(_viewModel: AddressViewModel, didFetchAddressSuccessfully message: String?, indexPaths: [IndexPath]) {
        UIView.setAnimationsEnabled(false)
        self.addressTableView.insertRows(at: indexPaths, with: .none)
        UIView.setAnimationsEnabled(true)
        Utils.hideLoading(forTargetVC: self)
        setupEmptyAdddressView()
        
    }
    
    func addressListing(_viewModel: AddressViewModel, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading(forTargetVC: self)
        setupEmptyAdddressView()
    }
    func addressListing(_viewModel: AddressViewModel, didGetErrorWhileSetDefault error: YKApiError){
        self.showToast(withMessage: error.localizedDescription)
        DispatchQueue.main.asyncAfter(deadline: .now()+1) {
            self.navigationController?.popToRootViewController(animated: true)
            
        }
    }
    
    func productListingDidRefreshed() {
        UIView.setAnimationsEnabled(false)
        self.addressTableView.reloadData{
            UIView.setAnimationsEnabled(true)
        }
        
        print("Refresh")
    }
    
    func setupEmptyAdddressView() {
        if viewModel.addressListingCellVMs.count == 0  {
            setBottomView()
            bottomView.isHidden = true
            bottomViewHeightAnchor.constant = 0
            emptyView.isHidden = false
            Utils.addEmptyIndicationView(inView: self.emptyView, emptyMsgText: "app_you_have_no_address".localized)
        } else {
//            bottomView.isHidden = false
            bottomView.isHidden = true
            bottomViewHeightAnchor.constant = 72
            setBottomView()
            Utils.removeEmptyIndicationView(inView: self.emptyView)
            self.emptyView.isHidden = true
        }
        if viewModel.addressListingCellVMs.count>0{
            let isShippingAddressArr = viewModel.addressListingCellVMs.filter { $0.isShippingAddress}
            let isDefaultAddressArr = viewModel.addressListingCellVMs.filter { $0.isDefaultAddress}
            let indexPath = IndexPath(row: 0, section: 0)
            guard let addressId = viewModel.addressListingCellVMs[indexPath.row].address?.addr_id?.toInt else { return }
            if type == AddressPageOpenFrom.isComingFromAccount {
                if isShippingAddressArr.count == 0{
                    viewModel.setDefaultAddress(id: addressId, indexPath: indexPath)
                }
                
            } else {
                if isDefaultAddressArr.count == 0{
                    if isChnageBillingAddres == false {
                        viewModel.setBillingAddress( billingAddressId: addressId, indexPath: indexPath)
                    }
                }
                if isShippingAddressArr.count == 0{
                    viewModel.setShippingAddress(shippingAddressId: addressId, billingAddressId: addressId, indexPath: indexPath)
                }
                
            }
        }
        
    }
}

extension UserAddressListVC : AddAddressViewControllerDelegate {
    func updateAddress() {
        self.emptyView.isHidden = true
        viewModel.addressListingCellVMs.removeAll()
        self._apiCalls()
    }
}

