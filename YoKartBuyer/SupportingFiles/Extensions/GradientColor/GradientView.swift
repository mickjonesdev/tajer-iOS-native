//
//  GradientView.swift
//  YoKartBuyer
//
//  Created by SUMIT on 21/04/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

//class GradientFadeView: UIView {
//    private let fadeGradient = CAGradientLayer()
//
//    var topColor: UIColor = UIColor.clear {
//        didSet {
//            updateGradientColors()
//        }
//    }
//
//    override init(frame: CGRect) {
//        super.init(frame: frame)
//        setupGradient()
//    }
//
//    required init?(coder: NSCoder) {
//        super.init(coder: coder)
//        setupGradient()
//    }
//
//    private func setupGradient() {
//        fadeGradient.startPoint = CGPoint(x: 0.5, y: 0.0)
//        fadeGradient.endPoint = CGPoint(x: 0.5, y: 1.0)
//        layer.insertSublayer(fadeGradient, at: 0)
//        updateGradientColors()
//    }
//
//    private func updateGradientColors() {
////        fadeGradient.colors = [topColor.cgColor, topColor.withAlphaComponent(0.05).cgColor]
//        fadeGradient.colors = [topColor.withAlphaComponent(1).cgColor,topColor.withAlphaComponent(1).cgColor]
//    }
//
//    override func layoutSubviews() {
//        super.layoutSubviews()
//        fadeGradient.frame = bounds
//    }
//}



class GradientFadeView: UIView {
    private let fadeGradient = CAGradientLayer()

    var topColor: UIColor = UIColor.clear {
        didSet {
            updateGradientColors()
        }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupGradient()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupGradient()
    }

    private func setupGradient() {
        fadeGradient.startPoint = CGPoint(x: 0.5, y: 0.0)
        fadeGradient.endPoint = CGPoint(x: 0.5, y: 1.0)
        layer.insertSublayer(fadeGradient, at: 0)
        updateGradientColors()
    }

    private func updateGradientColors() {
        fadeGradient.colors = [
            topColor.withAlphaComponent(0.0).cgColor,  // Top (transparent)
            topColor.withAlphaComponent(0.4).cgColor,  // Mid top
            topColor.withAlphaComponent(0.6).cgColor,  // Center (darkest)
            topColor.withAlphaComponent(0.8).cgColor,  // Mid bottom
            topColor.withAlphaComponent(1.0).cgColor   // Bottom (transparent)
        ]
        fadeGradient.locations = [0.0, 0.7, 0.8, 0.9, 1.0] as [NSNumber]
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        fadeGradient.frame = bounds
    }
}
