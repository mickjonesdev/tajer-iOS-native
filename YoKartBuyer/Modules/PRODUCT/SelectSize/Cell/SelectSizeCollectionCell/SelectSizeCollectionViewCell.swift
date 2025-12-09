//
//  SelectSizeCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 3/20/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class SelectSizeCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var btnSize: UIButton!
    @IBOutlet weak var viewback: UIView!
    @IBOutlet weak var lblSize: UILabel!
    
    var btnSelectSizeComplitionHandler:((_ optionUrlValue:String?)->Void)?
    var values:Values?
    lazy var tapGesture = UITapGestureRecognizer()
    override func awakeFromNib() {
        super.awakeFromNib()
        self.lblSize.isUserInteractionEnabled = true
        self.lblSize.addGestureRecognizer(tapGesture)
        self.tapGesture.addTarget(self, action: #selector(self.actionSelectSizeNew(_:)))
        // Initialization code
    }
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    func setupcell(value:Values?){
        self.values = value
        self.btnSize.setAttributedTitle(nil, for: .normal)
        self.viewback.layer.cornerRadius = 10
        self.viewback.layer.borderWidth = 1
        self.viewback.layer.borderColor = UIColor.textBlackColor.cgColor
        if value?.isSelected == "1"{
            self.viewback.backgroundColor = .optonsColorSelected
            self.lblSize.attributedText = ("\(value?.optionvalue_name ?? "")").localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.optonsSizeUnSelected)
        }else{
            self.viewback.backgroundColor = .optonsSizeUnSelected
            self.lblSize.attributedText = ("\(value?.optionvalue_name ?? "")").localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.optonsColorSelected)
        }
        
       
        
    }
    @objc func actionSelectSizeNew(_ sender: UITapGestureRecognizer) {
        self.btnSelectSizeComplitionHandler?(self.values?.optionUrlValue)
    }
    @IBAction func actionSelectSize(_ sender: Any) {
        self.btnSelectSizeComplitionHandler?(self.values?.optionUrlValue)
    }
}
