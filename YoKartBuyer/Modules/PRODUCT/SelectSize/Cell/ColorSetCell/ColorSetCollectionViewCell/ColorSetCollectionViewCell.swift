//
//  ColorSetCollectionViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 3/20/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class ColorSetCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var btnColor: UIButton!
    @IBOutlet weak var backView: UIView!
    
    var btnSelectColorComplitionHandler:((_ optionUrlValue:String?)->Void)?
    var values:Values?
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
    
    func setColorVarent(value:Values?){
        self.layoutSubviews()
        self.layoutIfNeeded()
        DispatchQueue.main.async {
            self.btnColor.layer.cornerRadius = self.btnColor.frame.height/2
            self.backView.layer.cornerRadius = self.backView.frame.height/2
            self.btnColor.backgroundColor = hexStringToUIColor(hex: (value?.optionvalue_color_code ?? ""))
            self.backView.isHidden = true
            self.btnColor.view3dEffect()
            self.backView.view3dEffect()
            if value?.isSelected == "1"{
                self.backView.isHidden = false
                self.backView.layer.borderWidth = 1
                self.backView.layer.borderColor = UIColor.optonsColorSelected.cgColor//hexStringToUIColor(hex: (value?.optionvalue_color_code ?? "")).cgColor
            }
            self.values = value
        }
    }
    @IBAction func actionSelectColor(_ sender: Any) {
        self.btnSelectColorComplitionHandler?(self.values?.optionUrlValue)
    }
}
