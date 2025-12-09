//
//  serviceCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/12/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class serviceCell: UITableViewCell {
    @IBOutlet weak var productPolicyTblView: UITableView!
   
    //MARK:- Variables
    var productPolicyArray : [ProductPolicies] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        productPolicyTblView.dataSource = self
        productPolicyTblView.delegate = self
    }
    
    //MARK:- setUp Cell Data
    func productService(productPolicy : [ProductPolicies]){
        productPolicyArray = productPolicy
        productPolicyTblView.reloadData()
     }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}


//MARK:- Tableview Methods

extension serviceCell : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return productPolicyArray.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductPolicyCell", for: indexPath) as! ProductPolicyCell
        cell.policyNameTxt.text = productPolicyArray[indexPath.row].title
        cell.policyImage.tintColor = UIColor.appThemeNavigationColor
        let serviceUrl = BASE_URL + (productPolicyArray[indexPath.row].icon ?? "")
        if let url = URL(string: serviceUrl) {
            cell.policyImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        if productPolicyArray[indexPath.row].shippingRatesDetail != nil {
            cell.warningImage.isHidden = false
        } else {
            cell.warningImage.isHidden = true
        }
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 30
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if productPolicyArray[indexPath.row].shippingRatesDetail != nil {
            DispatchQueue.main.async {
                Utils.topViewController()?.openShippingPriceDetailPopup(rateDetails: self.productPolicyArray[indexPath.row].shippingRatesDetail)
            } }
      }


}
