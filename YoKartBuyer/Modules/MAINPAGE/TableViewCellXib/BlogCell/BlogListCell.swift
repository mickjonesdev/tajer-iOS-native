//
//  BlogListCell.swift
//  YoKartBuyer
//
//  Created by Mac on 1/28/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class BlogListCell: UITableViewCell {
    @IBOutlet weak var blogImage: UIImageView!
    @IBOutlet weak var blogtitle: UILabel!
    @IBOutlet weak var blogDescrption: UILabel!
    @IBOutlet weak var exploreBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        blogtitle.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        blogDescrption.font = UIFont.appFont(.NunitoSansRegular, size: 12.0)
        exploreBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 12.0)
        exploreBtn.setTitle("+\("app_explore".localized)", for: .normal)
         exploreBtn.setTitleColor(.greemTranstationColor, for: .normal)
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
