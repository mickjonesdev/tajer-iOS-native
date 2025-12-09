//
//  SingleProductShippingTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class SingleProductShippingTableViewCell: UITableViewCell {
    
    @IBOutlet weak var productImage: MSBImageView!
    @IBOutlet weak var productnameLbl: UILabel!
    @IBOutlet weak var productOptionsLbl: UILabel!
    @IBOutlet weak var selectShippingHeaderLbl: UILabel!
    @IBOutlet weak var selectShippingTF: UITextField!
    @IBOutlet weak var tFHeightAnchor: NSLayoutConstraint!
    
    //MARK:- Variables
    var orderTypeShippingModel:CartShopProductGroup?
    
    
    private var selectedShipping: RatesDataArrya? {
        didSet {
            selectShippingTF.text = "\(selectedShipping?.title ?? "")(\(AppCurrency)\(selectedShipping?.cost ?? ""))"
            orderTypeShippingModel?.selectedShipping = selectedShipping
        }
    }
    
  
    override func awakeFromNib() {
        super.awakeFromNib()
        selectShippingTF.tintColor = .clear
        selectShippingTF.delegate = self
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupView(cartShopProductsVM: CartShopProductGroup) {
        orderTypeShippingModel = cartShopProductsVM
        let productCellVM: CartShopProduct? = cartShopProductsVM.products.first
        selectShippingHeaderLbl.font = UIFont.appFont(.NunitoSansBold, size: 14.0)
        if let url = productCellVM?.productImageURL {
            productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        
        if productCellVM?.isDigitalProduct == "1" {
           // selectShippingHeaderLbl.text = "Product not available for shipping"
            selectShippingHeaderLbl.textColor = .redThemeColor
            tFHeightAnchor.constant = 0
        } else {
            if cartShopProductsVM.availableShippings.count != 0 {
                selectShippingHeaderLbl.text = "app_shipping_by_other_method".localized
                selectShippingHeaderLbl.textColor = .userAunteticationPageColor
                tFHeightAnchor.constant = 40
                if let defaultShipping = orderTypeShippingModel?.availableShippings.first,
                    orderTypeShippingModel?.selectedShipping == nil {
                    orderTypeShippingModel?.selectedShipping = defaultShipping
                    selectShippingTF.text = orderTypeShippingModel?.selectedShippingText
                }
            } else {
                selectShippingHeaderLbl.text = "app_shipping_not_available_msg".localized
                selectShippingHeaderLbl.textColor = .redThemeColor
                tFHeightAnchor.constant = 0
            }
        }
        
       
        productnameLbl.attributedText = productCellVM?.productTitle?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!)
        productOptionsLbl.attributedText = productCellVM?.options?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!)
        
    }
}


extension SingleProductShippingTableViewCell: UITextFieldDelegate {
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        return false
    }
    
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        let picker = textField.addPickerView(withDelegate: self, dataSource: self)
        picker.tag = 1
        
        textField.addCustomKeyBoardToobar(withReturnTitle: "app_done".localized, returnSelector: #selector(self.keyboardToolbarReturnBtnPressed(_:)), target: self)
        return true
    }
    
    @objc fileprivate func keyboardToolbarReturnBtnPressed(_ sender: Any) {
         self.contentView.endEditing(true)
        selectShippingTF.resignFirstResponder()
    }
    
}


//MARK:- PickerView Methods

extension SingleProductShippingTableViewCell: UIPickerViewDelegate,UIPickerViewDataSource {
   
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
        guard let ratesModel = orderTypeShippingModel?.availableShippings[row] else { return "0"}
         return (ratesModel.title ?? "") + "(" + (ratesModel.cost ?? "") + ")"
         
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        guard let ratesModel = orderTypeShippingModel?.availableShippings[row] else { return }
        selectShippingTF.text = (ratesModel.title ?? "") + "(\(AppCurrency)" + (ratesModel.cost ?? "") + ")"
    }
    
    
}
