//
//  ProductServicesCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ProductServicesCell: UITableViewCell {
   
    @IBOutlet weak var containerView: MSBView!
    @IBOutlet weak var servicesCollectionView: UICollectionView!
    @IBOutlet weak var shippingRatesBtn: UIButton!
    @IBOutlet weak var containerViewHeight: NSLayoutConstraint! //105
    @IBOutlet weak var serviceheightAnchor: NSLayoutConstraint! //45
    
    //MARK:- Variables
    
    var productServiceModel:[ProductPolicies] = []
    var serviceRates:[ProductPolicies] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        _registerCollectionViewCell()
        servicesCollectionView.delegate = self
        servicesCollectionView.dataSource = self
        servicesCollectionView.layer.cornerRadius = 16.0
        // Initialization code
    }
    
    func setupPolicyDataUI(policy cellVM : [ProductPolicies],index : Int) {
        let serviceArray = cellVM.filter({$0.shippingRatesDetail?.country_name == nil })
        productServiceModel = serviceArray
        let serviceRate = cellVM.filter({$0.shippingRatesDetail?.country_name != nil})
        serviceRates = serviceRate
         setupUI()
    }
    
    func setupUI() {
        shippingRatesBtn.setTitle(serviceRates.isEmpty ? "" : serviceRates.first?.title, for: .normal)
        serviceheightAnchor.constant = 0
        shippingRatesBtn.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        containerViewHeight.constant = productServiceModel.isEmpty ? 0 : 105
        servicesCollectionView.reloadData()
    }
    
    
    private func _registerCollectionViewCell() {
         servicesCollectionView.register(UINib.init(nibName: "ProductServicesCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ProductServicesCollectionViewCell")
    }
    
    
    @IBAction func shippingBtnPress(_ sender: Any) {
       // Utils.topViewController()?.openShippingPriceDetailPopup(rateDetails: self.productServiceModel.first?.shippingRatesDetail)
    }
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

//MARK:- CollectionView Delegate Method

extension ProductServicesCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
           return CGSize(width: 90, height: 95)
    }
}

//MARK:- CollectionView DataSource Method

extension ProductServicesCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return productServiceModel.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductServicesCollectionViewCell", for: indexPath) as! ProductServicesCollectionViewCell
        if let url = URL(string: BASE_URL + (productServiceModel[indexPath.item].icon ?? "")) {
            cell.serviceIcon.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        cell.serviceLbl.text = productServiceModel[indexPath.item].title
        
        return cell
    }
    
    
}
