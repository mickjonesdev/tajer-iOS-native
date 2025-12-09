//
//  VideoCell.swift
//  YoKartBuyer
//
//  Created by SUMIT on 30/08/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit
import AVFoundation

class VideoCell: UICollectionViewCell {
    @IBOutlet weak var videoView: UIView!
    @IBOutlet weak var gradientView: UIView!
    @IBOutlet weak var productNameLbl: UILabel!
    
    var playerLayer: AVPlayerLayer?

    func configure(with player: AVPlayer) {
        playerLayer?.removeFromSuperlayer()
        
        let pl = AVPlayerLayer(player: player)
        pl.frame = CGRect(origin: .zero, size: CGSize(width: 120, height: 200))
        pl.videoGravity = .resizeAspectFill
        videoView.layer.addSublayer(pl)
        self.playerLayer = pl
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = gradientView.bounds
        gradientLayer.colors = [
            UIColor.black.cgColor,   // bottom solid black
            UIColor.clear.cgColor    // top transparent
        ]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 1.0)  // top center
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 0.0)    // bottom center

        gradientView.layer.addSublayer(gradientLayer)
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        playerLayer?.removeFromSuperlayer()
        playerLayer = nil
        gradientView.layer.sublayers?.removeAll()
    }
}
