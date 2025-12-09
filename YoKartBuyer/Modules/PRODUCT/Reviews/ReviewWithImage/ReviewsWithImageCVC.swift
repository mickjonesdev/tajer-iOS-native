//
//  ReviewsWithImageCVC.swift
//  YoKartBuyer
//
//  Created by iOS on 21/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class ReviewsWithImageCVC: UICollectionViewCell {

    @IBOutlet weak var viewOverlay: UIView!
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
    func didSetImage(){
        
    }
}
