//
//  CouponsModuleTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/12/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class CouponsModuleTableViewCell: UITableViewCell {
    @IBOutlet weak var conatinerView: UIView!
    @IBOutlet weak var tableView: UITableView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        _registerTableViewCell()
        _tableViewMethods()
        // Initialization code
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
    private func _tableViewMethods() {
        tableView.layer.cornerRadius = 8
        tableView.delegate = self
        tableView.dataSource = self
        
    }
    
    
    private func _registerTableViewCell() {
        tableView.register(UINib.init(nibName: "PromoCodeTableViewCell", bundle: nil), forCellReuseIdentifier: "PromoCodeTableViewCell")
        tableView.register(UINib.init(nibName: "CouponListTableViewCell", bundle: nil), forCellReuseIdentifier: "CouponListTableViewCell")
        tableView.register(UINib.init(nibName: "CartListHeaderView", bundle: nil), forCellReuseIdentifier: "CartListHeaderView")
    }
    
    
    
}

//MARK:- TableView Delaget Methods

extension CouponsModuleTableViewCell: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 45
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK:- TableView DataSource Methods

extension CouponsModuleTableViewCell: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
        
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CartListHeaderView") as! CartListHeaderView
        cell.missingCartView.isHidden = true
        return cell.contentView
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        
        
        if indexPath.row == 0 {
            let enterPromocodeCell = tableView.dequeueReusableCell(withIdentifier: "PromoCodeTableViewCell", for: indexPath) as! PromoCodeTableViewCell
            return enterPromocodeCell
        } else {
            let couponsCell = tableView.dequeueReusableCell(withIdentifier: "CouponListTableViewCell", for: indexPath) as! CouponListTableViewCell
            return couponsCell
        }
    }
    
    
}






