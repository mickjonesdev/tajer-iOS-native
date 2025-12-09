//
//  UIScrollView+Extension.swift
//  YoKartBuyer
//
//  Created by Mac on 8/21/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

extension UIScrollView {
    
    var isOnTop: Bool {
        return self.contentOffset.y <= 0
    }
    
    var isOnBottom: Bool {
        return self.contentOffset.y >= (self.contentSize.height - self.frame.size.height)
    }
    
}

