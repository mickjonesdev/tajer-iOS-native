//
//  PreviewLinksAndAttachmentHV.swift
//  YoKartBuyer
//
//  Created by iOS on 25/04/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PreviewLinksAndAttachmentHV: UITableViewHeaderFooterView {

    @IBOutlet weak var lblHeader: UILabel!
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
}
