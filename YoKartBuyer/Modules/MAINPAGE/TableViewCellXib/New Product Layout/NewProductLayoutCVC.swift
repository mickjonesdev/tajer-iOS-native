//
//  NewProductLayoutCVC.swift
//  YoKartBuyer
//
//  Created by SUMIT on 07/06/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class NewProductLayoutCVC: UICollectionViewCell {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var imageBackView: UIView!
    @IBOutlet weak var productImage: UIImageView!
    @IBOutlet weak var shadowImage: UIImageView!
    @IBOutlet weak var productNameLbl: UILabel!
    @IBOutlet weak var productPriceLbl: UILabel!
    @IBOutlet weak var mainViewTop: NSLayoutConstraint!
    @IBOutlet weak var mainViewBottom: NSLayoutConstraint!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
