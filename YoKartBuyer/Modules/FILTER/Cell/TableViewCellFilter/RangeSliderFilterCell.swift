//
//  RangeSliderFilterCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/10/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import RangeSeekSlider

class RangeSliderFilterCell: UITableViewCell {
    @IBOutlet weak var rangeSliderSeek: RangeSeekSlider!
    @IBOutlet weak var minPriceStaticLbl: UILabel!
    @IBOutlet weak var maxPriceStaticLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        rangeSliderSeek.delegate = self
        minPriceStaticLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        maxPriceStaticLabel.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

extension RangeSliderFilterCell : RangeSeekSliderDelegate {
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        if slider === rangeSliderSeek {
            print("Standard slider updated. Min Value: \(minValue) Max Value: \(maxValue)")
        }
    }
}
