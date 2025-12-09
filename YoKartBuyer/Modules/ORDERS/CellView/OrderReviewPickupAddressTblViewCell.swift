//
//  OrderReviewPickupAddressTblViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/28/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderReviewPickupAddressTblViewCell: UITableViewCell {
    @IBOutlet weak var headerLabel: UILabel!
    @IBOutlet weak var userNameLbl: UILabel!
    @IBOutlet weak var addressTxt: UILabel!
//    @IBOutlet weak var pickupSlotTimeLbl: UILabel!
//    @IBOutlet weak var pickupSlotDate: UILabel!
//    @IBOutlet weak var pickupkeyLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        _setupFont()
    }
    
    private func _setupFont() {
        headerLabel.font = UIFont.appFont(.NunitoSansBold, size: 14.0)
        userNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        addressTxt.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
//        pickupSlotTimeLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
//        pickupSlotDate.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
//        pickupkeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
    }
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    func setupView(model: ViewOrderDetail?) {
        let pickupAddressModel = model?.pickupAddress
        headerLabel.text = "app_pickup_details".localized
      //  pickupkeyLbl.text = "app_pickup_date_and_time".localized
        var pnoneWithCode = ""
        if let phone = pickupAddressModel?.oua_phone?.emptyIsNIL, let code = pickupAddressModel?.oua_phone_dcode?.components(separatedBy: "-"), code.first?.emptyIsNIL != nil {
            pnoneWithCode = "\(code.first ?? "")\(phone)"
        }
        userNameLbl.text =  "\(pickupAddressModel?.oua_name ?? "") | \(pnoneWithCode)"
        
        var adddressTxt = ""
        
        if let address1 = pickupAddressModel?.oua_address1?.emptyIsNIL {
            adddressTxt += address1 + "\n"
        }
        if let address2 = pickupAddressModel?.oua_address2?.emptyIsNIL {
            adddressTxt += address2 + "\n"
        }
        if let city = pickupAddressModel?.oua_city?.emptyIsNIL {
            adddressTxt += city + ", "
        }
        if let state = pickupAddressModel?.oua_state {
            adddressTxt += state + ", "
        }
        if let country = pickupAddressModel?.oua_country?.emptyIsNIL {
            adddressTxt += country + "\n"
        }
        
        if let zip = pickupAddressModel?.oua_zip?.emptyIsNIL {
            adddressTxt += "Zip: " + zip + "\n"
        }
        
       
        addressTxt.text = adddressTxt
//        let slotDetails = model?.pickupDetail
//        let slotTime = (slotDetails?.opshipping_time_slot_from ?? "") + " - " + (slotDetails?.opshipping_time_slot_to ?? "")
//        pickupSlotTimeLbl.text = slotTime
//        pickupSlotDate.text = slotDetails?.opshipping_date
        
        
    }
    
}
