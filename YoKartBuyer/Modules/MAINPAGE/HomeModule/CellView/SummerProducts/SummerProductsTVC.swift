//
//  SummerProductsTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 19/01/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class SummerProductsTVC: UITableViewCell {

    @IBOutlet weak var collectionVw: UICollectionView!
    
    var productCollection: CollectionsCellViewModel?
    var productDetailDelegate: NewProductDetailPageVCDelegate?
    var type:CollectionType?
    var maxItem = 4

    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appBaggroundColor
         _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    private func _collectionviewMethods() {
        collectionVw.delegate = self
        collectionVw.dataSource = self
    }
    
    private func _registerCollectionViewCell() {
        collectionVw.showsHorizontalScrollIndicator = false
        collectionVw.showsVerticalScrollIndicator = false
        collectionVw.register(UINib.init(nibName: "SummerProductsCVC", bundle: nil), forCellWithReuseIdentifier: "SummerProductsCVC")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    func setupView(model: CollectionsCellViewModel,type:CollectionType?) {
        self.type = type
        productCollection = model
        collectionVw.reloadData()
    }
}

extension SummerProductsTVC: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let screenWidth = collectionView.frame.size.width
        let miniumWidth = CGFloat(180)
        let createMiniumCell = screenWidth / miniumWidth
        let createMiniumCellCount = Int(createMiniumCell)
        let widthAfterpadding = (screenWidth - CGFloat(15 * createMiniumCellCount))
        let cellWidth = widthAfterpadding / CGFloat(createMiniumCellCount)
        if productCollection?.products?.count ?? 0 > 2{
            return CGSize(width: (collectionView.frame.size.width-10)/2, height: (collectionView.frame.size.height-10)/2)
        }else{
            return CGSize(width: (collectionView.frame.size.width-10)/2, height: collectionView.frame.size.height)
        }
        
        //let width = (collectionView.frame.size.width - 30) / 2
        //return CGSize(width: width, height: 260)
    }
    
}

//MARK:- Collection View DataSource Method

extension SummerProductsTVC: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
         if productCollection?.products?.count ?? 0 > maxItem{
            return maxItem
        }
        return  productCollection?.products?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SummerProductsCVC", for: indexPath) as! SummerProductsCVC
        //cell.wishListBtn.tag = indexPath.item
        cell.contentView.layer.cornerRadius = 8
        cell.contentView.layer.masksToBounds = true
        cell.setupView(model: productCollection?.products?[indexPath.item])
        cell.notAvliableView.isHidden = true
        cell.soldOutContainerView.isHidden = true
        cell.btnSoldOut.isHidden = true
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let productId = productCollection?.products?[indexPath.item].productModel?.selprod_id else { return }
        if let typ = self.type{
            if typ == .sponsoredProductLayout{
                self.traceProductIds(Id: productId)
            }
        }
        let productName = productCollection?.products?[indexPath.item].sellproductTitle?.string ?? ""
        Utils.topViewController()?.openProductDetailPage(productId: productId, productName: productName, delegate: productDetailDelegate, homeProductModel: productCollection?.products?[indexPath.item])
    }
    func traceProductIds(Id:String) {
        APIManager.trackProductsIds(id:Id ,successCallback: { (responseDict) in
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
            }else{
            }
        }) { (errorReason, error) in
            //response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
}
