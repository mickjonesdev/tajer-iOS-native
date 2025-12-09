//
//  ReturnOrderDetailVC.swift
//  YoKartBuyer
//
//  Created by Mac on 9/3/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class ReturnOrderDetailVC: BaseVC {
    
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
    @IBOutlet fileprivate weak var requestTypeLbl   : UILabel!
    @IBOutlet fileprivate weak var orderAmountLbl   : UILabel!
    @IBOutlet fileprivate weak var returnStatusLbl  : UILabel!
    
    @IBOutlet fileprivate weak var orderIDStaticLbl         : UILabel!
    @IBOutlet fileprivate weak var requestDateStaticLbl     : UILabel!
    @IBOutlet fileprivate weak var productNameStaticLbl     : UILabel!
    @IBOutlet fileprivate weak var returnQtyStaticLbl       : UILabel!
    @IBOutlet fileprivate weak var returnReasonStaticLbl    : UILabel!
    @IBOutlet fileprivate weak var requestTypeStaticLbl     : UILabel!
    @IBOutlet fileprivate weak var orderAmountStaticLbl     : UILabel!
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
        requestTypeLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        orderAmountLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        returnStatusLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        orderIDStaticLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        requestDateStaticLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        productNameStaticLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        returnQtyStaticLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        returnReasonStaticLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        requestTypeStaticLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        orderAmountStaticLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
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
        self.topTitleLabel.text = "app_label_vendor_address".localized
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
        requestTypeStaticLbl.text = "app_label_request_type".localized + ": "
        orderAmountStaticLbl.text = "app_label_amount".localized + ": "
        returnStatusStaticLbl.text = "app_label_status".localized + ": "
        lblDownload.text = "app_downloads".localized
        
   
    }
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_return_request_details")
    }
    
    
    fileprivate func _setupVendorAddress() {
        
        var addressTxt: String = ""
        if let shopName = viewModel.orderReturnDetails?.vendorReturnAddress?.ura_name?.emptyIsNIL {
            addressTxt += shopName + "\n"
        }
        
        if let addressLine1 = viewModel.orderReturnDetails?.vendorReturnAddress?.ura_address_line_1?.emptyIsNIL {
            addressTxt += addressLine1 + "\n"
        }
        if let adddressLine2 = viewModel.orderReturnDetails?.vendorReturnAddress?.ura_address_line_2?.emptyIsNIL {
            addressTxt += adddressLine2 + "\n"
        }
        if let city = viewModel.orderReturnDetails?.vendorReturnAddress?.ura_city?.emptyIsNIL {
            addressTxt += city + "\n"
        }
        if let state =  viewModel.orderReturnDetails?.vendorReturnAddress?.state_name?.emptyIsNIL ,let country = viewModel.orderReturnDetails?.vendorReturnAddress?.country_name?.emptyIsNIL {
           // let zipCode = "app_zip".localized + ": " + zip
            addressTxt += state + "," + country + "\n"
        }
        
        if let zip = viewModel.orderReturnDetails?.vendorReturnAddress?.ura_zip?.emptyIsNIL {
              let zipCode = "app_zip".localized + ": " + zip
            addressTxt += zipCode + "\n"
        }
        
        if let phone = viewModel.orderReturnDetails?.vendorReturnAddress?.ura_phone?.emptyIsNIL, let code = viewModel.orderReturnDetails?.vendorReturnAddress?.ura_phone_dcode?.components(separatedBy: "-"),code.first?.emptyIsNIL != nil {
            addressTxt += "\("app_phone_number".localized): \(code.first ?? "")\(phone)"
        }else {
            if let phone = viewModel.orderReturnDetails?.vendorReturnAddress?.ura_phone?.emptyIsNIL {
                addressTxt += "\("app_phone_number".localized): \(phone)"
            }
        }
        
        self.vendorAddressLbl.attributedText = addressTxt.toAttributedString()
    }
    
    fileprivate func _setupData() {
        orderIDLbl.text = "\(viewModel.orderReturnDetails?.request?.orrequest_reference ?? "")"
        requestDateLbl.text = (viewModel.orderReturnDetails?.request?.orrequest_date ?? "")
        var productBrife = (viewModel.orderReturnDetails?.request?.op_selprod_title ?? "")
       
        if let brandName = viewModel.orderReturnDetails?.request?.op_brand_name {
            productBrife += "\n" + "app_caption_brand".localized + ": "  + brandName
        }
        
        if let modelName = viewModel.orderReturnDetails?.request?.op_product_model {
            productBrife += "\n" + "app_caption_model".localized + ": "   + modelName
        }
        productNameLbl.text = productBrife
       
        returnQtyLbl.text = "\(viewModel.orderReturnDetails?.request?.orrequest_qty ?? "0")"
        returnReasonLbl.text = "" + (viewModel.orderReturnDetails?.request?.orreason_title ?? "")
        
        requestTypeLbl.text = "" + (viewModel.orderReturnDetails?.request?.orRequestTypeTitle)!
        
        orderAmountLbl.text = " \(viewModel.orderReturnDetails?.request?.op_refund_amount ?? "")"
        returnStatusLbl.text = "" +  "" + (viewModel.orderReturnDetails?.request?.orRequestStatusTitle)!
        _setupVendorAddress()
        
        if viewModel.orderReturnDetails?.canWithdrawRequest == "1"{
            withdrawAmmoutView.isHidden = false
        } else {
          withdrawAmmoutView.isHidden = true
        }
        vwDowmload.isHidden = viewModel.orderReturnDetails?.request?.attachmentFile == "" ? true : false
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
        chattingVC.username = viewModel.orderReturnDetails?.request?.orrequest_reference ?? ""
        chattingVC.isWithDraw = viewModel.orderReturnDetails?.canWithdrawRequest ?? ""
        chattingVC.isComingFromReturnScreen = true
        chattingVC.hidesBottomBarWhenPushed = true
        chattingVC.isFromExchange = false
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

extension ReturnOrderDetailVC {
    func orderReturnDetailAPI(){
        Utils.showLoading(forTargetVC: self)
        viewModel.orderReturnRequestDetails(returnOrderId: orderReturnID){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self._setupData()
                } else {
                    self.showAlert(message: message)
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
        viewModel.withdrawOrderReturnRequest(returnOrderId: orderReturnID){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.navigationController?.popViewController(animated: true)
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
}

extension ReturnOrderDetailVC {
    
    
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
extension ReturnOrderDetailVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}




