//
//  PlaceOrderButtonCell.swift
//  YoKartBuyer
//
//  Created by SUMIT on 30/07/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class PlaceOrderButtonCell: UITableViewCell {
    
    @IBOutlet weak var priceDetailBottomView: PriceDetailBottomView!
    @IBOutlet weak var bottomConstraint: NSLayoutConstraint!
    
    weak var delegate:PriceDetailBottomViewDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.priceDetailBottomView.payAmountBottomView.btnPayAmount.addTarget(self, action: #selector(self.didTapOnProceedButton(_:)), for: .touchUpInside)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @objc func didTapOnProceedButton(_ sender:UIButton){
        self.delegate?.didTapOnProceedButton()
    }
    
}
