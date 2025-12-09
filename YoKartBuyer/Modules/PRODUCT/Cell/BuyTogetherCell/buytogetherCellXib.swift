//
//  buytogetherCellXib.swift
//  YoKartBuyer
//
//  Created by Mac on 8/8/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class buytogetherCellXib: UITableViewCell {
    @IBOutlet weak var productImage: MSBImageView!
    @IBOutlet weak var productnameTxt: UILabel!
    @IBOutlet weak var categoryNameTxt: UILabel!
    @IBOutlet weak var currentpriceTxt: UILabel!
    @IBOutlet weak var orginalpriceTxt: UILabel!
    @IBOutlet weak var discountTxt: UILabel!
    @IBOutlet weak var checkboxBtn: UIButton!
    @IBOutlet weak var removeItemBtn: UIButton!
    @IBOutlet weak var addItemBtn: UIButton!
    @IBOutlet weak var itemLbl: MSBLabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
