//
//  HomeMediaCollectionTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class HomeMediaCollectionTableViewCell: UITableViewCell {
    
    @IBOutlet private weak var bannerImageView: UIImageView!
    @IBOutlet private weak var collectionBottomView: UIView!
    @IBOutlet private weak var collectionNameLbl: UILabel!
     
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }
    
    func setupUI() {
        bannerImageView.backgroundColor = .white
        contentView.backgroundColor = .appBaggroundColor
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.bannerImageView.roundCorners(corners: [.topLeft,.topRight,.bottomLeft, .bottomRight], radius: 16)
            self.collectionBottomView.roundCorners(corners: [.bottomLeft, .bottomRight], radius: 16)
        }
    }
    
    func setupView(model: CollectionsCellViewModel) {
        if let url = URL(string: model.collectionImage ?? "") {
            bannerImageView.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        collectionNameLbl.attributedText = model.collectionName?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 16.0)!)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
