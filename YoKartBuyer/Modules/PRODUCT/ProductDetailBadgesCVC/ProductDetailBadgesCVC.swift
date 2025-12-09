//
//  ProductDetailBadgesCVC.swift
//  YoKartBuyer
//
//  Created by iOS on 17/04/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class ProductDetailBadgesCVC: UICollectionViewCell {
    @IBOutlet weak var imgView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }

}
