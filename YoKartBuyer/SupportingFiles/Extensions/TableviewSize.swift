//
//  TableviewSize.swift
//  YoKartBuyer
//
//  Created by Mac on 10/21/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

class MyOwnTableView: UITableView {
    override var intrinsicContentSize: CGSize {
        self.layoutIfNeeded()
        return self.contentSize
    }
    
    override var contentSize: CGSize {
        didSet{
            self.invalidateIntrinsicContentSize()
        }
    }
    
    override func reloadData() {
        super.reloadData()
        self.invalidateIntrinsicContentSize()
    }
}
