//
//  PlacedOrderGroupedTVC.swift
//  YoKartBuyer
//
//  Created by iOS on 31/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PlacedOrderGroupedTVC: UITableViewCell {

    @IBOutlet weak var layoutHeightTableView: NSLayoutConstraint!
    @IBOutlet weak var tableView: UITableView!
    
    var placeOrderCellVm: [PlaceOrderReviewCellViewModel]?
    override func awakeFromNib() {
        super.awakeFromNib()
        self.tableView.layer.cornerRadius = 10
        self.registerCell()
        // Initialization code
    }
    func registerCell(){
        tableView.register(UINib(nibName: "PlacedOrderProductTVC", bundle: nil), forCellReuseIdentifier: "PlacedOrderProductTVC")
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setProducts(model:[PlaceOrderReviewCellViewModel]?){
        self.placeOrderCellVm = model
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.reloadData {
            self.contentView.layoutSubviews()
            self.contentView.layoutIfNeeded()
            self.layoutHeightTableView.constant = self.tableView.contentSize.height
        }
    }
    
}
extension PlacedOrderGroupedTVC:UITableViewDataSource{
    func numberOfSections(in tableView: UITableView) -> Int {
        return placeOrderCellVm?.count ?? 0
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return placeOrderCellVm?[section].productListing?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let productCell = tableView.dequeueReusableCell(withIdentifier: "PlacedOrderProductTVC", for: indexPath) as! PlacedOrderProductTVC
        productCell.contentView.backgroundColor = .clear//.appBaggroundColor
        productCell.setupDataPickupCartOrederComplete(model: placeOrderCellVm?[indexPath.section].productListing?[indexPath.row])
        productCell.selectionStyle = .none
       
        return productCell
    }
    
    
}
extension PlacedOrderGroupedTVC:UITableViewDelegate{
    
}
