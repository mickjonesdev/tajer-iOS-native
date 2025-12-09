//
//  UICollectionView+Extension.swift
//  YoKartBuyer
//
//  Created by Anjali on 03/10/21.
//  Copyright © 2021 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

extension UICollectionView {

    func setEmptyMessage(_ message: String) {
        let messageLabel = UILabel(frame: CGRect(x: 0, y: 0, width: self.bounds.size.width, height: self.bounds.size.height))
        messageLabel.text = message
        messageLabel.textColor = .black
        messageLabel.numberOfLines = 0;
        messageLabel.textAlignment = .center;
        messageLabel.font = UIFont.appFont(.NunitoSansRegular, size: 16.0)
        messageLabel.sizeToFit()
        messageLabel.backgroundColor = .white
        messageLabel.layer.cornerRadius = 10.0
        messageLabel.clipsToBounds = true
        self.backgroundView = messageLabel;
    }

    func restore() {
        self.backgroundView = nil
    }
}
