//
//  ProductDescriptonCell.swift
//  YoKartBuyer
//
//  Created by Mac mini on 21/01/22.
//  Copyright © 2022 FatBit.com. All rights reserved.
//

import UIKit

class ProductDescriptonCell: UITableViewCell {
    
    //MARK:- IBOulets
    @IBOutlet weak var productDesLbl: UILabel!
    @IBOutlet weak var viewMoreInfoBtn: UIButton!
    
    @IBOutlet weak var vwGridLayer: UIView!
    var callBackReadMore : ((Bool)->())?
    var isExpendLbl:Bool = false
    
    //MARK:- Variables
    var productDetailsInfo: SingleProductModel?
    
    var color =  Colors()
        
    override func awakeFromNib() {
        super.awakeFromNib()
        self.contentView.backgroundColor = .white
        
        
        viewMoreInfoBtn.setAttributedTitle("app_read_more".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 15.0)!).addForgroundColor(.userAunteticationPageColor).addUnderline(), for: .normal)
        //viewMoreInfoBtn.underline()
        viewMoreInfoBtn.tintColor = .userAunteticationPageColor
        
        
        DispatchQueue.main.async{
            self.setGradientBackground()
        }
    }
    
    @IBAction func viewMoreInfoBtnPress(_ sender: Any) {
        
//        if productDesLbl.numberOfLines == 3 {
//            viewMoreInfoBtn.setAttributedTitle("app_read_less".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 15.0)!).addForgroundColor(.userAunteticationPageColor).addUnderline(), for: .normal)
//            //viewMoreInfoBtn.underline()
//            viewMoreInfoBtn.tintColor = .userAunteticationPageColor
//        } else {
//
//            viewMoreInfoBtn.setAttributedTitle("app_read_more".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 15.0)!).addForgroundColor(.userAunteticationPageColor).addUnderline(), for: .normal)
//            //viewMoreInfoBtn.underline()
//            viewMoreInfoBtn.tintColor = .userAunteticationPageColor
//        }
        
        
        callBackReadMore?(isExpendLbl)
       // Utils.topViewController()?.openProductOtherInfoPage(productInfo: productDetailsInfo)
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
    
    func setGradientBackground() {
        let colorTop =  UIColor(red: 255.0/255.0, green: 255.0/255.0, blue: 255.0/255.0, alpha: 0.0).cgColor
        let colorBottom = UIColor(red: 255.0/255.0, green: 255.0/255.0, blue: 255.0/255.0, alpha: 1.0).cgColor
                    
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [colorTop, colorBottom]
        gradientLayer.locations = [0.0, 1.0]
        gradientLayer.frame = self.vwGridLayer.bounds
        self.vwGridLayer.layer.insertSublayer(gradientLayer, at:0)
    }
}
