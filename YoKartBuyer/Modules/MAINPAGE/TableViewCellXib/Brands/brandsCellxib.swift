//
//  brandsCellxib.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class brandsCellxib: UICollectionViewCell {
    @IBOutlet weak var brandogoImg: UIImageView!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    
    
    override func awakeFromNib() {

        super.awakeFromNib()
        // Initialization code
        lblTitle.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 14.0)
         lblTitle.textColor = .gray
    }
}
