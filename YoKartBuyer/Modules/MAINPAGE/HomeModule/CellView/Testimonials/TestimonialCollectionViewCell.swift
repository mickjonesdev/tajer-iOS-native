//
//  TestimonialCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import Cosmos

class TestimonialCollectionViewCell: UICollectionViewCell {
    
    //MARK:- IBOutlets
    
    @IBOutlet private weak var containerView: MSBView!
    @IBOutlet private weak var dummyImageView: UIImageView!
    @IBOutlet private weak var testominalLbl: UILabel!
    @IBOutlet private weak var shopOwnerImage: MSBImageView!
    @IBOutlet private weak var shopOwnerNameLbl: UILabel!
    @IBOutlet private weak var shopNameLbl: UILabel!
   // @IBOutlet private weak var lblTestimonialTitle: UILabel!

    
    override func awakeFromNib() {
        super.awakeFromNib()
        shopOwnerImage.layer.cornerRadius = shopOwnerImage.frame.width / 2
     //   lblTestimonialTitle.textColor = .gray
        contentView.backgroundColor = .appBaggroundColor
        testominalLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        shopOwnerNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        shopNameLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
  //      lblTestimonialTitle.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
    }
    
    func setupView(model: TestimonialsCellViewModel?) {
        if let url = URL(string: model?.userImage ?? "") {
            shopOwnerImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
    //    lblTestimonialTitle.text = model?.title
        testominalLbl.attributedText = model?.reviewTxt
        shopOwnerNameLbl.attributedText = model?.userName
    }
}
