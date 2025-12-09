//
//  ShippingGuidLineTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 23/01/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit
protocol ShippingViewCellDelegate: AnyObject {
    func checkMarkToggled(_ cell: ShippingGuidLineTVC, isChecked: Bool)
}

class ShippingGuidLineTVC: UITableViewCell {
    @IBOutlet weak var  checkMarkBtn: UIButton!
    @IBOutlet weak var shippingDecriptionView: UIView!
    @IBOutlet weak var shippingDecriptionLbl: UILabel!
    @IBOutlet weak var shippingGuideLineTitleLbl: UILabel!
    @IBOutlet weak var headerLbl: UILabel!
    @IBOutlet weak var shippingView: UIView!
    @IBOutlet weak var iAgreeLbl: UILabel!
    @IBOutlet weak var leading: NSLayoutConstraint!
    @IBOutlet weak var trailing: NSLayoutConstraint!
    @IBOutlet weak var headerLeading: NSLayoutConstraint!
    @IBOutlet weak var headerTrailing: NSLayoutConstraint!
    
     var isChecked: Bool = false
    weak var delegate: ShippingViewCellDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        updateCheckMarkButton()
        
        // UI setup
        iAgreeLbl.attributedText = "app_i_agree".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 13)!)
        shippingDecriptionView.layer.cornerRadius = 25
        shippingDecriptionView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        shippingDecriptionView.layer.masksToBounds = true
//        headerLbl.text = "Shipping Guidelines"
//        let titleFont = UIFont(name: "Montserrat-Bold", size: 16.0) ?? UIFont.boldSystemFont(ofSize: 17.0)
//            let titleAttributes: [NSAttributedString.Key: Any] = [
//                .font: titleFont,
//                .foregroundColor: UIColor.white // Replace with your desired text color
//            ]
//            let titleText = "Shipping Guidelines"
//        headerLbl.attributedText = NSAttributedString(string: titleText, attributes: titleAttributes)
        shippingView.layer.cornerRadius = 13
        shippingView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        shippingView.layer.masksToBounds = true
        
        // Ensure button is interactive
        checkMarkBtn.isUserInteractionEnabled = true
        checkMarkBtn.isExclusiveTouch = true
        checkMarkBtn.tintColor = UIColor.black
        
    }
    
    @IBAction func didPressCheckMarkBtnAct(_ sender: Any) {
        isChecked.toggle()
        updateCheckMarkButton()
        
        // Notify delegate with the updated state
        delegate?.checkMarkToggled(self, isChecked: isChecked)
    }
    
    private func updateCheckMarkButton() {
        let imageName = isChecked ? "checkbox" : "uncheck_box"
        checkMarkBtn.setImage(UIImage(named: imageName), for: .normal)
    }
}
