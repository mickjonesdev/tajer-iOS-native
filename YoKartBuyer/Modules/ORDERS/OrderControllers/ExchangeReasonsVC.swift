//
//  ExchangeReasonsVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 24/01/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit
class ExchangeOrderRequestModel {
    var op_id: Int?
    var orrequest_qty : Int?
    var orrequest_returnreason_id: Int?
    //var orrequest_type: Int?
    var orrmsg_msg: String?
    var uploadedImg : UIImage?
    
    func  exchangeParameters() -> [String: Any] {
        var dict = [String:Any]()
        dict["op_id"] = op_id
        dict["oerequest_qty"] = orrequest_qty
        dict["oerequest_returnreason_id"] = orrequest_returnreason_id
      //  dict["oerequest_type"] = orrequest_type
        dict["oermsg_msg"] = orrmsg_msg
        dict["file"] = uploadedImg
        return dict
    }
}


class ExchangeReasonsVC: BaseVC {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    @IBOutlet weak var resonTbView: UITableView!
    @IBOutlet weak var tblViewHeight: NSLayoutConstraint!
    @IBOutlet weak var messageTxt: UITextView!
    @IBOutlet weak var submitBtn: MSBButton!
    @IBOutlet weak var cameraBTn: UIButton!
    @IBOutlet weak var cameraBTnHeight: NSLayoutConstraint!
    @IBOutlet weak var quantityStaticLabel: UILabel!
    @IBOutlet weak var quantityValue: UILabel!
    @IBOutlet weak var quantityViewHeight: NSLayoutConstraint!
    @IBOutlet weak var quantityView: MSBView!
    @IBOutlet weak var pickUiView: UIView!
    @IBOutlet weak var pickerView: UIPickerView!
    @IBOutlet weak var cancelBtn: UIButton!
    @IBOutlet weak var selectBtn: UIButton!
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var btnClearImage: UIButton!
    var selectedBtnCancel = false
    
    
    //Mark:- Variables
    var productId = Int()
    var seltedindex = 0
    var seletedReson = Int()
    var isComingForReturn = false
    var productQuanitiy = Int()
    
    var updatedImage : UIImage? =  nil
    var productTotalQuantity = ""
    fileprivate var quantityArr : [String] = []
    fileprivate var returnQuantity = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.pickerView.dataSource = self
        self.pickerView.delegate = self
        _setupUI()
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        selectedBtnCancel == true ?  headerView.setTitleHeader(title: "app_cancel") : headerView.setTitleHeader(title: "app_exchange")
    }
    private func _setupUI(){
        self.setupHeaderView()
        self.view.backgroundColor = .lightGrayColor//appBaggroundColor
        quantityStaticLabel.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        btnClearImage.isHidden = true
        btnClearImage.layer.cornerRadius = 5
        //btnClearImage.layer.borderColor = UIColor.black.cgColor
        //btnClearImage.layer.borderWidth = 0.5
        quantityStaticLabel.text = selectedBtnCancel == true ? "app_reason_for_cancellation".localized : "app_exchange_qty".localized
        submitBtn.setTitle("app_submit".localized, for: .normal)
        submitBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        submitBtn.backgroundColor = UIColor.buttonbagroundColor
        //navigationItem.title =    selectedBtnCancel == true ?  "app_cancel".localized : "app_return_".localized
        messageTxt.layer.cornerRadius = 7
        messageTxt.layer.borderColor = UIColor.lightGray.cgColor
        messageTxt.layer.borderWidth = 0.3
        messageTxt.layer.masksToBounds = true
        messageTxt.text = "app_write_your_message".localized
        messageTxt.textColor = UIColor.lightGray
        if isComingForReturn == true {
            returnResonApi()
            cameraBTnHeight.constant = 80
            quantityViewHeight.constant = 45
            quantityView.isHidden = false
            if productTotalQuantity == "1"{
                returnQuantity = productTotalQuantity
            } else {
                for i in 1...productQuanitiy {
                    quantityArr.append(i.toString)
                }
            }
        }
        else{
            cancellationResonApi()
            cameraBTnHeight.constant = 0
            quantityViewHeight.constant = 0
            quantityView.isHidden = true
            
        }
    }
    @IBAction func selelctQuantityPress(_ sender: Any) {
        if productTotalQuantity == "1" || productTotalQuantity == "0"{
            return
        } else {
            pickUiView.isHidden = false
        }
        
    }
    
    @IBAction func selectBtnPress(_ sender: Any) {
        pickUiView.isHidden = true
    }
    @IBAction func cancelBtnPress(_ sender: Any) {
        self.quantityValue.attributedText = ("1").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!)
        returnQuantity = "1"
        pickUiView.isHidden = true
    }
    
    @IBAction func cameraBtnActn(_ sender: Any) {
        let picker = PickerController()
        picker.selectImage(self){ image in
            self.updatedImage = image
            self.cameraBTn.setImage(self.updatedImage, for: .normal)
            self.btnClearImage.isHidden = false
        }
    }
    @IBAction func actionClearImage(_ sender: Any) {
        self.updatedImage = nil
        self.cameraBTn.setImage(UIImage(named: "gallery"), for: .normal)
        self.btnClearImage.isHidden = true
    }
    
    @IBAction func subMitBtnActn(_ sender: Any) {
        
        if messageTxt.text == "app_write_your_message".localized || messageTxt.text?.isEmpty ?? true {
            self.showAlert(message: "app_please_enter_message".localized)
            return
        }
        
        // Check if image is selected
        if updatedImage == nil {
            self.showAlert(message: "app_please_select_image".localized)
            return
        }
        
        returnRequestApi()
    }
}
    
    //MARK:- Textview Delegate Methods
    extension ExchangeReasonsVC : UITextViewDelegate {
        
        func textViewDidBeginEditing(_ textView: UITextView) {
            if textView.textColor == UIColor.lightGray {
                textView.text = nil
                textView.textColor = UIColor.black
            }
        }
        
        func textViewDidEndEditing(_ textView: UITextView) {
            if textView.text.isEmpty {
                textView.text = "app_write_your_message".localized
                textView.textColor = UIColor.lightGray
            }
        }
    }
    
    
    //MARK:- Picker View Methods
    
    
    
    
    
    //Mark:- TableViewM Methods
    
    extension ExchangeReasonsVC : UITableViewDelegate,UITableViewDataSource {
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return  viewModel.resonsRespons?.reasons?.count ?? 0
        }
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            tableView.register(UINib.init(nibName: "resonCellxib", bundle: nil), forCellReuseIdentifier: "resonCellxib")
            let cell = tableView.dequeueReusableCell(withIdentifier: "resonCellxib") as! resonCellxib
            cell.selectionStyle = .none
            cell.contentView.backgroundColor = .lightGrayColor//appBaggroundColor
            let resons = viewModel.resonsRespons?.reasons?[indexPath.row]
            cell.resonTxt.numberOfLines = 0
            cell.resonTxt.text = resons?.value
            if seltedindex == indexPath.row {
                cell.radioImg.image = UIImage(named: "radio_click")
                cell.radioImg.tintColor = UIColor.appThemeNavigationColor
            }
            else{
                cell.radioImg.image = UIImage(named: "radio_unclick")
                cell.radioImg.tintColor = UIColor.lightGray
            }
            
            return cell
        }
        
        func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
            print(indexPath.row)
            seltedindex = indexPath.row
            resonTbView.reloadData()
        }
        
        func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            return 45
        }
    }
    
    //MARK:- Api Methos
    

    extension ExchangeReasonsVC {
        func cancellationResonApi(){
            Utils.showLoading(forTargetVC: self)
            viewModel.cancelationResons{ (success, message, error) in
                Utils.hideLoading(forTargetVC: self)
                if error == nil{
                    if success{
                        self.resonTbView.reloadData()
                        let height = self.resonTbView.contentSize.height
                        self.tblViewHeight.constant = height
                    }else{
                    }
                }else{
                    if error?.code == -1009{
                    }
                    //self.showAlert(message: error?.domain)
                }
            }
        }
        
        func cancelRequestApi(){
            Utils.showLoading(forTargetVC: self)
            seletedReson = viewModel.resonsRespons?.reasons?[seltedindex].key?.toInt ?? 0
            viewModel.cancelRequest(ocrequest_ocreason_id: seletedReson, ocrequest_message: messageTxt.text, op_id: productId) { (success, message, error) in
                Utils.hideLoading(forTargetVC: self)
                if error == nil{
                    if success{
                        self.showAlert(message: message, title: "", otherButtons: nil, cancelTitle: "app_Ok".localized, cancelAction: { (Action) in
                                        let viewcontrollers = self.navigationController?.viewControllers
                                        for viewcontroller in viewcontrollers!{
                                            print(viewcontroller)
                                            if viewcontroller is OrderDetailsViewController {
                                                self.navigationController?.popToViewController(viewcontroller, animated: true)
                                                NotificationCenter.default.post(name: Notification.Name("orderVC"), object: nil)
                                            }
                                        }})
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
        
        func returnResonApi(){
            Utils.showLoading(forTargetVC: self)
            viewModel.exchangeResons(productId: productId.toString){ (success, message, error) in
                Utils.hideLoading(forTargetVC: self)
                if error == nil{
                    if success{
                        self.resonTbView.reloadData()
                        let height = self.resonTbView.contentSize.height
                        self.tblViewHeight.constant = height
                    }else{
                    }
                }else{
                    if error?.code == -1009{
                    }
                    //self.showAlert(message: error?.domain)
                }
            }
        }
        
            func returnRequestApi(){
                Utils.showLoading(forTargetVC: self)
                seletedReson = viewModel.resonsRespons?.reasons?[seltedindex].key?.toInt ?? 0
                let returnReqModel = ExchangeOrderRequestModel()
                returnReqModel.op_id = productId
                returnReqModel.orrequest_qty = returnQuantity.toInt ?? 1
                returnReqModel.orrequest_returnreason_id = seletedReson
                //returnReqModel.orrequest_type = 2
                returnReqModel.orrmsg_msg = messageTxt.text
                returnReqModel.uploadedImg = updatedImage ?? UIImage()
        
                APIHelper.makeAPIRequest(forAPI: .exchangeRequest(param: returnReqModel), successCompletion: { [weak self] (responseMsg) in
                    guard let `self` = self else { return }
                    self.showAlert(message: responseMsg, title: "", otherButtons: nil, cancelTitle: "app_Ok".localized, cancelAction: { (Action) in
                        let viewcontrollers = self.navigationController?.viewControllers
                        for viewcontroller in viewcontrollers!{
                            print(viewcontroller)
                            if viewcontroller is OrderListVC{
                                self.navigationController?.popToViewController(viewcontroller, animated: true)
                                NotificationCenter.default.post(name: Notification.Name("orderVC"), object: nil)
                            }
                        }})
                }) { [weak self] (error) in
                    guard let `self` = self else { return }
                    // self.showAlert(message: error.localizedDescription)
                }
            }
        }




extension ExchangeReasonsVC : UIPickerViewDataSource, UIPickerViewDelegate {
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return self.quantityArr.count
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return self.quantityArr[row]
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
       // self.textField.text = self.titles[row]
        self.quantityValue.text = self.quantityArr[row]
        self.returnQuantity = self.quantityArr[row]
        
    }
}
extension ExchangeReasonsVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}



