//
//  VerticalGroupShippingTableViewCell.swift
//  YoKartBuyer
//
//  Created by iOS on 28/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class VerticalGroupShippingTableViewCell: UITableViewCell {

    @IBOutlet weak var layOutHeightTable: NSLayoutConstraint!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var selectShippingView: MSBView!
    @IBOutlet weak var selectShippingTxf: UITextField!
    @IBOutlet weak var expandIcon: UIImageView!
    @IBOutlet weak var viewShippingMethods: UIView!
    //MARK:- Variables
    var orderTypeShippingModel: CartShopProductGroup?
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    var productCount:Int?
    private var selectedShipping: RatesDataArrya? {
        didSet {
            selectShippingTxf.text = "\(selectedShipping?.title ?? "")(\(selectedShipping?.cost ?? ""))"
            selectShippingTxf.font = UIFont(name: DefaultFont.NunitoSansMedium.rawValue, size: 12.0)
            orderTypeShippingModel?.selectedShipping = selectedShipping
            
        }
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        self.selectShippingTxf.tintColor = .clear
        selectShippingTxf.delegate = self
        selectShippingView.layer.cornerRadius = 5
        selectShippingView.layer.borderColor = UIColor.textBlackColor.cgColor
        selectShippingView.layer.borderWidth = 1
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.backgroundColor = .clear
        self._registertableViewCell()
        if #available(iOS 15.0, *) {
            self.tableView.sectionHeaderTopPadding = 0.0
        } else {
            // Fallback on earlier versions
        }
        // Initialization code
    }
    private func _registertableViewCell() {
        tableView.register(UINib(nibName: "ProductShipingDetailTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductShipingDetailTableViewCell")
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    
    func setupView(cartShopProductsVM: CartShopProductGroup,productCount:Int) {
        self.productCount = productCount
        orderTypeShippingModel = cartShopProductsVM
        selectShippingTxf.text = "app_shipping_not_available_msg".localized
        expandIcon.isHidden = true
        if let defaultShipping = orderTypeShippingModel?.availableShippings.first,
            orderTypeShippingModel?.selectedShipping == nil {
            orderTypeShippingModel?.selectedShipping = defaultShipping
        }
        selectShippingTxf.text = orderTypeShippingModel?.selectedShippingText
        expandIcon.isHidden = (orderTypeShippingModel?.availableShippings.count ?? 0) <= 1
        selectShippingTxf.isUserInteractionEnabled = (orderTypeShippingModel?.availableShippings.count ?? 0) <= 1 ? false : true
       
        self.layOutHeightTable?.constant = CGFloat((orderTypeShippingModel?.products.count ?? 0)*200)
        tableView.reloadData{
            UIView.setAnimationsEnabled(false)
            self.tableView.beginUpdates()
            self.tableView.endUpdates()
            UIView.setAnimationsEnabled(true)
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.layOutHeightTable.constant = self.tableView.contentSize.height
            //self.layOutHeightTable?.constant = self.tableView.contentSize.height
            self.updateRowHeight?(self.tableView.contentSize.height)
        }
    }
}

//MARK:- TextField Delegate Method

extension VerticalGroupShippingTableViewCell: UITextFieldDelegate {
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
    override func canPerformAction(_ action: Selector, withSender sender: Any?) -> Bool {
        if action == #selector(UIResponderStandardEditActions.paste(_:)) {
            return false
        }
        return super.canPerformAction(action, withSender: sender)
    }
//    override func canPerformAction(_ action: Selector, withSender sender: Any?) -> Bool {
//        if action == #selector(UIResponderStandardEditActions.paste(_:)) {
//            return false
//        }
//        return super.canPerformAction(action, withSender: sender)
//    }
    
}
//MARK:- PickerView Methods

extension VerticalGroupShippingTableViewCell: UIPickerViewDelegate,UIPickerViewDataSource {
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
        return (shippingMethod.title ?? "") + (shippingMethod.cost ?? "") + ")"
       // return orderTypeShippingModel?.availableShippings[row].title
         
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        guard let ratesModel = orderTypeShippingModel?.availableShippings[row] else { return }
        selectShippingTxf.text = (ratesModel.title ?? "") + "(" + (ratesModel.cost ?? "") + ")"
        self.selectedShipping = orderTypeShippingModel?.availableShippings[row]
       
    }
}
//MARK:- TableView Methods

extension VerticalGroupShippingTableViewCell: UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductShipingDetailTableViewCell")as!ProductShipingDetailTableViewCell
        cell.setupData(model: orderTypeShippingModel?.products[indexPath.row], prodoctCount: productCount ?? 0)
        cell.viewDivider.isHidden = false
        cell.updateRowHeight = {
            //self.updateRowHeight?(cell.contentView.frame.height)
            UIView.setAnimationsEnabled(false)
            self.tableView.beginUpdates()
            self.tableView.endUpdates()
            UIView.setAnimationsEnabled(true)
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.layOutHeightTable.constant = self.tableView.contentSize.height
            self.updateRowHeight?(self.tableView.contentSize.height)
        }
        if ((orderTypeShippingModel?.products.count ?? 0) - 1) == indexPath.row{
            cell.viewDivider.isHidden = true
        }
        viewShippingMethods.isHidden = true
        if let productsArr = orderTypeShippingModel?.products[indexPath.row]{
            if productsArr.productModel?.is_physical_product == "1"{
                self.viewShippingMethods.isHidden = false
                //self.updateRowHeight?(0.0)
            }
        }
        cell.selectionStyle = .none
        return cell
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
       return orderTypeShippingModel?.products.count ?? 0
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
       return UITableView.automaticDimension
    }
}
