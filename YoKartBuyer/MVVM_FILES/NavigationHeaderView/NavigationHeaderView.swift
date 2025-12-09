//
//  NavigationHeaderView.swift
//  YoKartBuyer
//
//  Created by iOS on 27/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit
protocol NavigationHeaderViewDelegate:AnyObject {
    func didTapOnBackButton()
    func didTapOnGiftCard()
}
extension NavigationHeaderViewDelegate{
    func didTapOnGiftCard(){
        print("didTapOnGiftCard")
    }
}
class NavigationHeaderView: UIView {
    // IBOUTLET
    @IBOutlet var containerView: UIView!
    @IBOutlet weak var lblTitleHeader: UILabel!
    @IBOutlet weak var viewHeaderVC: UIView!
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var viewBackButton: UIView!
    @IBOutlet weak var viewButton: UIView!
    @IBOutlet weak var btnBackWidth: NSLayoutConstraint!
    @IBOutlet weak var btnReadAll: UIButton!
    @IBOutlet weak var btnCard: UIButton!
    weak var delegate:NavigationHeaderViewDelegate?
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        self.commonInit()
        
    }
    private func commonInit(){
        Bundle.main.loadNibNamed(NavigationHeaderView.identifier, owner: self, options: nil)
        self.addSubview(containerView)
        self.containerView.frame = self.bounds
        self.containerView.autoresizingMask = [.flexibleHeight,.flexibleWidth]
        self.setupUI()
    }
    func setGiftCardButton(){
        self.viewButton.layer.borderColor = UIColor.lightGray.cgColor
        self.viewButton.layer.borderWidth = 1
        self.viewButton.layer.cornerRadius = 5
        self.viewButton.isHidden = false
        self.btnCard.setAttributedTitle("app_add_gift_card".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor), for: .normal)
    }
    func setRedeemGiftCardButton(){
        self.viewButton.layer.borderColor = UIColor.lightGray.cgColor
        self.viewButton.layer.borderWidth = 1
        self.viewButton.layer.cornerRadius = 5
        self.viewButton.isHidden = false
        self.btnCard.setAttributedTitle("app_redeem_gift_card".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor), for: .normal)
    }
    private func setupUI(){
        btnBack.setImage(UIImage(named: "back"), for: .normal)
        self.viewButton.isHidden = true
        self.btnReadAll.setTitleColor(.appThemeNavigationColor, for: .normal)
        self.viewHeaderVC.ticketView()
    }
    func setTitleHeader(title:String){
        self.lblTitleHeader.attributedText = title.localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
    }
    func setTitleHeaderWithoutLocalization(title:String){
        self.lblTitleHeader.attributedText = title.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
    }
    @IBAction func actionBack(_ sender: Any) {
        self.delegate?.didTapOnBackButton()
    }
    @IBAction func actionReadAll(_ sender: Any) {
        self.delegate?.didTapOnBackButton()
    }
    
    @IBAction func actionGiftCard(_ sender: Any) {
        self.delegate?.didTapOnGiftCard()
    }
}
