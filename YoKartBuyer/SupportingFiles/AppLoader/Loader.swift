//
//  Loader.swift
//  DFL-UNI
//
//  Created by Mac on 4/22/19.
//  Copyright © 2019 Ably Soft Pvt. Ltd. All rights reserved.
//


import UIKit

/**
 An View for loader to show loading. Its contain UIVisualEffectView as background and UIActivityIndicatorView as loader. Can use this view as Subview for any other view where want to show loading.
 */
class Loader: UIView {
    
    // MARK: - UI Outlet propertes.
    
    @IBOutlet weak var blurView: UIVisualEffectView!
    @IBOutlet weak var loader: UIActivityIndicatorView!
    
    // MARK: - Private propertes.
    
    fileprivate var view: UIView!
    
    // MARK: - Intializers.
    
    required init(forView view: UIView) {
        super.init(frame: view.bounds)
        _setup()
        view.addSubview(self)
    }
    override init(frame: CGRect) {
        super.init(frame: frame)
        _setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        _setup()
    }
    
    // MARK: - Private methods
    
    private func _setup() {
        view = _loadViewFromNib()
        view.frame = bounds
        view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.translatesAutoresizingMaskIntoConstraints = true
        
        loader.color = UIColor.appThemeNavigationColor
        blurView.alpha = 0.0
        addSubview(view)
    }
    
    private func _loadViewFromNib() -> UIView {
        let bundle = Bundle(for: type(of: self))
        let nib = UINib(nibName: String(describing: type(of: self)), bundle: bundle)
        let nibView = nib.instantiate(withOwner: self, options: nil).first as! UIView
        
        return nibView
    }
    
    // MARK: - Public methods
    
    func showLoading(withCompletion completion: (() -> Swift.Void)? = nil) {
        UIView.animate(withDuration: 0.5, animations: { 
            self.blurView.alpha = 1.0
            self.blurView.layoutIfNeeded()
        }) { _ in
            completion?()
        }
    }
    
    func showListingLoading(withCompletion completion: (() -> Swift.Void)? = nil) {
        UIView.animate(withDuration: 0.5, animations: {
            self.blurView.alpha = 0.0
            self.blurView.layoutIfNeeded()
        }) { _ in
            completion?()
        }
    }

    func hideLoading() {
        UIView.animate(withDuration: 0.5, animations: {
            self.blurView.alpha = 0.0
            self.blurView.layoutIfNeeded()
        }) { _ in
            self.removeFromSuperview()
        }
    }
    
    func hideListingLoading() {
        UIView.animate(withDuration: 0.5, animations: {
            self.blurView.alpha = 0.0
            self.blurView.layoutIfNeeded()
        }) { _ in
            self.removeFromSuperview()
        }
    }
}
