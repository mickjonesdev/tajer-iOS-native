//
//  OrderStatusViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 11/10/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

protocol SeletedOrderStatusDelegate {
    func seltedOrderStatus(_class: OrderStatusViewController, didSelectStatus status: OrderStatuses?)
}


class OrderStatusViewController: UIViewController {
    
    //MARK:- IBOutlets
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewHeightAnchor: NSLayoutConstraint!
    
    //MARK:- Variables
    var orderStatusList: [OrderStatuses] = []
    var seletedStatus = ""
    var delegate: SeletedOrderStatusDelegate?
    
   
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if seletedStatus == "" {
            seletedStatus = "0"
        }
        
        var orderStaticStatus =  OrderStatuses()
        orderStaticStatus.orderstatus_id = "0"
        orderStaticStatus.orderstatus_name = "app_all".localized
        orderStatusList.insert(orderStaticStatus, at: 0)
        _registerTableViewCell()
        tableView.isScrollEnabled = false
        tableView.reloadData()
        tableView.layoutSubviews()
        tableViewHeightAnchor.constant = tableView.contentSize.height

        // Do any additional setup after loading the view.
    }
    
    
    
    private func _registerTableViewCell() {
        tableView.register(UINib(nibName: "OrderListingStatusTblViewCell", bundle: nil), forCellReuseIdentifier: "OrderListingStatusTblViewCell")
        
    }
    
    
    @IBAction func crossBtnPress(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
        
    }
    

}

//MARK:- Tableview Delegate Methods

extension OrderStatusViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 45
    }
    
}

extension OrderStatusViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return orderStatusList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "OrderListingStatusTblViewCell", for: indexPath) as! OrderListingStatusTblViewCell
        cell.selectionStyle = .none
        cell.statusLbl.text = orderStatusList[indexPath.row].orderstatus_name
        cell.radioImageView.tintColor = .appThemeNavigationColor
        if orderStatusList[indexPath.row].orderstatus_id ==  seletedStatus {
            cell.radioImageView.image = UIImage(named: "radio_click")?.withRenderingMode(.alwaysTemplate)
            cell.radioImageView.tintColor = .radioSelect
        } else {
            cell.radioImageView.image = UIImage(named: "radio_unclick")?.withRenderingMode(.alwaysTemplate)
            cell.radioImageView.tintColor = .radioUnSelect
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.dismiss(animated: true) {
            self.delegate?.seltedOrderStatus(_class: self, didSelectStatus: self.orderStatusList[indexPath.row])
        }
    }
    
    
}


 
