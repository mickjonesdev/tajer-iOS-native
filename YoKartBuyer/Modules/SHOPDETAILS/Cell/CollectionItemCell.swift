//
//  CollectionItemCell.swift
//  YoKartBuyer
//
//  Created by Mac on 12/9/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class CollectionItemCell: UITableViewCell {
    
    @IBOutlet weak var bannerImage: UIImageView!
    @IBOutlet weak var label: UILabel!
    @IBOutlet weak var bottomView: MSBView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
//        bottomView.backgroundColor = .appThemeNavigationColor
        bottomView.backgroundColor = .white
         label.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.bannerImage.roundCorners(corners: [.topLeft,.topRight], radius: 8)
            self.bottomView.roundCorners(corners: [.bottomLeft,.bottomRight], radius: 8)
        }
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
