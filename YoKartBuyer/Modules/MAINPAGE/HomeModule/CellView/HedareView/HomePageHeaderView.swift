//
//  HomePageHeaderView.swift
//  YoKartBuyer
//
//  Created by Mac on 11/18/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class HomePageHeaderView: UITableViewCell {
    
    @IBOutlet weak var topWhiteView: UIView!
    @IBOutlet weak var vwContainer: UIView!
    @IBOutlet weak var headerLbl: UILabel!
    @IBOutlet weak var viewAllBtn: UIButton!
    @IBOutlet weak var separatorView: UILabel!
    @IBOutlet weak var viewBackground: UIView!
    @IBOutlet weak var featuredBG: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appBaggroundColor
        viewAllBtn.setAttributedTitle("app_see_all".localized.toAttributedString().addForgroundColor(.appThemeNavigationColor), for: .normal)
        headerLbl.textColor = .textBlackColor
        headerLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        viewAllBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        viewAllBtn.tintColor = .black
        viewAllBtn.layer.cornerRadius = viewAllBtn.frame.height/2
        viewAllBtn.backgroundColor = UIColor.systemGray6
       // viewAllBtn.setTitleColor(.redColor, for: .normal)
        viewAllBtn.setTitleColor(.black, for: .normal)
//        viewAllBtn.underline()
//        if let arrowIcon = UIImage.init(named: "forward") {
//            viewAllBtn.addRightIcon(image: arrowIcon.setColor(with: .appThemeNavigationColor))
//        }
        // Initialization code
    }
    
    func setupView(isCollectionMediaType: String) {
        if isCollectionMediaType == "1" {
            viewAllBtn.isHidden = true
        } else {
            viewAllBtn.isHidden = false
        }
    }
    
    @IBAction func viewAllBtnPress(_ sender: UIButton) {
        print(sender.tag)
    }
}
