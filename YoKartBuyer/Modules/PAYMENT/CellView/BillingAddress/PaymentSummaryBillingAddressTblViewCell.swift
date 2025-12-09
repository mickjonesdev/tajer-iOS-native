//
//  PaymentSummaryBillingAddressTblViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 12/8/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class PaymentSummaryBillingAddressTblViewCell: UITableViewCell {
    @IBOutlet weak var checkBoxBtn: UIButton!
    @IBOutlet weak var usingSameforBillinglbl: UILabel!
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var userNameLbl: UILabel!
    @IBOutlet weak var fullAddresslbl: UILabel!
    @IBOutlet weak var changeBillingAddressLbl: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    private lazy var addressManagr: UserAddressManager = {
             return UserAddressManager()
         }()
    
    //MARK:- Variables
    
    var shippingAddress: AddressCellVM?
    var billingAddress: AddressCellVM?
    var isChangeBillingAddress: ((AddressCellVM) ->())? = nil

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        setupView()
        // Configure the view for the selected state
    }
    
    
    func setupView() {
        contentView.backgroundColor = .clear
        self.topView.backgroundColor = .black
        self.topView.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        self.topView.layer.cornerRadius = 10
        checkBoxBtn.tintColor = .white
        //changeBillingAddressLbl.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
     
        //changeBillingAddressLbl.tintColor = .userAunteticationPageColor
        changeBillingAddressLbl.setAttributedTitle("app_change".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline().uppercased(), for: .normal)
    }
    
    func setupView(shippingAddres: AddressCellVM?, billingAddress: AddressCellVM?) {
        self.billingAddress = billingAddress
        self.shippingAddress = shippingAddres
        if shippingAddres?.address?.addr_id == billingAddress?.address?.addr_id {
            checkBoxBtn.setImage(UIImage(named: "checkbox"), for: .normal)
            usingSameforBillinglbl.attributedText = "app_billing_shipping_same_msg".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.buttonTextColor)
            topView.isHidden = false
            bottomView.isHidden = true
        } else {
            let nextLine = "\n".toAttributedString()
            let combinebillingAddress = billingAddress?.addressTypeString ?? "".toAttributedString()
            combinebillingAddress.append(nextLine)
            combinebillingAddress.append(billingAddress?.userNameString ?? "".toAttributedString())
            userNameLbl.attributedText = combinebillingAddress//"\(billingAddress?.addressTypeString ?? "".toAttributedString())\n\(billingAddress?.userNameString ?? "".toAttributedString())\n".toAttributedString()
            fullAddresslbl.attributedText = billingAddress?.fullAdressString
            topView.isHidden = false
            checkBoxBtn.setImage(UIImage(named: "uncheck_box"), for: .normal)
            bottomView.isHidden = false
        }
    }
    
    
    @IBAction func changeAddressBtnPress(_ sender: Any) {
        Utils.topViewController()?.openAddressListPage(type: .isComingFromcartMode, isChangeBillingAddress: true, isBillingAddress: true, updateBillingAddress: true, addressVm: shippingAddress, delegate: self)
       // Utils.topViewController()?.openAddressListPage(type: .isComingFromcartMode, isChangeBillingAddress: true, addressVm: shippingAddress, delegate: self)
        
    }
    @IBAction func checkBoxtoggleBtnClick(_ sender: Any) {
        
        if shippingAddress?.address?.addr_id == billingAddress?.address?.addr_id {
            Utils.topViewController()?.openAddressListPage(type: .isComingFromcartMode, isChangeBillingAddress: true, isBillingAddress: true, updateBillingAddress: true, addressVm: shippingAddress, delegate: self)
         //   Utils.topViewController()?.openAddressListPage(type: .isComingFromcartMode, isChangeBillingAddress: true, addressVm: shippingAddress, delegate: self)
        } else {
            guard let shippingaddressId =  shippingAddress?.address?.addr_id?.toInt else { return }
            Utils.showLoading()
            self.addressManagr.changeShippingBillingAddress(shippingId: shippingaddressId, billingId: shippingaddressId) { (success) in
                Utils.hideLoading()
                if success {
                    self.isChangeBillingAddress?(self.shippingAddress!)
                }
            }
        }
    }
}



//MARK:- Delegate Methods

extension PaymentSummaryBillingAddressTblViewCell: UserAddressListDelegate {
    func billingAddress(_class: UserAddressListVC, didSelectBillingAddress: AddressCellVM?) {
        self.billingAddress = didSelectBillingAddress
        isChangeBillingAddress?(didSelectBillingAddress!)
    }
    
    
}
