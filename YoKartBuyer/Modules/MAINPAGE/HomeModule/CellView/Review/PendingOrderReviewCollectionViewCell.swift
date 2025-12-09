//
//  PendingOrderReviewCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import Cosmos

class PendingOrderReviewCollectionViewCell: UICollectionViewCell {
    @IBOutlet private weak var prouductImageView: MSBImageView!
    @IBOutlet private weak var productNameLbl: UILabel!
    @IBOutlet private weak var optionslbl: UILabel!
    @IBOutlet private weak var costomsView: CosmosView!
    @IBOutlet private weak var containerView: MSBView!
    @IBOutlet weak var sellproductPrice: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        productNameLbl.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 15.0)
        optionslbl.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)
        sellproductPrice.font = UIFont.appFont(DefaultFont.NunitoSansBold, size: 17.0)
    }
    
    func setupView(reviewModel: PendingReviewCellViewModel?) {
        if let url = URL(string: reviewModel?.productImage ?? "") {
            prouductImageView.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        productNameLbl.text = reviewModel?.sellproductTitle
        optionslbl.text = reviewModel?.options
        sellproductPrice.text = "\(reviewModel?.currency ?? "")\(reviewModel?.sellingPrice ?? "")"
             
    }
    

}
