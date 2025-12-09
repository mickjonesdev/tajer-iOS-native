//
//  ShippingStatusViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 12/15/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ShippingStatusViewController: UIViewController {
   
    @IBOutlet weak var tableView: UITableView!
    
    var comments: Comments?
    
    private lazy var viewModel: ShippingStatusViewModel = { [unowned self] in
        return ShippingStatusViewModel(withDelegate: self)
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _callAPI()
        _setupNavigationView()
        
        // Do any additional setup after loading the view.
    }
    
    
    private func _callAPI() {
        Utils.showLoading(forTargetVC: self)
        viewModel.fetchOrderTrackingDetails(comment: comments)
    }
    
    private func _setupNavigationView() {
        self.navigationItem.title = "app_order_tracking".localized
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        _registerTableviewCell()
    }
    
    
    private func _registerTableviewCell() {
        tableView.register(UINib.init(nibName: "TrackOrderStatusCell", bundle: nil), forCellReuseIdentifier: "TrackOrderStatusCell")
    }
   
}

extension ShippingStatusViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK:- TableView DataSource Method

extension ShippingStatusViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.shippingCheckPointsCellVms.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TrackOrderStatusCell", for: indexPath) as! TrackOrderStatusCell
        cell.selectionStyle = .none
        if indexPath.row == (viewModel.shippingCheckPointsCellVms.count - 1) {
            cell.lineView.isHidden = true
        } else {
              cell.lineView.isHidden = false
        }
        if indexPath.row == 0 {
            cell.imgTopAnchor.constant = 20
        } else {
            cell.imgTopAnchor.constant = 0
        }
        cell.setupShippingCheckpoitntUI(model: viewModel.shippingCheckPointsCellVms[indexPath.row])
        return cell
    }
}
    




//MARK:- View Model Delegate

extension ShippingStatusViewController: ShippingStatusViewModelDelegate {
    func fetchShippingStatusDetails(_viewModel: ShippingStatusViewModel, didfecthShippingStatusSucessfully message: String) {
        Utils.hideLoading(forTargetVC: self)
        if viewModel.shippingCheckPointsCellVms.count > 0 {
             Utils.removeEmptyIndicationView(inView: self.view)
            tableView.reloadData()
        } else {
            Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_no_data_found".localized)
        }
    }
    
    func fetchShippingStatusDetails(_viewModel: ShippingStatusViewModel, didGetError error: YKApiError) {
         Utils.hideLoading(forTargetVC: self)
           Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_no_data_found".localized)
    }
    
    
}


