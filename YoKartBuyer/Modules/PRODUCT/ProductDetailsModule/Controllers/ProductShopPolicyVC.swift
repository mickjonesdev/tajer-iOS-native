//
//  ProductShopPolicyVC.swift
//  YoKartBuyer
//
//  Created by Mac on 8/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import SwiftUI

class ProductShopPolicyVC: UIViewController {
    
    
    var policies : [Policies]?

    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
}


//MARK:- TableView Delegate Methods

extension ProductShopPolicyVC: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK:- TableView DataSource Methods

extension ProductShopPolicyVC: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return policies?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductShopPolicyTableViewCell", for: indexPath) as! ProductShopPolicyTableViewCell
        
        if policies?[indexPath.row].title != "" {
            cell.lblTitle.text = policies?[indexPath.row].title!
        }

        cell.lblDes.text = policies?[indexPath.row].description
        cell.selectionStyle = .none
        return cell
    }
}
