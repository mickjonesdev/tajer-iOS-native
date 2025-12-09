//
//  BlogDetailsCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class BlogDetailsCollectionViewCell: UICollectionViewCell {
    
    //MARK:- IBOulets
    @IBOutlet private weak var containerView: MSBView!
    @IBOutlet private weak var blogImage: UIImageView!
    @IBOutlet private weak var headerLbl: UILabel!
    @IBOutlet private weak var derscriptionLbl: UILabel!
    @IBOutlet private weak var exploreBtn: UIButton!
    @IBOutlet private weak var lblUsername: UILabel!
    @IBOutlet private weak var lblDate: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }
    
    func setupUI() {
        contentView.layer.cornerRadius = 16
        contentView.layer.masksToBounds = true
        blogImage.layer.cornerRadius = 16
        blogImage.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.blogImage.roundCorners(corners: [.topLeft,.topRight], radius: 16)
            self.containerView.roundCorners(corners: [.bottomLeft, .bottomRight], radius: 16)
        }
    }
    
    func setupUIData(model: HomeBlogCellViewModel?) {
        if let url = URL(string: model?.blogImage ?? "") {
            blogImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        headerLbl.attributedText = model?.blogTitle
        derscriptionLbl.attributedText = model?.blogShortDesc?.setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!)
        exploreBtn.titleLabel?.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 12.0)
        exploreBtn.setAttributedTitle("app_explore".localized.toAttributedString().addUnderline(), for: .normal)
        exploreBtn.setTitleColor(.greemTranstationColor, for: .normal)
        self.lblUsername.attributedText = model?.blogUserName
        self.lblDate.attributedText = model?.updatedDate
    }
}
