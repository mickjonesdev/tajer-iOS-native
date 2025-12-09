//
//  GroupShippingTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class GroupShippingTableViewCell: UITableViewCell {
    
    //MARK:- Static Array
    
    var sellerShippingMethodsArray = ["Free Delivery(Within 20 Days)","USPS(1 to 9 Business days $200.4)","USPS(1 to 6 Business days $250.4)","Fedex(1 to 4 Business days $300.4)","AIR(1 to 3 Business days $500.4)" ]
    
    @IBOutlet weak var productListCollectionView: UICollectionView!
    @IBOutlet weak var selectShippingView: MSBView!
    @IBOutlet weak var selectShippingTxf: UITextField!
    @IBOutlet weak var lblSelectShippingMhd: UILabel!
    @IBOutlet weak var expandIcon: UIImageView!
    @IBOutlet weak var customContainerView: UIView!

    
    private var selectedShipping: RatesDataArrya? {
        didSet {
            selectShippingTxf.text = "\(selectedShipping?.title ?? "")(\(selectedShipping?.cost ?? ""))"
            orderTypeShippingModel?.selectedShipping = selectedShipping
        }
    }
    
    //MARK:- Variables
    var orderTypeShippingModel: CartShopProductGroup?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        lblSelectShippingMhd.attributedText = "app_select_shipping_method".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.userAunteticationPageColor)
        selectShippingTxf.tintColor = .clear
        selectShippingTxf.delegate = self
        _registerCollectionViewCell()
        _setupCollectionViewMethods()
    }
    
    private func _setupCollectionViewMethods() {
        self.productListCollectionView.dataSource = self
        self.productListCollectionView.delegate = self
    }
    
    
    func setupView(cartShopProductsVM: CartShopProductGroup) {
        orderTypeShippingModel = cartShopProductsVM
        if let defaultShipping = orderTypeShippingModel?.availableShippings.first,
            orderTypeShippingModel?.selectedShipping == nil {
            orderTypeShippingModel?.selectedShipping = defaultShipping
            selectShippingTxf.text = orderTypeShippingModel?.selectedShippingText
        }
        expandIcon.isHidden = orderTypeShippingModel?.availableShippings.count == 1
        selectShippingTxf.isUserInteractionEnabled = orderTypeShippingModel?.availableShippings.count == 1 ? false : true
        productListCollectionView.reloadData()
    }
    
    func setSelectShippingView() {
        
    }
    
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
    private func _registerCollectionViewCell() {
        productListCollectionView.register(UINib.init(nibName: "ProductGroupingCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ProductGroupingCollectionViewCell")
    }
    
}

//MARK:- CollectionView Delegate Methods

extension GroupShippingTableViewCell: UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 40, height: 40)
    }
    
}

//MARK:- CollectionView dataSource Method

extension GroupShippingTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return orderTypeShippingModel?.products.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductGroupingCollectionViewCell", for: indexPath) as! ProductGroupingCollectionViewCell
        let productModel = orderTypeShippingModel?.products[indexPath.item]
        if let url = productModel?.productImageURL {
            cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
}

//MARK:- TextField Delegate Method

extension GroupShippingTableViewCell: UITextFieldDelegate {
    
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
         selectShippingTxf.resignFirstResponder()
    }
    
}

//MARK:- PickerView Methods

extension GroupShippingTableViewCell: UIPickerViewDelegate,UIPickerViewDataSource {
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
        return (shippingMethod.title ?? "") + "(\(AppCurrency)" + (shippingMethod.cost ?? "") + ")"
       // return orderTypeShippingModel?.availableShippings[row].title
         
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        guard let ratesModel = orderTypeShippingModel?.availableShippings[row] else { return }
        selectShippingTxf.text = (ratesModel.title ?? "") + "(" + (ratesModel.cost ?? "") + ")"
        self.selectedShipping = orderTypeShippingModel?.availableShippings[row]
       
    }
    
    
}


