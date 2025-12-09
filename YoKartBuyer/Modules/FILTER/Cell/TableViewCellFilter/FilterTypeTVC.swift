//
//  FilterTypeTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 16/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class FilterTypeTVC: UITableViewCell {

    @IBOutlet weak var vwSelectedFtType: UIView!
    @IBOutlet weak var lblFilterTypeaTitle: UILabel!
    
    
    var filterModel: FilterMapVM? {
        didSet {
            guard let model = filterModel else { return }
            lblFilterTypeaTitle.attributedText = (model.title).toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 13.0)!)
            if model.isFilterApplied == true {
              //  containerView.borderWidth = 2
              //  vwSelectedFtType.back = .white
            } else {
              //  containerView.borderWidth = 1
               // containerView.borderColor = UIColor.white.withAlphaComponent(0.5)
            }
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
