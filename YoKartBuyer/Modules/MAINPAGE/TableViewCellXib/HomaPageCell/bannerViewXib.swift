//
//  bannerViewXib.swift
//  YoKartBuyer
//
//  Created by Mac on 6/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

protocol BannerViewZoomDelegate: AnyObject {
    func didZoomStart()
    func didZoomEnd()
}

class bannerViewXib: UICollectionViewCell {
    @IBOutlet weak var youTubeImage: UIImageView!
    @IBOutlet weak var bannerImg: UIImageView!
    
    //MARK: Variables
    weak var delegate: BannerViewZoomDelegate?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        setupPinchGesture()

    }
    
    private func setupPinchGesture() {
        bannerImg.isUserInteractionEnabled = true
        let pinchGesture = UIPinchGestureRecognizer(target: self, action: #selector(handlePinch(_:)))
        bannerImg.addGestureRecognizer(pinchGesture)
    }

    @objc private func handlePinch(_ gesture: UIPinchGestureRecognizer) {
        guard let imageView = gesture.view else { return }

        if gesture.state == .began || gesture.state == .changed {
            delegate?.didZoomStart()
            let pinchCenter = gesture.location(in: imageView)

            let transform = imageView.transform
                .translatedBy(x: pinchCenter.x - imageView.bounds.midX,
                              y: pinchCenter.y - imageView.bounds.midY)
                .scaledBy(x: gesture.scale, y: gesture.scale)
                .translatedBy(x: -(pinchCenter.x - imageView.bounds.midX),
                              y: -(pinchCenter.y - imageView.bounds.midY))

            imageView.transform = transform
            gesture.scale = 1
        }

        if gesture.state == .ended || gesture.state == .cancelled {
            UIView.animate(withDuration: 0.3, delay: 0, options: [.curveEaseOut], animations: {
                imageView.transform = .identity
            }, completion: nil)
            delegate?.didZoomEnd()
        }
    }
}
