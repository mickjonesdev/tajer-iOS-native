//
//  CouponListTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/11/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class CouponListTableViewCell: UITableViewCell {
    @IBOutlet weak var dottedView: UIView!
    @IBOutlet weak var dottedImg: UIImageView!
    @IBOutlet weak var checkBoxBtn: UIButton!
    @IBOutlet weak var couponsCode: UILabel!
    @IBOutlet weak var couponsDescLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .lightGrayColor
        dottedView.addDashedBorder()
        couponsCode.font = UIFont.appFont(.NunitoSansBold, size: 10.0)
        couponsDescLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupView(cellVm: CouponsCellViewModel?) {
        let image = cellVm?.isCouponsSeletd ?? false ? UIImage(named: "radio_click") : UIImage(named: "radio_unclick")
        
        if cellVm?.isCouponsSeletd ?? false {
            dottedImg.tintColor = .greemTranstationColor
            couponsCode.textColor = .greemTranstationColor
            checkBoxBtn.tintColor = .radioSelect
        } else {
            dottedImg.tintColor = .gray
            couponsCode.textColor = .gray
            checkBoxBtn.tintColor = .radioUnSelect
        }
        checkBoxBtn.setImage(image, for: .normal)
        couponsCode.text = cellVm?.couponCode
        couponsDescLbl.text = cellVm?.descriptionTxt
    }
    
    
}
