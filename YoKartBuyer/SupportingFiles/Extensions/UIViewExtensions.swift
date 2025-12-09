//
//  UIViewExtensions.swift
//  YoKartBuyer
//
//  Created by Mac on 7/30/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

extension UIView {
    func add3dShadow(){
        self.layer.borderColor = UIColor.lightGray.cgColor
        self.layer.borderWidth = 1
        self.layer.cornerRadius = 5
        self.layer.shadowColor = UIColor.gray.cgColor
        self.layer.shadowOpacity = 0.2
        self.layer.shadowOffset = CGSize(width: 0, height: 1)
        self.layer.shadowRadius = 6
    }
    func roundCorners(corners: UIRectCorner, radius: Int = 8) {
        let maskPath1 = UIBezierPath(roundedRect: bounds,
                                     byRoundingCorners: corners,
                                     cornerRadii: CGSize(width: radius, height: radius))
        let maskLayer1 = CAShapeLayer()
        maskLayer1.frame = bounds
        maskLayer1.path = maskPath1.cgPath
        layer.mask = maskLayer1
    }
    func addDashedBorder(color: UIColor = .white) {
        //Create a CAShapeLayer
        let shapeLayer = CAShapeLayer()
        shapeLayer.strokeColor = color.cgColor
        shapeLayer.lineWidth = 1
        shapeLayer.lineDashPattern = [2,4]
        
        let path = CGMutablePath()
        path.addLines(between: [CGPoint(x: 0, y: 0),
                                CGPoint(x: self.frame.width, y: 0)])
        shapeLayer.path = path
        layer.addSublayer(shapeLayer)
    }
    
    func dropShadow(color: UIColor, opacity: Float = 0.5, offSet: CGSize, radius: CGFloat = 1, scale: Bool = true) {
        layer.masksToBounds = false
        layer.shadowColor = color.cgColor
        layer.shadowOpacity = opacity
        layer.shadowOffset = offSet
        layer.shadowRadius = radius
        layer.cornerRadius = 20.0
        layer.shadowPath = UIBezierPath(rect: self.bounds).cgPath
        layer.shouldRasterize = true
        layer.rasterizationScale = scale ? UIScreen.main.scale : 1
    }
    func view3dEffect(){
        self.layer.shadowColor = UIColor.gray.cgColor
        self.layer.shadowOpacity = 1
        self.layer.shadowOffset = CGSize(width: 2, height: 2)//CGSize.zero
        self.layer.shadowRadius = 5
    }
    
    func ticketView(){
        self.layer.shadowColor = UIColor.gray.cgColor
        self.layer.shadowOpacity = 0.5
        self.layer.shadowOffset = CGSize(width: 2, height: 2)
        self.layer.shadowRadius = 6
//        self.layer.masksToBounds = false
//        self.layer.shadowColor = UIColor.lightGray.withAlphaComponent(0.9).cgColor//withAlphaComponent(0.8)
//        self.layer.shadowOffset = .zero//CGSize(width: 2.0, height: 2.0)
//        self.layer.shadowRadius = 10.0
//        self.layer.shadowOpacity = 0.3
    }
    func ticketViewWithMaskTopCoeners(){
        self.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        self.layer.shadowColor = UIColor.gray.cgColor
        self.layer.shadowOpacity = 0.5
        self.layer.shadowOffset = CGSize(width: 2, height: 2)
        self.layer.shadowRadius = 6
//        self.layer.masksToBounds = false
//        self.layer.shadowColor = UIColor.lightGray.withAlphaComponent(0.9).cgColor//withAlphaComponent(0.8)
//        self.layer.shadowOffset = .zero//CGSize(width: 2.0, height: 2.0)
//        self.layer.shadowRadius = 10.0
//        self.layer.shadowOpacity = 0.3
    }
    func ticketViewWithShadow(){
        self.layer.masksToBounds = false
        self.layer.shadowColor = UIColor.black.withAlphaComponent(0.6).cgColor
        self.layer.shadowOffset = CGSize(width: 10.0, height: 10.0)
        self.layer.shadowRadius = 10.0
        self.layer.shadowOpacity = 10
    }
    func ticketViewWithShadowRight(){
        self.layer.masksToBounds = false
        self.layer.shadowColor = UIColor.black.withAlphaComponent(0.6).cgColor
        self.layer.shadowOffset = CGSize(width: -10.0, height: 10.0)
        self.layer.shadowRadius = 10.0
        self.layer.shadowOpacity = 10
    }
    func rotate() {
        let rotation : CABasicAnimation = CABasicAnimation(keyPath: "transform.rotation.z")
        rotation.toValue = NSNumber(value: Double.pi * 2)
        rotation.duration = 1
        rotation.isCumulative = true
        rotation.repeatCount = Float.greatestFiniteMagnitude
        self.layer.add(rotation, forKey: "rotationAnimation")
    }
    func removeRotation() {
        self.layer.removeAnimation(forKey: "rotationAnimation")
    }
    func dropShadow() {
        self.layer.masksToBounds = false
        self.layer.shadowColor = UIColor.black.withAlphaComponent(0.8).cgColor
        self.layer.shadowOffset = CGSize(width: -2.0, height: 2.0)
        self.layer.shadowRadius = 1.0
        self.layer.shadowOpacity = 0.5
    }
    func scrollEffectView(){
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOpacity = 0.1
        self.layer.shadowOffset = CGSize(width: 0.0, height: 0.0)
        self.layer.shadowRadius = 1
//        self.layer.masksToBounds = false
//        self.layer.shadowColor = UIColor.lightGray.withAlphaComponent(0.9).cgColor//withAlphaComponent(0.8)
//        self.layer.shadowOffset = .zero//CGSize(width: 2.0, height: 2.0)
//        self.layer.shadowRadius = 10.0
//        self.layer.shadowOpacity = 0.3
    }
}
