//
//  ProductDetailHeaderView.swift
//  YoKartBuyer
//
//  Created by Mac on 3/16/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class ProductDetailHeaderView: UITableViewHeaderFooterView {
    @IBOutlet weak var hederLabel: UILabel!
    @IBOutlet weak var viewImage: UIView!
    @IBOutlet weak var btnShowLessMore: UIButton!
    @IBOutlet weak var imgShowLessMore: UIImageView!
    @IBOutlet weak var lblShowLessMore: UILabel!
    @IBOutlet weak var viewShowLessMore: UIView!
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    /*
    // Only override draw() if you perform custom drawing.
    // An empty implementation adversely affects performance during animation.
    override func draw(_ rect: CGRect) {
        // Drawing code
    }
    */

}
