//
//  ProductSpecificationTVC.swift
//  YoKartBuyer
//
//  Created by Modassir on 15/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class ProductSpecificationTVC: UITableViewCell {
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblValue: UILabel!
    @IBOutlet weak var viewDivider: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        lblName.font = UIFont.appFont(.NunitoSansMedium, size: 15.0)
        lblValue.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    func setupSpecificationData(specification:ProductSpecficationArrayModel){
        self.lblName.text = "\(specification.prodspec_name ?? ""):"
        self.lblValue.text = specification.prodspec_value ?? "".trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
}
