//
//  ExchangeRequestDetailVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 23/01/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class ExchangeRequestDetailVC: UIViewController {

    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var stackView: UIStackView!
    
    @IBOutlet weak var vwDowmload: UIView!
    @IBOutlet fileprivate weak var topTitleLabel: UILabel!
    @IBOutlet fileprivate weak var vendorAddressLbl: UILabel!
    
    @IBOutlet fileprivate weak var orderIDLbl       : UILabel!
    @IBOutlet fileprivate weak var requestDateLbl   : UILabel!
    @IBOutlet fileprivate weak var productNameLbl   : UILabel!
    @IBOutlet fileprivate weak var returnQtyLbl     : UILabel!
    @IBOutlet fileprivate weak var returnReasonLbl  : UILabel!
   // @IBOutlet fileprivate weak var requestTypeLbl   : UILabel!
  //  @IBOutlet fileprivate weak var orderAmountLbl   : UILabel!
    @IBOutlet fileprivate weak var returnStatusLbl  : UILabel!
    
    @IBOutlet fileprivate weak var orderIDStaticLbl         : UILabel!
    @IBOutlet fileprivate weak var requestDateStaticLbl     : UILabel!
    @IBOutlet fileprivate weak var productNameStaticLbl     : UILabel!
    @IBOutlet fileprivate weak var returnQtyStaticLbl       : UILabel!
    @IBOutlet fileprivate weak var returnReasonStaticLbl    : UILabel!
   // @IBOutlet fileprivate weak var requestTypeStaticLbl     : UILabel!
   // @IBOutlet fileprivate weak var orderAmountStaticLbl     : UILabel!
    @IBOutlet fileprivate weak var returnStatusStaticLbl    : UILabel!
    
    @IBOutlet weak var imgVwDownload: UIImageView!
    
    @IBOutlet fileprivate weak var withdrawAmmoutView: UIView!
    @IBOutlet fileprivate weak var withdrawLbl: UILabel!
    @IBOutlet fileprivate weak var messageLbl: UILabel!
    @IBOutlet weak var withdrawarrowImg: UIImageView!
    @IBOutlet weak var messageArrowImage: UIImageView!
    
    @IBOutlet weak var lblDownload: UILabel!
    //MARK:- Variables
    
    lazy private var viewModelDownload = { return UserVM() }()
    
    var orderReturnID = ""
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupStaticUI()
        orderReturnDetailAPI()
        self.setupHeaderView()
       }
    
    
    fileprivate func _setupStaticUI(){
        
        topTitleLabel.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        vendorAddressLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        orderIDLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        requestDateLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        productNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        returnQtyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        returnReasonLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        
      //  requestTypeLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        //orderAmountLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        
        returnStatusLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        orderIDStaticLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        requestDateStaticLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        productNameStaticLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        returnQtyStaticLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        returnReasonStaticLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
       // requestTypeStaticLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
      //  orderAmountStaticLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        returnStatusStaticLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        
        withdrawLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        messageLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        lblDownload.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        withdrawarrowImg.image = UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection()
        messageArrowImage.image = UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection()
        withdrawarrowImg.tintColor = UIColor.appThemeNavigationColor
        messageArrowImage.tintColor = UIColor.appThemeNavigationColor
        imgVwDownload.tintColor = .appThemeNavigationColor
        
      //  self.navigationItem.title = "app_return_request_details".localized
        self.topTitleLabel.text = "app_vendor_exchange_address".localized
        messageLbl.text = "app_btn_messages".localized
        withdrawLbl.text = "app_btn_withdraw".localized
        withdrawLbl.textColor = UIColor.appThemeNavigationColor
        messageLbl.textColor = UIColor.appThemeNavigationColor
        lblDownload.textColor = UIColor.appThemeNavigationColor
        returnStatusLbl.textColor = UIColor.appThemeNavigationColor
        orderIDStaticLbl.text = "app_label_id".localized + ": "
        productNameStaticLbl.text = "app_label_product".localized + ": "
        returnQtyStaticLbl.text = "app_label_qtyy".localized + ": "
        returnReasonStaticLbl.text = "app_reason".localized
       // requestTypeStaticLbl.text = "app_label_request_type".localized + ": "
      //  orderAmountStaticLbl.text = "app_label_amount".localized + ": "
        returnStatusStaticLbl.text = "app_label_status".localized + ": "
        lblDownload.text = "app_downloads".localized
        
   
    }
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_exchange_request_details")
    }
    
    
    fileprivate func _setupVendorAddress() {
        
        var addressTxt: String = ""
        if let shopName = viewModel.orderExchangeDetails?.vendorReturnAddr.returnName?.emptyIsNIL {
            addressTxt += shopName + "\n"
        }
        
        if let addressLine1 = viewModel.orderExchangeDetails?.vendorReturnAddr.addressLine1?.emptyIsNIL {
            addressTxt += addressLine1 + "\n"
        }
        
        if let adddressLine2 = viewModel.orderExchangeDetails?.vendorReturnAddr.addressLine2?.emptyIsNIL {
            addressTxt += adddressLine2 + "\n"
        }
        if let city = viewModel.orderExchangeDetails?.vendorReturnAddr.city?.emptyIsNIL {
            addressTxt += city + "\n"
        }
        if let state =  viewModel.orderExchangeDetails?.vendorReturnAddr.state?.emptyIsNIL ,let country = viewModel.orderExchangeDetails?.vendorReturnAddr.country?.emptyIsNIL {
           // let zipCode = "app_zip".localized + ": " + zip
            addressTxt += state + "," + country + "\n"
        }
        
        if let zip = viewModel.orderExchangeDetails?.vendorReturnAddr.zipCode?.emptyIsNIL {
              let zipCode = "app_zip".localized + ": " + zip
            addressTxt += zipCode + "\n"
        }
        
        if let phone = viewModel.orderExchangeDetails?.vendorReturnAddr.phoneNumber?.emptyIsNIL, let code = viewModel.orderExchangeDetails?.vendorReturnAddr.phoneCode?.components(separatedBy: "-"),code.first?.emptyIsNIL != nil {
            addressTxt += "\("app_phone_number".localized): \(code.first ?? "")\(phone)"
        }else {
            if let phone = viewModel.orderExchangeDetails?.vendorReturnAddr.phoneNumber?.emptyIsNIL {
                addressTxt += "\("app_phone_number".localized): \(phone)"
            }
        }
        
        self.vendorAddressLbl.attributedText = addressTxt.toAttributedString()
    }
    
    fileprivate func _setupData() {
        orderIDLbl.text = "\(viewModel.orderExchangeDetails?.exchangeRequest.requestReference ?? "")"
        requestDateLbl.text = (viewModel.orderExchangeDetails?.exchangeRequest.requestDate ?? "")
        var productBrife = (viewModel.orderExchangeDetails?.exchangeRequest.selectedProductTitle ?? "")
       
        if let brandName = viewModel.orderExchangeDetails?.exchangeRequest.brandName {
            productBrife += "\n" + "app_caption_brand".localized + ": "  + brandName
        }
        
        if let modelName = viewModel.orderExchangeDetails?.exchangeRequest.productModel {
            productBrife += "\n" + "app_caption_model".localized + ": "   + modelName
        }
        productNameLbl.text = productBrife
       
        returnQtyLbl.text = "\(viewModel.orderExchangeDetails?.exchangeRequest.requestQty ?? "0")"
        returnReasonLbl.text = "" + (viewModel.orderExchangeDetails?.exchangeRequest.reasonTitle ?? "")
        
       // requestTypeLbl.text = "" + (viewModel.orderExchangeDetails?.exchangeRequest.orRequestTypeTitle)!
        
      //  orderAmountLbl.text = " \(viewModel.orderExchangeDetails?.exchangeRequest.refundAmount ?? "")"
        returnStatusLbl.text = "" +  "" + (viewModel.orderExchangeDetails?.exchangeRequest.requestStatusTitle)!
        
        _setupVendorAddress()
        
        if viewModel.orderExchangeDetails?.canRequestWithdrawal == "1"{
            withdrawAmmoutView.isHidden = false
        } else {
          withdrawAmmoutView.isHidden = true
        }
        vwDowmload.isHidden = viewModel.orderExchangeDetails?.exchangeRequest.attachmentUrl == "" ? true : false
    }
     
    @IBAction func withdrawBtnpress(_ sender: Any) {
        
        let alert = UIAlertController(title: "app_yo_kart".localized, message: "app_want_to_withdraw_request".localized, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_Ok".localized, style: .destructive, handler: { (action) in
            self.withDrawOrderAPI()
        }))
        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
        self.present(alert, animated: true)
        
    }
    //
    
    @IBAction func messageBtnpress(_ sender: Any) {
        let storyboard = AppStoryboard.MessageView.instance
        let chattingVC = storyboard.instantiateViewController(withIdentifier: "ChatVC") as! ChatVC
        chattingVC.returnOrderId = orderReturnID
        chattingVC.username = viewModel.orderExchangeDetails?.exchangeRequest.requestReference ?? ""
        chattingVC.isWithDraw = viewModel.orderExchangeDetails?.canRequestWithdrawal ?? ""
        chattingVC.isComingFromReturnScreen = false
        chattingVC.isFromExchange = true
        chattingVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(chattingVC, animated: true)
    }
    @IBAction func btnActionDownload(_ sender: Any) {
        
        let urlString = viewModel.orderReturnDetails?.request?.attachmentFile
         guard let urlDownload = urlString  else  {
             return
        }
        getTempToken(downloadUrl: urlDownload)
    }
}


//MARK:- API Methods

extension ExchangeRequestDetailVC {
    func orderReturnDetailAPI(){
        Utils.showLoading(forTargetVC: self)
        viewModel.orderExchangeRequestDetails(returnOrderId: orderReturnID){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self._setupData()
                } else {
                   // self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    func withDrawOrderAPI(){
        Utils.showLoading(forTargetVC: self)
        viewModel.withdrawOrderExchangeRequest(returnOrderId: orderReturnID){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.navigationController?.popViewController(animated: true)
                } else {
                    //self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    
    
    
}//

extension ExchangeRequestDetailVC {
    
    
    func getTempToken(downloadUrl  : String?){
        
        self.viewModelDownload.getTempToken { (success, message, error) in
            if error == nil {
                if success{
                    let tempId = self.viewModelDownload.aggrementUrl?.tempToken
                    let userId = UserDeafultData.UserID
                    let downloadUrl = "\(downloadUrl ?? "")&ttk=\(tempId ?? "")&user_id=\(userId ?? "")"
                    if let url = URL(string: downloadUrl), UIApplication.shared.canOpenURL(url) {
                        //self.navigationController?.removeViewController(MainDownloadVC.self)
                        UIApplication.shared.open(url, options: [:])
                        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 1) {
                            self.navigationController?.popViewController(animated: false)
                        }
                    }
                } else {
                    
                }
            } else {
                if error?.code == -1009{
                    
                }
            }
        }
    }
}
extension ExchangeRequestDetailVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}




