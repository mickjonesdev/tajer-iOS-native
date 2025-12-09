//
//  NoDataView.swift
//  YoKartBuyer
//
//  Created by Mac on 10/3/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class NoDataView: UIView {
   
    @IBOutlet weak var emptyView: UIImageView!
    @IBOutlet weak var emptyLabel: UILabel!
    @IBOutlet weak var centerConstant: NSLayoutConstraint!
    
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
    }
    
    private func _loadViewFromNib() -> UIView {
        let bundle = Bundle(for: type(of: self))
        let nib = UINib(nibName: String(describing: type(of: self)), bundle: bundle)
        let nibView = nib.instantiate(withOwner: self, options: nil).first as! UIView
        
        return nibView
    }
    
    
    
}
