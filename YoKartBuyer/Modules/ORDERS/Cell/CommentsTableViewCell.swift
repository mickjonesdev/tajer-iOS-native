//
//  CommentsTableViewCell.swift
//  YoKartBuyer
//
//  Created by iOS on 23/01/24.
//  Copyright © 2024 FatBit.com. All rights reserved.
//

import UIKit

class CommentsTableViewCell: UITableViewCell {

    @IBOutlet weak var viewInside: UIView!
    @IBOutlet weak var lblComments: UILabel!
    @IBOutlet weak var lblHeading: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        self.lblHeading.attributedText = "app_comments".localized.toAttributedString().addForgroundColor(.darkGray).setFont(font: UIFont.appFont(.NunitoSansBold, size: 14.0)!)
        viewInside.layer.cornerRadius = 10
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setupData(comment:String){
        self.lblComments.attributedText = comment.toAttributedString().addForgroundColor(.darkGray).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!)
    }
}
