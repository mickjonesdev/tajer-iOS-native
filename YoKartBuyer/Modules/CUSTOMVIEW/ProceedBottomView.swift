//
//  ProceedBottomView.swift
//  YoKartBuyer
//
//  Created by Mac on 8/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ProceedBottomView: UIView {
    
    @IBOutlet weak var bottomSheetView: MSBView!
    @IBOutlet weak var proceedBtn: MSBButton!
    @IBOutlet weak var totalAmountKeyLbl: UILabel!
    @IBOutlet weak var totalAmtvalueLbl: UILabel!
    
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
        _setupView()
    }
    
    private func _setupView() {
        bottomSheetView.ticketViewWithMaskTopCoeners()
        bottomSheetView.backgroundColor = .white
        proceedBtn.setTitleColor(.buttonTextColor, for: .normal)
        proceedBtn.borderColor = .buttonbagroundColor
        proceedBtn.setTitleColor(.buttonTextColor, for: .normal)
        proceedBtn.titleLabel?.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
        totalAmountKeyLbl.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
        totalAmtvalueLbl.font = UIFont.appFont(DefaultFont.NunitoSansExtraBold, size: 20.0)
       // proceedBtn.setTitle("Proceed", for: .normal)
    }
    
    private func _loadViewFromNib() -> UIView {
        let bundle = Bundle(for: type(of: self))
        let nib = UINib(nibName: String(describing: type(of: self)), bundle: bundle)
        let nibView = nib.instantiate(withOwner: self, options: nil).first as! UIView
        
        return nibView
    }
}
