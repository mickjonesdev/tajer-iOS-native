//
//  FilterContentTableViewCell.swift
//  YoKartBuyer
//
//  Created by iOS on 26/08/24.
//  Copyright © 2024 FatBit.com. All rights reserved.
//

import UIKit

class FilterContentTableViewCell: UITableViewCell {

    @IBOutlet weak var lblContent: UILabel!
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setupData(content:String){
        self.lblContent.attributedText = content.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.textBlackColor)
    }
    
}
