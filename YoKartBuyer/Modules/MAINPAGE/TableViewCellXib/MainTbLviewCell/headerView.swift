//
//  headerView.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class headerView: UITableViewCell {

    @IBOutlet weak var sectiontypeLbl: UILabel!
    @IBOutlet weak var viewAllBtn: MSBButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        viewAllBtn.setTitle("app_view_all".localized, for: .normal)
        viewAllBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        viewAllBtn.backgroundColor = UIColor.appThemeNavigationColor
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
