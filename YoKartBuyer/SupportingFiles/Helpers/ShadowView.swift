//
//  ShadowView.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 10/02/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//
import UIKit

@IBDesignable
class ShadowView: UIView {

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupShadow()
    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupShadow()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        setupShadow()
    }

    // MARK: - Shadow Properties
    @IBInspectable var shadowColor: UIColor = UIColor.black {
        didSet { setupShadow() }
    }

    @IBInspectable var shadowOpacity: Float = 0.3 {
        didSet { setupShadow() }
    }

    @IBInspectable var shadowRadius: CGFloat = 6 {
        didSet { setupShadow() }
    }

    @IBInspectable var shadowOffsetY: CGFloat = 5 {
        didSet { setupShadow() }
    }

    // MARK: - Apply Shadow (Left, Right, Bottom)
    private func setupShadow() {
        layer.masksToBounds = false
        layer.shadowColor = shadowColor.cgColor
        layer.shadowOpacity = shadowOpacity
        layer.shadowRadius = shadowRadius
        layer.shadowOffset = CGSize(width: 0, height: shadowOffsetY) // Bottom shadow
        
        // ✅ Shadow Path to avoid top shadow
        let shadowRect = CGRect(x: -2, y: 2, width: bounds.width + 4, height: bounds.height + 4)
        layer.shadowPath = UIBezierPath(rect: shadowRect).cgPath
    }
}
