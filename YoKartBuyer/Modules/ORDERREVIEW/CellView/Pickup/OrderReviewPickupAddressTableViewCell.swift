//
//  OrderReviewPickupAddressTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/9/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OrderReviewPickupAddressTableViewCell: UITableViewCell {
    @IBOutlet weak var locationImage: UIImageView!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var fulladdressLbl: UILabel!
    @IBOutlet weak var timeSlotLbl: UILabel!
    @IBOutlet weak var viewDivider: UIView!
    @IBOutlet weak var expandBtn: UIButton!
    
    
     var isExpandAddress : ((Int) -> ())? = nil
     
    override func awakeFromNib() {
        super.awakeFromNib()
        nameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        fulladdressLbl.font = UIFont.appFont(.NunitoSansRegular, size: 11.0)
        timeSlotLbl.font = UIFont.appFont(.NunitoSansBold, size: 12.0)
    }

    func setupView(addressVm: ShippingAddressCellViewModel?) {
        let expendedAddress = "".toAttributedString()
        let addressType = (addressVm?.addressType ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        let addressName = (addressVm?.name ?? "").toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 11.0)!).addForgroundColor(.textBlackColor)
        let nextLine = ".\n".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 5.0)!).addForgroundColor(.white)
        if addressVm?.isExandable ?? false {
            expendedAddress.append(addressType)
            expendedAddress.append(nextLine)
            expendedAddress.append(nextLine)
            expendedAddress.append(addressName)
            nameLbl.attributedText = expendedAddress
            fulladdressLbl.isHidden = false
            expandBtn.setImage(UIImage(named: "upward_icon"), for: .normal)
            fulladdressLbl.text = addressVm?.fullAddress
            viewDivider.isHidden = false
        } else {
            nameLbl.attributedText = addressType
             expandBtn.setImage(UIImage(named: "downward_icon"), for: .normal)
           fulladdressLbl.isHidden = true
            viewDivider.isHidden = true
           
        }
        
        var slotTxt = "".toAttributedString()
        
        if let slotDate = addressVm?.seletdDate {
            //slotTxt += slotDate + ", ".
            let date = slotDate.toDate(withFormat: "yyyy-MM-dd").toString(dateFormat: DateFormatterType.dayNameWithMonthYear.rawValue).toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
            slotTxt.append(date)
            
        }
        if let time = addressVm?.timeSlot {
            let splitDate = time.components(separatedBy: " - ")
            if splitDate.count>1{
                let startTimeSlot = self.convertTime(time: "\(splitDate[0])")
                let endTimeSlot = self.convertTime(time: "\(splitDate[1])")
                let combineTimeslot = "\n\(startTimeSlot) - \(endTimeSlot)".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 11.0)!)
                slotTxt.append(combineTimeslot)
            }
            
        }
        
        timeSlotLbl.attributedText = slotTxt
    }
    func convertTime(time:String)->String{
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm:ss"
        if let date = dateFormatter.date(from: time){
            dateFormatter.dateFormat = "HH:mm"
            let DateStr = dateFormatter.string(from: date)
            return DateStr
        }
        return ""
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func expandBtnPress(_ sender: UIButton) {
        isExpandAddress?(sender.tag)
    }
}
