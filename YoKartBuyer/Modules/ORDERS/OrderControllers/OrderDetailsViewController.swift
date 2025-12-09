//
//  OrderDetailsViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 9/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderDetailsViewController: UIViewController {

    
    @IBOutlet weak var exchangeBtn: MSBButton!
    @IBOutlet private weak var orderDetailTblView: UITableView!
    @IBOutlet private weak var reOrderBtn: MSBButton!
    @IBOutlet private weak var cancelBtn: MSBButton!
    @IBOutlet private weak var returnBtn: MSBButton!
    @IBOutlet weak var vwHeader2: UIView!
    @IBOutlet weak var vwHeader1: UIView!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    //MARK:- Variables
    
    private lazy var viewModel: OrderDetailsVM = { [unowned self] in
        return OrderDetailsVM(delegate: self)
    }()
    
    private lazy var orderDetailsManager: PostVM = {
        return PostVM()
    }()
    
    var orderId = ""
    var productId = ""
    var invoiceNumber = ""
    var trackOrderUrl: String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupNavigationView()
        _registerTableViewCells()
        NotificationCenter.default.addObserver(self, selector: #selector(refershApi), name: Notification.Name("refersehApi"), object: nil)
        _callAPI()
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self, name: Notification.Name("refersehApi"), object: nil)
    }
    
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
         
     
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
           
        }
    
    @objc func refershApi(){
        _callAPI()
    }
    
    private func _callAPI() {
        Utils.showLoading(forTargetVC: self)
        viewModel.fetchOrderdetail(orderId: orderId, productId: productId)
    }
    
   
    private func _registerTableViewCells() {
        orderDetailTblView.register(UINib.init(nibName: "OderDetailProductTableViewCell", bundle: nil), forCellReuseIdentifier: "OderDetailProductTableViewCell")
        orderDetailTblView.register(UINib.init(nibName: "OrderDetailStatusTableViewCell", bundle: nil), forCellReuseIdentifier: "OrderDetailStatusTableViewCell")
        orderDetailTblView.register(UINib.init(nibName: "TrackOrderTableViewCell", bundle: nil), forCellReuseIdentifier: "TrackOrderTableViewCell")
        orderDetailTblView.register(UINib.init(nibName: "OrderDetailPaymentTypeTableViewCell", bundle: nil), forCellReuseIdentifier: "OrderDetailPaymentTypeTableViewCell")
        orderDetailTblView.register(UINib.init(nibName: "OrderDetailShippingAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "OrderDetailShippingAddressTableViewCell")
        
      //  orderDetailTblView.register("PriceOrderDetailTVC", forCellReuseIdentifier: "PriceOrderDetailTVC")
        orderDetailTblView.register(UINib.init(nibName: "OrderReviewPickupAddressTblViewCell", bundle: nil), forCellReuseIdentifier: "OrderReviewPickupAddressTblViewCell")
        orderDetailTblView.register(UINib.init(nibName: "WriteOrderReviewTableViewCell", bundle: nil), forCellReuseIdentifier: "WriteOrderReviewTableViewCell")
        
        orderDetailTblView.register(UINib.init(nibName: "PriceOrderDetailTVC", bundle: nil), forCellReuseIdentifier: "PriceOrderDetailTVC")
        
        orderDetailTblView.register(UINib.init(nibName: "EmailOrderTVC", bundle: nil), forCellReuseIdentifier: "EmailOrderTVC")
        
        orderDetailTblView.register(UINib.init(nibName: "CommentsTableViewCell", bundle: nil), forCellReuseIdentifier: "CommentsTableViewCell")
    }
    
    
    
    private func _setupNavigationView() {
        self.navigationItem.title = "#\(invoiceNumber)"
        
        
        vwHeader1.backgroundColor = UIColor.headerBlackColor
        vwHeader2.backgroundColor = UIColor.white
        lblHeaderTitle?.attributedText = "#\(invoiceNumber)".localized.toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 18.0)!)
        
        
        
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        _setupStaticData()
    }
    
    private func _setupStaticData() {
        reOrderBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        returnBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        cancelBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        exchangeBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        reOrderBtn.backgroundColor = .buttonbagroundColor
        cancelBtn.backgroundColor = .white
        cancelBtn.layer.borderWidth = 2
        cancelBtn.layer.borderColor = UIColor.systemGray5.cgColor
        
        exchangeBtn.backgroundColor = .white
        exchangeBtn.layer.borderWidth = 2
        exchangeBtn.layer.borderColor = UIColor.systemGray5.cgColor
        exchangeBtn.setTitleColor(.black, for: .normal)
        exchangeBtn.layer.cornerRadius = 8
        
        returnBtn.setTitle("app_return_".localized + " ", for: .normal)
        returnBtn.setTitleColor(.black, for: .normal)
        returnBtn.backgroundColor = .white
        //exchangeBtn.backgroundColor = .buttonbagroundColor
     
       
        cancelBtn.setTitleColor(.textBlackColor, for: .normal)
        reOrderBtn.setTitleColor(.buttonTextColor, for: .normal)
        cancelBtn.setTitle("app_cancel".localized + " ", for: .normal)
       
        reOrderBtn.setTitle("app_reorder".localized + " ", for: .normal)
        exchangeBtn.setTitle("Exchange".localized + " ", for: .normal)
        //exchangeBtn.setTitleColor(.buttonTextColor, for: .normal)
        //exchangeBtn.layer.cornerRadius = 5
    }
    
    
    private func _setupViewData() {
        guard let childOrder = viewModel.orderDetails?.childOrderDetail?.first else { return }
        if childOrder.canCancelOrder == "0"{
            cancelBtn.isHidden = true
        }
        if childOrder.canReturnOrder == "0"{
            returnBtn.isHidden = true
        }
        if childOrder.canExchangeOrder == "0"{
            exchangeBtn.isHidden = true
        }
        self.trackOrderUrl = childOrder.opship_tracking_url ?? ""
        if (childOrder.selprod_stock?.toInt ?? 0) == 0 {
            reOrderBtn.isUserInteractionEnabled = false
            reOrderBtn.backgroundColor = .gray
            reOrderBtn.setTitleColor(.white, for: .normal)
            reOrderBtn.setTitle("app_sold_out".localized + " ", for: .normal)
            
        } else {
            reOrderBtn.isUserInteractionEnabled = true
            reOrderBtn.backgroundColor = .buttonbagroundColor
            reOrderBtn.setTitleColor(.buttonTextColor, for: .normal)
            reOrderBtn.setTitle("app_reorder".localized + " ", for: .normal)
        }
    }
    
    @IBAction func didPressExchangeBtn(_ sender: Any) {
        guard let orderDetails = viewModel.orderDetails?.childOrderDetail?.first else { return }
        let storyboard = AppStoryboard.OrderDetails.instance
        let resonVC = storyboard.instantiateViewController(withIdentifier: "ExchangeReasonsVC") as!  ExchangeReasonsVC
        resonVC.productId = (orderDetails.op_id?.toInt)!
        resonVC.productQuanitiy = orderDetails.op_qty?.toInt ?? 0
        resonVC.productTotalQuantity = orderDetails.op_qty ?? "0"
        resonVC.isComingForReturn = true
        self.navigationController?.pushViewController(resonVC, animated: true)
        
    }
    @IBAction func reOrderBtnPress(_ sender: Any) {
        Utils.showLoading(forTargetVC: self)
        viewModel.reOrderProduct(productID: orderId)
    }
    
    @IBAction func returnBtnPress(_ sender: Any) {
        guard let orderDetails = viewModel.orderDetails?.childOrderDetail?.first else { return }
        let storyboard = AppStoryboard.OrderDetails.instance
        let resonVC = storyboard.instantiateViewController(withIdentifier: "OrderReasonsVC") as!  OrderReasonsVC
        resonVC.productId = (orderDetails.op_id?.toInt)!
        resonVC.productQuanitiy = orderDetails.op_qty?.toInt ?? 0
        resonVC.productTotalQuantity = orderDetails.op_qty ?? "0"
        resonVC.isComingForReturn = true
        self.navigationController?.pushViewController(resonVC, animated: true)
       
    }
    
    @IBAction func cancelBtnPress(_ sender: Any) {
        let storyboard = AppStoryboard.OrderDetails.instance
        let resonVC = storyboard.instantiateViewController(withIdentifier: "OrderReasonsVC") as!  OrderReasonsVC
        resonVC.isComingForReturn = false
        resonVC.selectedBtnCancel = true
        guard let productID = viewModel.orderDetails?.childOrderDetail?.first?.op_id?.toInt else { return }
        resonVC.productId = productID
        self.navigationController?.pushViewController(resonVC, animated: true)
    }
    @IBAction func actionBack(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
  
}



//MARK:- TableView Delegate Methods

extension OrderDetailsViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 0
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let sectionCellVM = viewModel.sectionsVM[indexPath.section]
        switch sectionCellVM.sectionType {
        case .orderStatusList:
             return UITableView.automaticDimension
        case .orderReview:
             return 80
        case .emailOrder:
             return 60
        case .priceDetails:
            let childOrderDetails = viewModel.orderDetails?.childOrderDetail?.first
            let priceCount = (childOrderDetails?.priceDetail!.count ?? 0) +  1
            return CGFloat((priceCount * 30 ) + 60)
        case .comments:
            if let commentStr = sectionCellVM.cellData as?String{
                if commentStr.trimmingCharacters(in: .whitespacesAndNewlines) == ""{
                    return 0
                }
            }
            return UITableView.automaticDimension
        default:
        return UITableView.automaticDimension
        
        }
    }
}

extension OrderDetailsViewController: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.sectionsVM.count
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let sectionCellVM = viewModel.sectionsVM[section]
        
        switch sectionCellVM.sectionType {
            
        case .orderItem:
            return 1
        case .orderCurrentStatus:
            return 1
        case .orderStatusList:
            return 1
        case .paymentMethod:
            return 1
        case .shippingDetails:
//            if (self.viewModel.orderDetails?.childOrderDetail?.count ?? 0) > 0{
//                if (self.viewModel.orderDetails?.childOrderDetail?[0].op_product_type) == "1"{
//                    return 1
//                }
//            }
            return 1
        case .priceDetails:
            //childOrderDetails.priceDetail ?? []
//            let priceArr = sectionCellVM.cellData as? [PriceDetail]
//            return (priceArr?.count ?? 0) + 1
            return 1
        case .orderReview:
            return 1
        case .pickupOrderAddress:
            return 1
        case .billingDetails:
            return 1
        case .emailOrder:
            return 1
        case .comments:
            return 1
        }
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let sectionCellVM = viewModel.sectionsVM[indexPath.section]
        switch sectionCellVM.sectionType {
            
        case .orderItem:
            let orderItemCell = tableView.dequeueReusableCell(withIdentifier: "OderDetailProductTableViewCell", for: indexPath) as! OderDetailProductTableViewCell
            orderItemCell.setupView(orderItemDetails: sectionCellVM.cellData as? ChildOrderDetail)
           // orderItemCell.contentView.backgroundColor = .appBaggroundColor
            orderItemCell.selectionStyle = .none
            return orderItemCell
        
        case .orderCurrentStatus:
            let currentStatusCell = tableView.dequeueReusableCell(withIdentifier: "OrderDetailStatusTableViewCell", for: indexPath) as! OrderDetailStatusTableViewCell
            currentStatusCell.setupView(orderItemDetails: sectionCellVM.cellData as? ChildOrderDetail, invoiceNumber: invoiceNumber)
           // currentStatusCell.contentView.backgroundColor = .appBaggroundColor
            currentStatusCell.selectionStyle = .none
            return currentStatusCell
        
        case .orderStatusList:
            let statusListCell = tableView.dequeueReusableCell(withIdentifier: "TrackOrderTableViewCell", for: indexPath) as! TrackOrderTableViewCell
            statusListCell.selectionStyle = .none
          // statusListCell.contentView.backgroundColor = .appBaggroundColor
            statusListCell.trackOrderUrl = self.trackOrderUrl
            statusListCell.setupUI(orderStatustrackList: sectionCellVM.cellData as? [Comments] ?? [])
            return statusListCell
        
        case .paymentMethod:
            let paymentTypeCell = tableView.dequeueReusableCell(withIdentifier: "OrderDetailPaymentTypeTableViewCell", for: indexPath) as! OrderDetailPaymentTypeTableViewCell
            paymentTypeCell.selectionStyle = .none
            paymentTypeCell.isGetOrderRecipt = { isButtonClick in
                self.orderRecieptAPI()
            }
            
            paymentTypeCell.isPayNowBtnPress = {  ButtonClick in
                let storyboard = AppStoryboard.PaymentDetails.instance
                let bankTransferVC = storyboard.instantiateViewController(withIdentifier: "BankTrnasferViewController") as!  BankTrnasferViewController
                bankTransferVC.orderId = self.orderId
                bankTransferVC.pluginCode = self.viewModel.orderDetails?.childOrderDetail?.first?.plugin_code ?? ""
                bankTransferVC.type = .fromOrderDetails
                
                bankTransferVC.isPaymentComplete = { paymentCompelte in
                    self._callAPI()
                }
                 bankTransferVC.hidesBottomBarWhenPushed = true
                self.navigationController?.pushViewController(bankTransferVC, animated: true)
            }
            
          //  paymentTypeCell.contentView.backgroundColor = .appBaggroundColor
            if let data = sectionCellVM.cellData as? ChildOrderDetail {
                paymentTypeCell.setupView(paymentType: data.plugin_name ?? "", orderID: orderId, orderData: viewModel.orderDetails)
            }
            return paymentTypeCell
        
        case .shippingDetails:
            let addressCell = tableView.dequeueReusableCell(withIdentifier: "OrderDetailShippingAddressTableViewCell", for: indexPath) as! OrderDetailShippingAddressTableViewCell
            let childOrder = viewModel.orderDetails?.childOrderDetail?.first
            let viewOrder =  viewModel.orderDetails?.orderDetail
            // addressCell.contentView.backgroundColor = .appBaggroundColor
            addressCell.setupView(shippingAddress: viewOrder?.shippingAddress, shippingData: childOrder, billingAddress: viewOrder?.billingAddress, isAddressType: .shippingDetails)
            addressCell.selectionStyle = .none
            return addressCell
        
        case .priceDetails:
            let priceDetailsCell = tableView.dequeueReusableCell(withIdentifier: "PriceOrderDetailTVC", for: indexPath) as! PriceOrderDetailTVC
           // priceDetailsCell.contentView.backgroundColor = .appBaggroundColor
           
            if let priceArr = sectionCellVM.cellData as? [PriceDetail] {
                var priceListArray: [PriceDetail] = []
                var totalPrice = PriceDetail()
                let totalamount = viewModel.orderDetails?.childOrderDetail?.first?.totalAmount
                totalPrice.key = "app_total".localized
                totalPrice.value = totalamount?.value
                priceListArray = priceArr
                priceListArray.append(totalPrice)
//                if indexPath.row == (priceListArray.count - 1) {
//                    priceDetailsCell.priceDetailKeyLbl.font = UIFont.appFont(.NunitoSansBold, size: 14.0)
//                    priceDetailsCell.priceDetailValueLbl.font = UIFont.appFont(.NunitoSansBold, size: 14.0)
//                } else {
//                    priceDetailsCell.priceDetailKeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
//                    priceDetailsCell.priceDetailValueLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
//                }
                priceDetailsCell.setupView(priceCellVM: priceListArray)
            }

            //priceDetailsCell.contentView.backgroundColor = .appBaggroundColor
            priceDetailsCell.selectionStyle = .none
            return priceDetailsCell
        
        case .orderReview:
            let writeReview = tableView.dequeueReusableCell(withIdentifier: "WriteOrderReviewTableViewCell", for: indexPath) as! WriteOrderReviewTableViewCell
            if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
                writeReview.writeReviewLbl.textAlignment = .left
            }else {
                writeReview.writeReviewLbl.textAlignment = .right
            }
            writeReview.selectionStyle = .none
           // writeReview.contentView.backgroundColor = .appBaggroundColor
            let prodRating  = viewModel.orderDetails?.childOrderDetail?.first?.prod_rating
            writeReview.prod_rating = prodRating
            return writeReview
        
        case .pickupOrderAddress:
            let pickupAddressCell = tableView.dequeueReusableCell(withIdentifier: "OrderReviewPickupAddressTblViewCell", for: indexPath) as! OrderReviewPickupAddressTblViewCell
           // pickupAddressCell.contentView.backgroundColor = .appBaggroundColor
            pickupAddressCell.selectionStyle = .none
            if let pickupAddressVm = sectionCellVM.cellData as? ViewOrderDetail {
                pickupAddressCell.setupView(model: pickupAddressVm)
            }
            return pickupAddressCell
           
        case .billingDetails:
            let addressCell = tableView.dequeueReusableCell(withIdentifier: "OrderDetailShippingAddressTableViewCell", for: indexPath) as! OrderDetailShippingAddressTableViewCell
            let childOrder = viewModel.orderDetails?.childOrderDetail?.first
            let viewOrder =  viewModel.orderDetails?.orderDetail
            //addressCell.contentView.backgroundColor = .appBaggroundColor
            addressCell.setupView(shippingAddress: viewOrder?.shippingAddress, shippingData: childOrder, billingAddress: viewOrder?.billingAddress, isAddressType: .billingDetails)
            addressCell.selectionStyle = .none
            return addressCell
        case .emailOrder:
            
            let emailTypeCell = tableView.dequeueReusableCell(withIdentifier: "EmailOrderTVC", for: indexPath) as!  EmailOrderTVC
            emailTypeCell.selectionStyle = .none
//            paymentTypeCell.isGetOrderRecipt = { isButtonClick in
//                self.orderRecieptAPI()
//            }
            
           return emailTypeCell
            
        case .comments:
            let commentCell = tableView.dequeueReusableCell(withIdentifier: "CommentsTableViewCell", for: indexPath) as! CommentsTableViewCell
            if let messages = sectionCellVM.cellData as?String{
                commentCell.setupData(comment: messages)
            }
            return commentCell
            
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let sectionCellVM = viewModel.sectionsVM[indexPath.section]
        
        if sectionCellVM.sectionType == .orderItem {
            let storyboard = AppStoryboard.Product.instance
            let detailVC = storyboard.instantiateViewController(withIdentifier: "NewProductDetailPageVC") as! NewProductDetailPageVC
            detailVC.productID = viewModel.orderDetails?.childOrderDetail?.first?.op_selprod_id ?? ""
            detailVC.hidesBottomBarWhenPushed = true
            detailVC.productName = viewModel.orderDetails?.childOrderDetail?.first?.op_selprod_title ?? ""
            self.navigationController?.pushViewController(detailVC, animated: true)
        }
        
        if sectionCellVM.sectionType == .orderReview {
            let storyboard = AppStoryboard.OrderDetails.instance
            let reviewVC = storyboard.instantiateViewController(withIdentifier: String.init(describing: ProductReviewsViewController.self)) as!  ProductReviewsViewController
            reviewVC.orderId = viewModel.orderDetails?.childOrderDetail?.first?.op_id ?? ""
            reviewVC.hidesBottomBarWhenPushed = true
//            reviewVC.productId = viewModel.orderDetails?.childOrderDetail?.first?.op_id?.toInt ?? 0
            reviewVC.productName = viewModel.orderDetails?.childOrderDetail?.first?.op_selprod_title ?? ""
            reviewVC.productImageUrl = viewModel.orderDetails?.childOrderDetail?.first!.product_image_url ?? ""
            reviewVC.shopName = viewModel.orderDetails?.childOrderDetail?.first?.op_shop_name ?? ""
            reviewVC.productType = viewModel.productType
            self.navigationController?.pushViewController(reviewVC, animated: true)
        }
        
        if sectionCellVM.sectionType == .emailOrder {
            self.orderRecieptAPI()
        }
    }
}

//MARK:- OrderDetails ViewModel Delgate Methods

extension OrderDetailsViewController: OrderDetailsViewModelDelegate {
    func orderDetails(_ viewModel: OrderDetailsVM, didReorderSuccessfully message: String) {
        Utils.hideLoading(forTargetVC: self)
        self.showToast(withMessage: message)
        let storyboard = AppStoryboard.Main.instance
        let mainCategoryVC = storyboard.instantiateViewController(withIdentifier: "MainCartListViewController") as! MainCartListViewController
        mainCategoryVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(mainCategoryVC, animated: true)
    }
    
    func orderDetails(_ viewModel: OrderDetailsVM, didFetchOrderDetailsSuccessfully message: String) {
        print(message)
        Utils.hideLoading(forTargetVC: self)
        _setupViewData()
        self.orderDetailTblView.reloadData()
    }
    
    func orderDetails(_ viewModel: OrderDetailsVM, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading(forTargetVC: self)
        self.showToast(withMessage: error.localizedDescription)
        print(error.localizedDescription)
    }
    
    
}


//MARK:- API Calling

extension OrderDetailsViewController {
    
    func orderRecieptAPI() {
        Utils.showLoading(forTargetVC: self)
        orderDetailsManager.orderReceipt(orderId: orderId) { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    self.showToast(withMessage: message ?? "")
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
    
}
