//
//  specificationCelllxib.swift
//  YoKartBuyer
//
//  Created by Mac on 8/8/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class specificationCelllxib: UITableViewCell {
    @IBOutlet weak var headerTxt: UILabel!
   // @IBOutlet weak var specificationTableview: UITableView!
    
    @IBOutlet weak var specificationTableview: MyOwnTableView!
    @IBOutlet weak var specificationTableviewHeightAnchor: NSLayoutConstraint?
    //MARK:- Variable
    var specficationArray = [ProductSpecficationArrayModel]()
    
   
    override func awakeFromNib() {
        super.awakeFromNib()
        specificationTableview.delegate = self
        specificationTableview.dataSource = self
        // Initialization code
    }
  
    override func layoutSubviews() {
        specificationTableview.reloadData()
        layoutIfNeeded()
    }
    
 
    
    //MARK:- Parse SpecificationData
    
    func setspecficationUI(specficationData : ProductSpecifications?){
        headerTxt.text = specficationData?.title
        specficationArray = specficationData?.data ?? []
        specificationTableview.reloadData()
        specificationTableview.layoutIfNeeded()
        specificationTableviewHeightAnchor?.constant = specificationTableview.contentSize.height
     }
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

//MARK:- Tableview Methods

extension specificationCelllxib : UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return specficationArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "specificationListCell", for: indexPath) as! specificationListCell
        cell.specificationTypeTx.text = specficationArray[indexPath.row].prodspec_name
        cell.specificationValueTxt.text = specficationArray[indexPath.row].prodspec_value
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}


