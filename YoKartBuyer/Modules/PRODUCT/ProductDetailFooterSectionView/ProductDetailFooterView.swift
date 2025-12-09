//
//  ProductDetailFooterView.swift
//  YoKartBuyer
//
//  Created by iOS on 20/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class ProductDetailFooterView: UITableViewHeaderFooterView {

    @IBOutlet weak var viewFooter: UIView!
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
}
