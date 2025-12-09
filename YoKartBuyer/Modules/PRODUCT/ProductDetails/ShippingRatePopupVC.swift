//
//  ShippingRatePopupVC.swift
//  YoKartBuyer
//
//  Created by Mac on 10/16/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class ShippingRatePopupVC: UIViewController {
   
    @IBOutlet weak var shippingRateTableview: UITableView!
    @IBOutlet weak var headerLabelFirst: UILabel!
    @IBOutlet weak var headerLabelSecond: UILabel!
    @IBOutlet weak var headerLabelThird: UILabel!
    @IBOutlet weak var popupViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var crossBtn: UIButton!
    
    //MARK:- Variables
    var shippingRates : ShippingRatesDetail?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        headerLabelFirst.text = shippingRates?.country_name?.title
        headerLabelSecond.text = shippingRates?.pship_charges?.title
        headerLabelThird.text = shippingRates?.pship_additional_charges?.title
        //crossBtn.tintColor = UIColor.appThemeNavigationColor
        shippingRateTableview.reloadData()
       // let height = shippingRateTableview.contentSize.height
      //  popupViewHeightAnchor.constant = height + 120
        
    }
    
    @IBAction func dismissBtn(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
}

//MARK:- Tableview Methods
extension ShippingRatePopupVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return shippingRates?.country_name?.rate?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ShippingRateDetailsCell", for: indexPath) as! ShippingRateDetailsCell
        cell.selectionStyle = .none
        cell.firstLabelTxt.text = shippingRates?.country_name?.rate?[indexPath.row]
        cell.secondLabelTxt.text = shippingRates?.pship_charges?.rate?[indexPath.row]
        cell.thirdLabelTxt.text = shippingRates?.pship_additional_charges?.rate?[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

