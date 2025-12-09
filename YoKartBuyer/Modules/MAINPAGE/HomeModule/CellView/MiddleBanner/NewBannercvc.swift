//
//  NewBannercvc.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 20/01/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class NewBannercvc: UICollectionViewCell {
    
    @IBOutlet weak var labelName: UILabel!
    @IBOutlet weak var imgView: UIImageView!
    class var identifier: String {
        return String(describing: self)
    }

    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    func setupView(model: BannerCellViewModel?) {
        labelName.text = model?.bannerTitle ?? ""
        if let url = URL(string: model?.bannerImage ?? "") {
            imgView.sd_setImage(with: url, placeholderImage: UIImage(named: "imagePlaceHolder") , options: [], progress: nil, completed: nil)
           
        }
    }
}

