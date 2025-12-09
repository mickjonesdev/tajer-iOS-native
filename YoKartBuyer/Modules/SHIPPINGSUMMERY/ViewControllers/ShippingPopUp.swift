//
//  ShippingPopUp.swift
//  YoKartBuyer
//
//  Created by Mac on 7/11/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit


//MARK:- Protocol Delegate Method
protocol selectShippingTypeDelegate {
    func selectshipping(shipping: ShippingMethodModel, forProductIndex index: Int)
}

class ShippingPopUp: BaseVC {
    
    @IBOutlet private weak var viewFirst: MSBView!
    @IBOutlet private weak var viewSecond: MSBView!
    @IBOutlet private weak var viewThird: MSBView!
    @IBOutlet private weak var popViewHeight: NSLayoutConstraint!
    @IBOutlet private weak var mainView: UIView!
    @IBOutlet private weak var cancelBtn: UIButton!
    @IBOutlet private weak var selectBtn: UIButton!
    @IBOutlet private weak var firstTxt: UITextField!
    @IBOutlet private weak var secondTxt: UITextField!
    @IBOutlet private weak var thirdTxt: UITextField!
    @IBOutlet private weak var ShippinhViewHeight: NSLayoutConstraint!
    
    //MARK: - Variables
    
    var ShippingMethodArr = [ShippingMethods]()
    var shippingPicker: UIPickerView?
    var titleArray = [String]()
    var value = ""
    var productKey = ""
    var shippingDelegate : selectShippingTypeDelegate?
    var index = Int()
    var shippingMethods = [ShippingMethodModel]()
    //CarrierServiceList
    
   
    //MARK:- Private Variables
    
    private var selectedShipping: ShippingMethods? {
        didSet {
            firstTxt.text = selectedShipping?.title
        }
    }
    
    private var selectedSellerRate: Rates? {
        didSet {
            firstTxt.text = selectedShipping?.title
        }
    }
    
    private var selectedShippingRate: Rates? {
        didSet {
            secondTxt.text = selectedShippingRate?.title
            guard let selectedRate = selectedShippingRate else { return }
            carrierListApi(carriertype : selectedRate.value ?? "")
        }
    }
    
    private var selectedCarrier: CarrierServiceList? {
        didSet {
           thirdTxt.text = selectedCarrier?.title
        }
     }
    
   
    //Instance View Model
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
       _setupPlaceHolderUI()
        setupView()
     }
    
    
    private func _setupPlaceHolderUI() {
        firstTxt.placeholder = "app_select_shipping".localized
        secondTxt.placeholder = "app_select_shipping".localized
        thirdTxt.placeholder = "app_select_shipping".localized
        cancelBtn.setTitle("app_cancel".localized, for: .normal)
        selectBtn.setTitle("app_add_shipping".localized, for: .normal)
        cancelBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        selectBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
    }
    
    func setupView() {
        if firstTxt.isEmpty {
            ShippinhViewHeight.constant = 150
            popViewHeight.constant = 50
            viewThird.isHidden = true
            viewSecond.isHidden = true
        }
        else if secondTxt.isEmpty {
            ShippinhViewHeight.constant = 200
            popViewHeight.constant = 100
            viewThird.isHidden = true
            viewSecond.isHidden = false
            firstTxt.isHidden = false
        }
        else{
            ShippinhViewHeight.constant = 270
            popViewHeight.constant = 150
            viewThird.isHidden = false
            viewSecond.isHidden = false
            firstTxt.isHidden = false
        }
    }
    
    func noDataFound() {
        if firstTxt.isEmpty {
            ShippinhViewHeight.constant = 150
            popViewHeight.constant = 50
            viewThird.isHidden = true
            viewSecond.isHidden = true
        }
        else if secondTxt.isEmpty {
            ShippinhViewHeight.constant = 200
            popViewHeight.constant = 100
            viewThird.isHidden = true
            viewSecond.isHidden = false
            firstTxt.isHidden = false
        }
    }
    
    
    
    //MARK:- Button Actions
    @IBAction func selectBtnActn(_ sender: Any) {
        
        if firstTxt.isEmpty {
            self.showAlert(message: "app_please_select_shipping_method".localized)
            return
        }
        
        if secondTxt.isEmpty {
            self.showAlert(message: "app_please_select_shipping_method".localized)
            return
        }
        
        
        guard let selectedShipping = selectedShipping else {
            // ALert No Shipping selected
            return
        }
        guard let selectedShippingRate = selectedShippingRate else {
            // ALert No Shipping selected
            return
        }
       
//        guard let selectedCarrierRate = selectedCarrier else {
//            // ALert No Shipping selected
//            return
//        }
       
        let selectedCarrierRate = selectedCarrier
        let selectionShipModel = ShippingMethodModel.init(shippingType: selectedShipping, selectedShippingRate: selectedShippingRate, selectedcarrier: selectedCarrierRate)
        
        shippingDelegate?.selectshipping(shipping: selectionShipModel, forProductIndex: index)
        self.dismiss(animated: true)
        
    }
    
    @IBAction func cancelBtnActn(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
}





//MARK:- Textfield Delegate Method

extension ShippingPopUp : UITextFieldDelegate {
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        if textField == firstTxt {
            let picker = textField.addPickerView(withDelegate: self, dataSource: self)
            picker.tag = 1
            textField.addCustomKeyBoardToobar(withReturnTitle: "app_done".localized, returnSelector: #selector(self.keyboardToolbarReturnBtnPressed(_:)))
        }
        else if (textField == secondTxt){
            let picker = textField.addPickerView(withDelegate: self, dataSource: self)
            picker.tag = 2
            textField.addCustomKeyBoardToobar(withReturnTitle: "app_done".localized, returnSelector: #selector(self.keyboardToolSecondReturnBtnPressed(_:)))
        }
        else{
            let picker = textField.addPickerView(withDelegate: self, dataSource: self)
            picker.tag = 3
            textField.addCustomKeyBoardToobar(withReturnTitle: "app_done".localized, returnSelector: #selector(self.keyboardToolbarThirdReturnBtnPressed(_:)))
        }
        return true
    }
    
    @objc fileprivate func keyboardToolbarReturnBtnPressed(_ sender: Any) {
        if firstTxt.isEmpty {
            setupView()
            firstTxt.resignFirstResponder()
        }
        else{
            if selectedShipping?.value == "2" {
                setupView()
                firstTxt.resignFirstResponder()
            }
            else{
                ShippinhViewHeight.constant = 200
                popViewHeight.constant = 100
                viewThird.isHidden = true
                viewSecond.isHidden = false
                firstTxt.isHidden = false
                firstTxt.resignFirstResponder()
            }
        }
    }
    
    @objc fileprivate func keyboardToolSecondReturnBtnPressed(_ sender: Any) {
        secondTxt.resignFirstResponder()
        
        
    }
    
    @objc fileprivate func keyboardToolbarThirdReturnBtnPressed(_ sender: Any) {
        thirdTxt.resignFirstResponder()
    }
    
    
    
}

//MARK:- Picker View Methods

extension ShippingPopUp : UIPickerViewDelegate,UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        switch pickerView.tag {
        case 1:
            return ShippingMethodArr.count
        case 2:
            return selectedShipping?.rates?.count ?? 0
        case 3:
            return viewModel.carrierList?.carrierServiceList?.count ?? 0
        default: return 0
        }
        
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        switch pickerView.tag {
        case 1:
             return ShippingMethodArr[row].title
        case 2:
            return selectedShipping?.rates?[row].title
        case 3:
            return viewModel.carrierList?.carrierServiceList?[row].title
        default: return nil
        }
    }
//
//    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
//        let pickerLabel = UILabel()
//        pickerLabel.font = UIFont(name: "System-Regular", size: 14)
//        pickerLabel.textAlignment = .center
//        pickerLabel.textColor = UIColor.black
//        pickerLabel.textAlignment = .center
//
//
//        return pickerLabel
//    }
    
    
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        switch pickerView.tag {
        case 1:
            if row == 0 { self.selectedShipping = nil } else {
                self.selectedShipping = ShippingMethodArr[row] }
            //self.selectedShipping = ShippingMethodArr[row]
        case 2:
            if row == 0 { self.selectedShippingRate = nil } else {
                self.selectedShippingRate = selectedShipping?.rates?[row] }
           // self.selectedShippingRate = selectedShipping?.rates?[row]
        case 3:
            if row == 0 { self.selectedCarrier = nil } else {
                self.selectedCarrier = viewModel.carrierList?.carrierServiceList?[row] }
           // self.selectedCarrier = viewModel.carrierList?.carrierServiceList?[row]
        default: break
        }
        
    }

}

//MARK:- API METHOD

//MARK:- Carrier List Api

extension ShippingPopUp {
    func carrierListApi(carriertype : String){
        Utils.showLoading(forTargetVC: self)
        viewModel.carrierServiceList(productkey: productKey, carriertype: carriertype){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
              //  Indicator.isEnabledIndicator = true
                if success{
                    if self.selectedShipping?.value == "2" {
                        if self.viewModel.carrierList?.carrierServiceList?.count == 0 ||  self.viewModel.carrierList?.carrierServiceList?.count == nil {
                            self.noDataFound()
                        } else {
                         self.setupView()
                        }
                     }
                    else{
                        self.ShippinhViewHeight.constant = 200
                        self.popViewHeight.constant = 100
                        self.viewThird.isHidden = true
                        self.viewSecond.isHidden = false
                        self.firstTxt.isHidden = false
                        self.secondTxt.resignFirstResponder()
                    }
                }else{
                    self.showAlert(message: message)
                }
            }else{
                if error?.code == -1009{
                }
            }
        }
    }
}

                    
               



                

