//
//  PlacedOrderSectionTVC.swift
//  YoKartBuyer
//
//  Created by iOS on 18/04/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PlacedOrderSectionTVC: UITableViewCell {

    @IBOutlet weak var layoutHeightTable: NSLayoutConstraint!
    @IBOutlet weak var tableView: UITableView!
    var placeOrderCellVm: PlaceOrderReviewCellViewModel?
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        self.tableView.register(UINib(nibName: "PlacedOrderProductTVC", bundle: nil), forCellReuseIdentifier: "PlacedOrderProductTVC")
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.layer.cornerRadius = 10
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func didSetPlacedOrderData(placeOrderCellVm: PlaceOrderReviewCellViewModel?){
        self.placeOrderCellVm = placeOrderCellVm
        self.layoutHeightTable.constant = CGFloat(120 * (placeOrderCellVm?.productListing?.count ?? 0))
        tableView.reloadData{
            self.tableView.beginUpdates()
            self.tableView.endUpdates()
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.layoutHeightTable?.constant = self.tableView.contentSize.height
            self.updateRowHeight?(self.tableView.contentSize.height)
        }
    }
    
}
extension PlacedOrderSectionTVC:UITableViewDelegate{
    
}
extension PlacedOrderSectionTVC:UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return placeOrderCellVm?.productListing?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let productCell = tableView.dequeueReusableCell(withIdentifier: "PlacedOrderProductTVC", for: indexPath) as! PlacedOrderProductTVC
        productCell.contentView.backgroundColor = .clear//.appBaggroundColor
        productCell.setupDataPickupCartOrederComplete(model: placeOrderCellVm?.productListing?[indexPath.row])
        productCell.selectionStyle = .none
        productCell.viewBack.layer.cornerRadius = 0
        //productCell.viewLayer.isHidden = false
        //productCell.viewLayerBottom.isHidden = false
//        if indexPath.row == 0{
//            productCell.viewLayer.isHidden = true
//            productCell.viewLayerBottom.isHidden = false
//            productCell.viewBack.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
//            productCell.viewBack.layer.cornerRadius = 10
//        }
//        if indexPath.row == (sectionVm.productListing?.count ?? 0)-1{
//            productCell.viewBack.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
//            productCell.viewBack.layer.cornerRadius = 10
//            productCell.viewLayer.isHidden = false
//            productCell.viewLayerBottom.isHidden = true
//        }
        
        return productCell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}
