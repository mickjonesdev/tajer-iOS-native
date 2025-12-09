//
//  ViewPaymentDetailsVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/11/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class ViewPaymentDetailsVC: BaseVC {
    
    //MARK:- INIT
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    //MARK:- View Outletsprivate
    
    @IBOutlet weak var payAmtBtn: MSBButton!
    @IBOutlet private weak var paymentView: UIView!
    @IBOutlet private weak var paymentViewHeight: NSLayoutConstraint!
    @IBOutlet private weak var walletView: UIView!
    @IBOutlet private weak var walletViewHeight: NSLayoutConstraint!
    @IBOutlet weak var seltedPaymentView: UIView!
    @IBOutlet weak var seltedPaymentViewHeight: NSLayoutConstraint!
    @IBOutlet weak var cartItemsHeaderTxt: UILabel!
    
    
    @IBOutlet private weak var detailsTBLview: UITableView!
    @IBOutlet private weak var walletLbl: UILabel!
    @IBOutlet private weak var shoppingDetals: UILabel!
    @IBOutlet private weak var paymentTypeLbl: UILabel!
    @IBOutlet private weak var paymentTypeLogo: UIImageView!
    @IBOutlet private weak var priceDetailsLbl: UILabel!
    @IBOutlet private weak var rateDetailsTblview: UITableView!
    @IBOutlet private weak var totalamountkeyLbl: UILabel!
    @IBOutlet private weak var totalAmountvalueLbl: UILabel!
    @IBOutlet private weak var shippinGDetailsLbl: UILabel!
    @IBOutlet private weak var deliveryTypelbl: UILabel!
    @IBOutlet private weak var userNamelbl: UILabel!
    @IBOutlet private weak var deliverylabel1: UILabel!
    @IBOutlet private weak var deliverylevel2: UILabel!
    @IBOutlet private weak var cityLbl: UILabel!
    @IBOutlet private weak var stateLbl: UILabel!
    @IBOutlet private weak var pincodeLbl: UILabel!
    @IBOutlet private weak var countryLbl: UILabel!
    @IBOutlet private weak var phoneLbl: UILabel!
    @IBOutlet weak var rateTblViewConstant: NSLayoutConstraint!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupMainUI()
        paymnetReviewAPI()
    }
    
    override func viewDidLayoutSubviews() {
        // resetTableHeaderViewHeight()
    }
    
    private func resetTableHeaderViewHeight() {
        guard let fotterview = detailsTBLview.tableFooterView else {
            return   }
        let size = fotterview.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize)
        if fotterview.frame.size.height != size.height {
            fotterview.frame.size.height = size.height
            detailsTBLview.tableHeaderView = fotterview
            detailsTBLview.layoutIfNeeded()
        }
    }
    
    //MARK:- Variables
    var useWalletAmt = Double()
    var netAmount = Double()
    var isWalletType = 0
    var orderId = ""
    var orderType = ""
    var paymentMethodId = ""
    var paymentMethodName = ""
    var paymentMethodImg = ""
    
    
    private func _setupMainUI(){
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        navigationItem.title = "app_cart_Review".localized
        payAmtBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        payAmtBtn.backgroundColor = UIColor.buttonbagroundColor
        cartItemsHeaderTxt.attributedText = "app_items".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!)
        shoppingDetals.attributedText = "app_payment_method".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 15.0)!)
        priceDetailsLbl.attributedText = "app_price_details".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
        payAmtBtn.setTitle("app_pay_amount".localized, for: .normal)
        payAmtBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        payAmtBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
    }
    //MARK:- Setup UI
    private func _setupUI(){
        _setupAddress()
        detailsTBLview.reloadData()
        rateDetailsTblview.reloadData()
        _setUpPaymentView()
    }
    
    private func _setupRateTblviewHeight() {
        var arrayHeight : CGFloat
        let array = viewModel.paymentReviewData?.priceDetail?.count ?? 0
        if isWalletType == 1 {
            if (viewModel.paymentReviewData?.priceDetail?.count ?? 0) > 4 {
                arrayHeight =  20
            } else {
                arrayHeight = 35
            }
        } else {
            if (viewModel.paymentReviewData?.priceDetail?.count ?? 0) > 4 {
                arrayHeight = 23
            } else {
                arrayHeight = 37
            }
        }
        let height = (array * Int(arrayHeight)) + 85
        rateTblViewConstant.constant = CGFloat(height)
    }
    
    private func _setupAddress(){
        var shippingAdressData : AddressList?
        shippinGDetailsLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        if viewModel.paymentReviewData?.shippingAddress?.ua_id == nil {
            shippinGDetailsLbl.text = "app_billing_details".localized
            shippingAdressData = viewModel.paymentReviewData?.billingAddress
        } else {
            shippinGDetailsLbl.text = "app_shipping_details".localized
            shippingAdressData = viewModel.paymentReviewData?.shippingAddress
         }
       // let shippingAdressData =
        deliveryTypelbl.attributedText = shippingAdressData?.ua_identifier?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!)
        userNamelbl.attributedText = shippingAdressData?.ua_name?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
        deliverylabel1.attributedText = shippingAdressData?.ua_address1?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
        deliverylevel2.attributedText = shippingAdressData?.ua_address2?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
        let city = shippingAdressData?.ua_city
        let state = shippingAdressData?.state_name
        cityLbl.attributedText = "\(city ?? ""),\(state ?? "")".toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!)
       // stateLbl.text = shippingAdressData?.state_name
        
        if let phone =  shippingAdressData?.ua_phone?.emptyIsNIL {
            phoneLbl.attributedText = ("app_phone_number".localized + ": " + phone).toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!)
        }
        
        if let zipCode =  shippingAdressData?.ua_zip?.emptyIsNIL {
            pincodeLbl.attributedText = ("app_zip".localized + ": " + zipCode).toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!)
        }
        countryLbl.attributedText = shippingAdressData?.country_name?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!)
        totalamountkeyLbl.attributedText = viewModel.paymentReviewData?.netPayable?.key?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 15.0)!)
        totalAmountvalueLbl.attributedText = viewModel.paymentReviewData?.netPayable?.value?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 15.0)!)
        _setupRateTblviewHeight()
        
    }
    
    private func _setUpPaymentView(){
        let currency = viewModel.paymentReviewData?.currencySymbol ?? ""
        walletLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        paymentTypeLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        if isWalletType == 0 {
            walletView.isHidden = true
            walletViewHeight.constant = 0
            paymentViewHeight.constant = 95
            paymentTypeLbl.text = paymentMethodName
            if let url = URL(string: paymentMethodImg ) {
                paymentTypeLogo.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
        } else if (isWalletType == 1 && netAmount > useWalletAmt) {
            walletLbl.text = "app_payment_to_be_made".localized + ": " + currency + "" + useWalletAmt.toString
            paymentTypeLbl.text = paymentMethodName
            if let url = URL(string: paymentMethodImg ) {
                paymentTypeLogo.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
        } else {
            paymentViewHeight.constant = 95
            seltedPaymentView.isHidden = true
            seltedPaymentViewHeight.constant = 0
            walletLbl.text = "app_payment_to_be_made".localized + ": " + currency + "" + netAmount.toString
        }
        
    }//
    
    
    @IBAction func pressPayAmtBtn(_ sender: Any) {
        if isWalletType == 1 && useWalletAmt > netAmount {
            self.paymentsdoneApi()
        }
        else{
            paymentsdoneApi()
        }
    }
    
}

// MARK:- Tableview Methods

extension ViewPaymentDetailsVC : UITableViewDataSource,UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == detailsTBLview {
            return viewModel.paymentReviewData?.products?.count ?? 0
        } else {
            return viewModel.paymentReviewData?.priceDetail?.count ?? 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == detailsTBLview {
            tableView.register(UINib.init(nibName: "shippingCellXib", bundle: nil), forCellReuseIdentifier: "shippingCellXib")
            let cell = tableView.dequeueReusableCell(withIdentifier: "shippingCellXib") as! shippingCellXib
            let productData = viewModel.paymentReviewData?.products?[indexPath.row]
            cell.shippingheight.constant = 0
            cell.shippingLbl.isHidden = true
            cell.productNameLbl.text = productData?.selprod_title
            cell.priceLbl.text = productData?.total
            cell.optionLabel.text = productData?.optionsTitle
            cell.quantityLbl.text = "app_quantity".localized + "\(productData?.quantity ?? ""), "
          //  cell.shopNameLbl.text = "app_Shop".localized + ": " + "\(productData?.shop_name ?? "")"
            cell.shopNameLbl.text = productData?.shop_name ?? ""
            if let url = URL(string: productData?.product_image_url ?? "") {
                cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
            cell.selectionStyle = .none
            return cell
        }
        else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! amountDetailscell
            cell.priceKeyLbl.text = viewModel.paymentReviewData?.priceDetail?[indexPath.row].key
            cell.priceValueLbl.text = viewModel.paymentReviewData?.priceDetail?[indexPath.row].value
            cell.selectionStyle = .none
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == detailsTBLview {
            return UITableView.automaticDimension
        }
        else {
            if isWalletType == 1 {
                if (viewModel.paymentReviewData?.priceDetail?.count ?? 0) > 4 {
                   return 20
                } else {
                    return 35
                }
            } else {
                if (viewModel.paymentReviewData?.priceDetail?.count ?? 0) > 4 {
                    return 23
                } else {
                    return 37
                }
            }
         }
    }
    
}


//MARK:- API Method

extension ViewPaymentDetailsVC {
    func paymnetReviewAPI(){
        Utils.showLoading(forTargetVC: self)
        viewModel.paymentReview{ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self._setupUI()
                }else{
                    self.showAlert(message: message)
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    func paymentsdoneApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.payment(order_type: orderType, order_id: orderId, pmethod_id: paymentMethodId){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success {
                    if self.isWalletType == 1 && self.useWalletAmt > self.netAmount {
                        self.walletChargeApi()
                    }
                    else{
                        let storyboard = AppStoryboard.PaymentDetails.instance
                        let paymentDoneVC = storyboard.instantiateViewController(withIdentifier: "PaymentDoneVC") as!  PaymentDoneVC
                        paymentDoneVC.orderID = self.orderId
                        paymentDoneVC.webString = self.viewModel.baseModelResponse?.orderPayment ?? ""
                        self.navigationController?.pushViewController(paymentDoneVC, animated: true)
                    }
                    
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            } }
    }
    
    func walletChargeApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.walletCharge(orderId : orderId){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    let storyboard = AppStoryboard.PaymentDetails.instance
                    let placeOrderVC = storyboard.instantiateViewController(withIdentifier: "OrderPlacedViewController") as!  OrderPlacedViewController
                    placeOrderVC.orderId = self.orderId
                    self.navigationController?.pushViewController(placeOrderVC, animated: true)
  
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            } }
    }
    
    
}




