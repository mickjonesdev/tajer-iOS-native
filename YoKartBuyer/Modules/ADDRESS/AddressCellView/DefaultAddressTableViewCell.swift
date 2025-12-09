//
//  DefaultAddressTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 7/30/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class DefaultAddressTableViewCell: UITableViewCell {
    @IBOutlet weak var imgSelectUnselect: UIImageView!
    @IBOutlet private weak var radioBtn: UIButton!
    @IBOutlet private weak var addressTypeLbl: UILabel!
    @IBOutlet private weak var userNameLbl: UILabel!
    @IBOutlet private weak var fullAdressLbl: UILabel!
    @IBOutlet weak var editBtn: UIButton!
    @IBOutlet weak var mainView: MSBView!
    @IBOutlet weak var leading: NSLayoutConstraint!
    @IBOutlet weak var trailing: NSLayoutConstraint!
    
    //MARK:- Variable
    var editAddress: ((Int) -> ())? = nil
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func setupUI(withAddressCellVM cellVM:  AddressCellVM) {
       
//        radioBtn.setImage(UIImage(named: "radio-new-select"), for: .normal)
//        radioBtn.tintColor = .buttonbagroundColor
        imgSelectUnselect.image = UIImage(named: "radio-new-select")?.withRenderingMode(.alwaysTemplate)
        imgSelectUnselect.tintColor = .radioSelect
        addressTypeLbl.attributedText = cellVM.addressTypeString
        userNameLbl.attributedText = cellVM.userNameString
        fullAdressLbl.attributedText = cellVM.fullAdressString
        //editBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        //editBtn.setTitle("app_edit".localized.uppercased(), for: .normal)
    }
    

    @IBAction func editAddressBtnPress(_ sender: UIButton) {
        editAddress?(sender.tag)
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}


class AddAddressTableCell: UITableViewCell {
    
    @IBOutlet weak var addAddressBtn: UIButton!
    
    
    //MARK: Variables
    var addAddress: (() -> ())? = nil
    
    @IBAction func addAddressBtnAct(_ sender: UIButton) {
        addAddress?()
    }
    

}
