//
//  TapNavigationView.swift
//  YoKartBuyer
//
//  Created by iOS on 23/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit
enum OrderType:String {
    case ship
    case pickUp
}
protocol TapNavigationViewDelegate:AnyObject {
    func didTapOnNavigation(orderType:DeliveryOptionsType?,isloading:Bool)
   // func didTapOnNavigation(orderType:NotificationOptionsType?)
}
class TapNavigationView: UIView {
    @IBOutlet var containerView: UIView!
    @IBOutlet weak var viewDivider: UIView!
    @IBOutlet weak var lblSecondTab: UILabel!
    @IBOutlet weak var lblFirstTab: UILabel!
    @IBOutlet weak var firstTabView: UIView!
    @IBOutlet weak var secondTabView: UIView!
    
    
    var tapType: String?
    var orderType:OrderType?
    var delegate:TapNavigationViewDelegate?
    var customColor:UIColor!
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
        Bundle.main.loadNibNamed(TapNavigationView.identifier, owner: self, options: nil)
        self.addSubview(containerView)
        self.containerView.frame = self.bounds
        self.containerView.autoresizingMask = [.flexibleHeight,.flexibleWidth]
        self.commonViewSetup()
        self.addTapgesture()
        DispatchQueue.main.async { [self] in
//            firstTabView.setHalfCorner()
//            secondTabView.setHalfCorner()
            firstTabView.layer.shadowOpacity = 0
            secondTabView.layer.shadowOpacity = 0
        }
    }
    func commonViewSetup(){
        self.customColor = hexStringToUIColor(hex: "#707070")
//        self.viewDivider.backgroundColor = hexStringToUIColor(hex: "#707070")
    }
    func addTapgesture(){
        let tapGestureFirstIndex = UITapGestureRecognizer(target: self, action: #selector(self.didTapOnFirstIndex(_:)))
        self.lblFirstTab.addGestureRecognizer(tapGestureFirstIndex)
        self.lblFirstTab.isUserInteractionEnabled = true
        
        let tapGestureSecondIndex = UITapGestureRecognizer(target: self, action: #selector(self.didTapOnSecondIndex(_:)))
        self.lblSecondTab.addGestureRecognizer(tapGestureSecondIndex)
        self.lblSecondTab.isUserInteractionEnabled = true
        self.setupViewForEnableFirstindex()
    }
   
    func setupViewForEnableFirstindex(){
        if tapType == "Notification" {
            self.lblFirstTab.attributedText = "app_alerts".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.gray)
            self.firstTabView.backgroundColor = .white
            self.secondTabView.backgroundColor = .white
            firstTabView.layer.shadowOpacity = 0
            secondTabView.layer.shadowOpacity = 0
            self.lblSecondTab.attributedText = "app_offers".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.black)
        } else {
            self.lblFirstTab.attributedText = "app_ship_my_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black)
            self.firstTabView.backgroundColor = .white
            self.secondTabView.backgroundColor = .white
            firstTabView.layer.shadowOpacity = 0
            secondTabView.layer.shadowOpacity = 0
            self.lblSecondTab.attributedText = "app_pickup_my_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.gray)
        }
       
    }

    func setupViewForEnableSecondindex(){
        if tapType == "Notification" {
            self.lblFirstTab.attributedText = "app_alerts".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.black)
            self.firstTabView.backgroundColor = .white
            self.secondTabView.backgroundColor = .white
            firstTabView.layer.shadowOpacity = 0
            secondTabView.layer.shadowOpacity = 0
            self.lblSecondTab.attributedText = "app_offers".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.gray)
        } else {
            self.lblFirstTab.attributedText = "app_ship_my_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.gray)
            self.firstTabView.backgroundColor = .white
            self.secondTabView.backgroundColor = .white
            firstTabView.layer.shadowOpacity = 0
            secondTabView.layer.shadowOpacity = 0
            self.lblSecondTab.attributedText = "app_pickup_my_order".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black)
        }
    }
    
    @objc func didTapOnFirstIndex(_ sender:UITapGestureRecognizer){
        self.setupViewForEnableFirstindex()
        self.orderType = .ship
        self.delegate?.didTapOnNavigation(orderType: .shipping, isloading: true)
    }
    @objc func didTapOnSecondIndex(_ sender:UITapGestureRecognizer){
        self.setupViewForEnableSecondindex()
        self.orderType = .pickUp
        self.delegate?.didTapOnNavigation(orderType: .pickup, isloading: true)
    }
}

