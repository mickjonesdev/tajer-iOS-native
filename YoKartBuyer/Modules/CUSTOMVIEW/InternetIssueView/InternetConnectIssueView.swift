//
//  InternetConnectIssueView.swift
//  YoKartBuyer
//
//  Created by Mac on 12/29/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class InternetConnectIssueView: UIView {
    
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var noNetworkHeaderLbl: UILabel!
    @IBOutlet weak var checkNetworkLbl: UILabel!
    @IBOutlet weak var tryAgainBtn: MSBButton!
    
    
    var view: UIView!
    
    required init() {
        super.init(frame: .zero)
        self._setup()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        _setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        self._setup()
    }
    
    private func _setup() {
        view = _loadViewFromNib()
        view.frame = bounds
        view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.translatesAutoresizingMaskIntoConstraints = true
        addSubview(view)
        //_setupView()
        
    }
    
//    private func _setupView() {
//        bottomSheetView.backgroundColor = .appBaggroundColor
//        proceedBtn.setTitleColor(.buttonTextColor, for: .normal)
//        proceedBtn.borderColor = .buttonbagroundColor
//        proceedBtn.setTitleColor(.buttonTextColor, for: .normal)
//        // proceedBtn.setTitle("Proceed", for: .normal)
//    }
    
    
    private func _loadViewFromNib() -> UIView {
        let bundle = Bundle(for: type(of: self))
        let nib = UINib(nibName: String(describing: type(of: self)), bundle: bundle)
        let nibView = nib.instantiate(withOwner: self, options: nil).first as! UIView
        
        return nibView
    }
    
    
    
}



