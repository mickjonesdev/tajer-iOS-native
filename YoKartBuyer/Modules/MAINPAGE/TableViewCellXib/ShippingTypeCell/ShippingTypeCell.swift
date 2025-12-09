//
//  ShippingTypeCell.swift
//  YoKartBuyer
//
//  Created by SUMIT on 16/07/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

protocol ShippingMethodDelegate: AnyObject {
    func didSelectShippingMethod(_ data: [String: Any])
}

var selectedShippingIndex = 0


class ShippingTypeCell: UITableViewCell {
    
    @IBOutlet weak var selectShippingView: MSBView!
    @IBOutlet weak var selectShippingTxf: UITextField!
    @IBOutlet weak var expandIcon: UIImageView!
    @IBOutlet weak var viewShippingMethods: UIView!
    @IBOutlet weak var errorLbl: UILabel!
    @IBOutlet weak var errorView: UIView!
    @IBOutlet weak var warningImage: UIImageView!
    
    var orderTypeShippingModel: CartShopProductGroup?
    var shippingCode = ""
    var isShippingPluginActive = ""
    weak var delegate: ShippingMethodDelegate?
    var errorInSettingShipping = false
    var errorMsg = ""
    var productsType = 5
    var selectedShipping: RatesDataArrya? {
        didSet {
            selectShippingTxf.text = productsType == 5 ? ("\(selectedShipping?.title ?? "")(\(selectedShipping?.cost ?? ""))") :  "\(selectedShipping?.title ?? "")"
            selectShippingTxf.font = UIFont(name: DefaultFont.NunitoSansMedium.rawValue, size: 12.0)
            orderTypeShippingModel?.selectedShipping = selectedShipping
            
        }
    }
    private var shippingPicker: UIPickerView?
    
    func setupView(cartShopProductsVM: [RatesDataArrya]?) {
        let newOrderTypeShippingModel = CartShopProductGroup.init(products: [], shippingType: .order, availableShippings: cartShopProductsVM ?? [], combineItemsCode: "")
        orderTypeShippingModel = newOrderTypeShippingModel
        orderTypeShippingModel?.selectedShipping = selectedShipping
        selectShippingTxf.text = "app_shipping_not_available_msg".localized
        expandIcon.isHidden = true
        errorView.isHidden = true
        viewShippingMethods.isHidden = true
        errorView.backgroundColor = .clear
        warningImage.image = nil

        if orderTypeShippingModel?.availableShippings.count == 0 || errorInSettingShipping == true {
            // show shipping rates not available
            viewShippingMethods.layer.borderWidth = 0
            viewShippingMethods.isHidden = true
            viewShippingMethods.backgroundColor = .clear
            selectShippingTxf.text = ""
            errorLbl.numberOfLines = 0
            selectShippingTxf.font = UIFont(name: DefaultFont.NunitoSansMedium.rawValue, size: 16.0)
            if errorInSettingShipping {
                errorView.isHidden = false
                errorView.backgroundColor = .systemRed.withAlphaComponent(0.15)
                errorLbl.attributedText = errorMsg.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 12)!).addForgroundColor(.darkGray)
                warningImage.image = UIImage(named: "WarningIcon")
            }
        }
        else if let totalCount = orderTypeShippingModel?.availableShippings.count,
           totalCount > 0, orderTypeShippingModel?.selectedShipping == nil && errorInSettingShipping == false {
            viewShippingMethods.layer.borderWidth = 0
            viewShippingMethods.backgroundColor = .clear
            viewShippingMethods.isHidden = false
            errorView.isHidden = true
            selectShippingTxf.text = ""
            selectShippingTxf.isHidden = true
            expandIcon.isHidden = true
        }
        else {
            viewShippingMethods.layer.borderWidth = 0.7
            viewShippingMethods.backgroundColor = .white
            viewShippingMethods.isHidden = false
            errorView.isHidden = true
            selectShippingTxf.text = orderTypeShippingModel?.selectedShippingText
            selectShippingTxf.isHidden = false
            expandIcon.isHidden = false
        }
        
//        selectShippingTxf.isUserInteractionEnabled = (orderTypeShippingModel?.availableShippings.count ?? 0) <= 1 ? false : true
//        expandIcon.isHidden = (orderTypeShippingModel?.availableShippings.count ?? 0) <= 1

    }

    override func awakeFromNib() {
        super.awakeFromNib()
        self.selectShippingTxf.tintColor = .clear
        selectShippingTxf.delegate = self
        errorView.isHidden = true
        viewShippingMethods.isHidden = true
        errorView.backgroundColor = .clear
        warningImage.image = nil
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

//MARK: TextField Delegate Method

extension ShippingTypeCell: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        return false
    }
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        let picker = textField.addPickerView(withDelegate: self, dataSource: self)
        picker.tag = 1
        self.shippingPicker = picker
        textField.addCustomKeyBoardToobar(withReturnTitle: "app_done".localized, returnSelector: #selector(self.keyboardToolbarReturnBtnPressed(_:)), target: self)
        return true
    }
    
    @objc fileprivate func keyboardToolbarReturnBtnPressed(_ sender: Any) {
        self.contentView.endEditing(true)
        selectShippingTxf.resignFirstResponder()
        var shippingMethodsDic: [String: Any] = [:]
        var value = ""
        if isShippingPluginActive == "1" {
            value = selectedShipping?.service_code ?? ""
        } else {
            value = selectedShipping?.id ?? ""
        }
        shippingMethodsDic["shipping_services[\(shippingCode)]"] = value
        shippingMethodsDic.updateValue(DeliveryOptionsType.shipping.type, forKey: "fulfilmentType")
        print(shippingMethodsDic)
        delegate?.didSelectShippingMethod(shippingMethodsDic)
        if let picker = shippingPicker {
            let selectedRow = picker.selectedRow(inComponent: 0)
            selectedShippingIndex = selectedRow
            if let selectedRate = orderTypeShippingModel?.availableShippings[safe: selectedRow] {
                self.selectedShipping = selectedRate
            }
        }
    }
    
    override func canPerformAction(_ action: Selector, withSender sender: Any?) -> Bool {
        if action == #selector(UIResponderStandardEditActions.paste(_:)) {
            return false
        }
        return super.canPerformAction(action, withSender: sender)
    }
}

//MARK: PickerView Methods

extension ShippingTypeCell: UIPickerViewDelegate,UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        switch pickerView.tag {
        case 1:
            return  orderTypeShippingModel?.availableShippings.count ?? 0
        default:
            return 0
        }
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        guard  let shippingMethod = orderTypeShippingModel?.availableShippings[row] else { return "0"}
        selectedShipping = shippingMethod
        //+ "(\(AppCurrency)"
        return productsType == 5 ? (shippingMethod.title ?? "") + (shippingMethod.cost ?? "") + ")" : (shippingMethod.title ?? "")
       // return orderTypeShippingModel?.availableShippings[row].title
         
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        guard let ratesModel = orderTypeShippingModel?.availableShippings[row] else { return }
        selectShippingTxf.text = productsType == 5 ? ((ratesModel.title ?? "") + "(" + (ratesModel.cost ?? "") + ")") : (ratesModel.title ?? "")
        self.selectedShipping = orderTypeShippingModel?.availableShippings[row]
       
    }
}
