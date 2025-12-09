//
//  ProductSpecificationVC.swift
//  YoKartBuyer
//
//  Created by Mac on 8/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ProductSpecificationVC: UIViewController {
    
    //MARK:- Variables
    var specifications: ProductSpecifications?
    
    //MARK:- IBOulets
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if specifications?.data?.count != 0 {
            Utils.removeEmptyIndicationView(inView: self.view)
            tableView.reloadData()
        } else {
             Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_no_data_found".localized)
        }
        
    }

    
}

//MARK:- TableView Delegate Methods

extension ProductSpecificationVC: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK:- TableView DataSource Methods

extension ProductSpecificationVC: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return specifications?.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductSpecificationCell", for: indexPath) as! ProductSpecificationCell
        
        if (indexPath.row % 2 == 0) {
            cell.contentView.backgroundColor = .offerCoponsBaggroundColor
        } else {
            cell.contentView.backgroundColor = .appBaggroundColor
        }
        
        let specficationData = specifications?.data?[indexPath.row]
        cell.specificationKeyLbl.text = specficationData?.prodspec_name
        cell.specificationValueLbl.text = specficationData?.prodspec_value
        cell.selectionStyle = .none
        return cell
    }
    
    
}
