//
//  TapCommingSoonView.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 16/04/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

enum selectOrderType:String {
    case CommingSoon
    case General
}
protocol TapCommingSoonViewDelegate:AnyObject {
   // func didTapOnNavigation(orderType:SelectOptionsType?)
    func didTapOnPreOrder(orderType:SelectOptionsType?)
    
   // func didTapOnNavigation(orderType:NotificationOptionsType?)
}

class TapCommingSoonView: UIView {
    @IBOutlet weak var lblSecondTab: UILabel!
    @IBOutlet weak var lblFirstTab: UILabel!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var viewFirstTab: UIView!
    @IBOutlet weak var viewSecondTab: UIView!
    
    
    
    var customColor:UIColor!
    var tapType: String?
    var orderType:selectOrderType?
    var delegate:TapCommingSoonViewDelegate?

    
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
//        Bundle.main.loadNibNamed(TapCommingSoonView.identifier, owner: self, options: nil)
//        self.addSubview(containerView)
//        self.containerView.frame = self.bounds
//        self.containerView.autoresizingMask = [.flexibleHeight,.flexibleWidth]
//        self.commonViewSetup()
//        self.addTapgesture()
        Bundle.main.loadNibNamed(TapCommingSoonView.identifier, owner: self, options: nil)
           self.containerView.translatesAutoresizingMaskIntoConstraints = false
           self.addSubview(containerView)

           // Add constraints to center and stretch the containerView
           NSLayoutConstraint.activate([
               containerView.topAnchor.constraint(equalTo: self.topAnchor),
               containerView.bottomAnchor.constraint(equalTo: self.bottomAnchor),
               containerView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
               containerView.trailingAnchor.constraint(equalTo: self.trailingAnchor)
           ])
           
           self.commonViewSetup()
           self.addTapgesture()
       
    }
    func commonViewSetup(){
        self.customColor = hexStringToUIColor(hex: "#707070")
        DispatchQueue.main.async { [self] in
            viewFirstTab.setHalfCorner()
            viewSecondTab.setHalfCorner()
            containerView.setHalfCorner()
            self.layoutIfNeeded()
            self.layoutSubviews()
        }
        containerView.backgroundColor = .white
    }
    func addTapgesture(){
        let tapGestureFirstIndex = UITapGestureRecognizer(target: self, action: #selector(self.didTapOnFirstIndex(_:)))
        self.viewFirstTab.addGestureRecognizer(tapGestureFirstIndex)
        self.viewFirstTab.isUserInteractionEnabled = true
        
        let tapGestureSecondIndex = UITapGestureRecognizer(target: self, action: #selector(self.didTapOnSecondIndex(_:)))
        self.viewSecondTab.addGestureRecognizer(tapGestureSecondIndex)
        self.viewSecondTab.isUserInteractionEnabled = true
        self.setupViewForEnableFirstindex()
    }
    func setupViewForEnableFirstindex(){
        if tapType == "Notification" {
            self.lblFirstTab.attributedText = "app_alerts".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.textBlackColor)
      
            self.lblSecondTab.attributedText = "app_offers".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(self.customColor).setAlign(align: .left)
        } else {
            self.lblFirstTab.attributedText = "app_preorder_products".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.white)
            self.viewFirstTab.backgroundColor = .black
            
            self.lblSecondTab.attributedText = "app_regular_products".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(self.customColor).setAlign(align: .left)
            self.viewSecondTab.backgroundColor = .clear
        }
       
    }
    func setupViewForEnableSecondindex(){
        if tapType == "Notification" {
            self.lblFirstTab.attributedText = "app_alerts".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(self.customColor).setAlign(align: .right)
            
            self.lblSecondTab.attributedText = "app_offers".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.textBlackColor).setAlign(align: .left).addUnderline()
        } else {
            self.lblFirstTab.attributedText = "app_preorder_products".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(self.customColor).setAlign(align: .right)
            self.viewFirstTab.backgroundColor = .clear
            self.lblSecondTab.attributedText = "app_regular_products".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addForgroundColor(.white)
            self.viewSecondTab.backgroundColor = .black
        }
      
    }
    @objc func didTapOnFirstIndex(_ sender:UITapGestureRecognizer){
        self.setupViewForEnableFirstindex()
        
        self.orderType = .CommingSoon
        self.delegate?.didTapOnPreOrder(orderType: .CommingSoonProduct)
    }
    @objc func didTapOnSecondIndex(_ sender:UITapGestureRecognizer){
        self.setupViewForEnableSecondindex()
        self.orderType = .General
        self.delegate?.didTapOnPreOrder(orderType: .GeneralProduct)
    }
   

}
//func setupViewForEnableFirstindex(){
//    if tapType == "Notification" {
//        self.lblFirstTab.attributedText = "app_alerts".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor).setAlign(align: .right).addUnderline()
//        self.lblSecondTab.attributedText = "app_offers".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(self.customColor).setAlign(align: .left)
//    } else {
//        self.lblFirstTab.attributedText = "app_ship_my_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor).setAlign(align: .right).addUnderline()
//        self.lblSecondTab.attributedText = "app_pickup_my_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(self.customColor).setAlign(align: .left)
//    }
//   
//}
//
//func setupViewForEnableSecondindex(){
//    if tapType == "Notification" {
//        self.lblFirstTab.attributedText = "app_alerts".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(self.customColor).setAlign(align: .right)
//        
//        self.lblSecondTab.attributedText = "app_offers".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor).setAlign(align: .left).addUnderline()
//    } else {
//        self.lblFirstTab.attributedText = "app_ship_my_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(self.customColor).setAlign(align: .right)
//        
//        self.lblSecondTab.attributedText = "app_pickup_my_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor).setAlign(align: .left).addUnderline()
//    }
//  
//}
