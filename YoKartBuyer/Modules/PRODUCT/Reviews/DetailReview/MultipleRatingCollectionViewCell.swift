//
//  MultipleRatingCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by iOS on 10/04/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class MultipleRatingCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var imgRating: UIImageView!
    
    var ratingAspects:RatingAspects?
    override func awakeFromNib() {
        super.awakeFromNib()
        imgRating.image = UIImage(named: "Star_blue")?.withRenderingMode(.alwaysTemplate)
        imgRating.tintColor = .orangeRatingColor
        // Initialization code
    }
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    func didSetRatingAspect(ratingAspects:RatingAspects?){
        self.ratingAspects = ratingAspects
        self.lblName.attributedText = (ratingAspects?.ratingtype_name ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.textBlackColor)
        self.lblRating.attributedText = "\(ratingAspects?.sprating_rating ?? "0.0")/5".toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.textBlackColor)
    }

}
