//
//  CategoryDetailsTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 11/4/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class CategoryDetailsTableViewCell: UITableViewCell {

    @IBOutlet private weak var headerLbl: UILabel!
    @IBOutlet private weak var descriptionLbl: UILabel!
    @IBOutlet weak var categoryDetailstackView: UIStackView!
    @IBOutlet weak var expandBtn: UIButton!
    
    //MARK:- Variable
    
    var cellVM: FaqCategoryDetailsCellViewModel?
    
    var seletedRow : ((Int) -> ())? = nil
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appBaggroundColor
        _setupFont()
    }
    
    private func _setupFont() {
        headerLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        descriptionLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        
    }
    
    func setupView(model: FaqCategoryDetailsCellViewModel?) {
        if let cellvm = model {
           cellVM = cellvm
        }
        headerLbl.attributedText = cellVM?.headerTitle
        descriptionLbl.attributedText = cellVM?.description
        
        
        if cellVM?.isExpand ?? false {
            expandBtn.setImage(UIImage(named: "upward_icon"), for: .normal) 
            descriptionLbl.isHidden = false
        } else {
            expandBtn.setImage(UIImage(named: "downward_icon"), for: .normal)
            descriptionLbl.isHidden = true //
        }
    }
    
    @IBAction func expandBtnPress(_ sender: UIButton) {
        seletedRow?(sender.tag)
    }
}
