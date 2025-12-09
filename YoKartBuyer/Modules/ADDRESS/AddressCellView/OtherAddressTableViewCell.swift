//
//  OtherAddressTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/30/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OtherAddressTableViewCell: UITableViewCell {
    @IBOutlet weak var radioBtn: UIButton!
    @IBOutlet private weak var addressTypeLbl: UILabel!
    @IBOutlet private weak var userNameLbl: UILabel!
    @IBOutlet private weak var fullAdresslbl: UILabel!
    @IBOutlet weak var deleteBtn: UIButton!
    @IBOutlet weak var editBtn: UIButton!
    @IBOutlet weak var imgSelectUnselect: UIImageView!
    
    //MARK:- Variables
    
    var selectAddress: ((Int) -> ())? = nil
    var editAddress: ((Int) -> ())? = nil
    
    var addressVM: AddressCellVM?
     
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    
    func setupUI(withAddressCellVM cellVM:  AddressCellVM) {
        addressVM = cellVM
//        radioBtn.setImage(UIImage(named: "radio-new-unselect"), for: .normal)
//        radioBtn.tintColor = .buttonbagroundColor
        imgSelectUnselect.image = UIImage(named: "radio-new-unselect")?.withRenderingMode(.alwaysTemplate)
        imgSelectUnselect.tintColor = .radioUnSelect
        addressTypeLbl.attributedText = cellVM.addressTypeString
        userNameLbl.attributedText = cellVM.userNameString
        fullAdresslbl.attributedText = cellVM.fullAdressString
        //editBtn.setTitle("app_edit".localized.uppercased(), for: .normal)
        //deleteBtn.setTitle("app_delete".localized.uppercased(), for: .normal)
        //editBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        //deleteBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
    }
    
    
    @IBAction func editAddressBtnPress(_ sender: UIButton) {
        editAddress?(sender.tag)
        
    }
    
    @IBAction func deleteBtnPress(_ sender: UIButton) {
        let alert = UIAlertController(title: "app_delete_Address".localized, message: "app_are_you_sure_you_want_to_delete_this_address".localized, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "app_delete".localized, style: .destructive, handler: { (action) in
            self.selectAddress?(sender.tag)
        }))
        alert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default, handler: nil))
        Utils.topViewController()?.present(alert, animated: true)
        
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
