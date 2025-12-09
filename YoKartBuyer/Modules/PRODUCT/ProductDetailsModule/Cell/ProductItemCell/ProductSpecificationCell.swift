//
//  ProductSpecificationCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ProductSpecificationCell: UITableViewCell {
//    @IBOutlet weak var specificationKeyLbl: UILabel!
//    @IBOutlet weak var specificationValueLbl: UILabel!
    @IBOutlet weak var specificationKeyLbl: UILabel!
    @IBOutlet weak var specificationValueLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        specificationKeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        specificationValueLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
    }
    
    func setupSpecificationDataUI(specificationData cellVM : ProductSpecifications, index : Int) {
        specificationKeyLbl.text = cellVM.data?[index].prodspec_name
        specificationValueLbl.text = cellVM.data?[index].prodspec_value
    }
    func setupSpecificationDataUI(specificationData cellVM : ProductSpecficationArrayModel?) {
        specificationKeyLbl.text = cellVM?.prodspec_name
        specificationValueLbl.text = cellVM?.prodspec_value
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
