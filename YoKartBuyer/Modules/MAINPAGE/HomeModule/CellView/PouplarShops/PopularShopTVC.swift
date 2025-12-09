//
//  PopularShopTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 07/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PopularShopTVC: UITableViewCell {

    @IBOutlet weak var collVwPopularShop: UICollectionView!
    
    //MARK:- Variables
    var shopCollection: CollectionsCellViewModel?
    var type:CollectionType?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        contentView.backgroundColor = .appShopColor
        collVwPopularShop.backgroundColor = .appShopColor
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    private func _collectionviewMethods() {
        collVwPopularShop.delegate = self
        collVwPopularShop.dataSource = self
        collVwPopularShop.showsHorizontalScrollIndicator = false
        collVwPopularShop.showsVerticalScrollIndicator = false
        collVwPopularShop.reloadData()
      
    }
    
    private func _registerCollectionViewCell() {
//        collVwPopularShop.register(UINib.init(nibName: "PopularShopCVC", bundle: nil), forCellWithReuseIdentifier: "PopularShopCVC")
        collVwPopularShop.register(UINib.init(nibName: "NewPopularShopCVC", bundle: nil), forCellWithReuseIdentifier: "NewPopularShopCVC")
    }
    
    func setupView(model: CollectionsCellViewModel,type:CollectionType) {
        self.type = type
        shopCollection = model
        collVwPopularShop.reloadData()
    }
}

extension PopularShopTVC: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
//        var width: CGFloat = 0.0
//        if Device.IS_IPHONE {
//            width = collectionView.frame.size.width / 1.3
//        } else {
//            width = (collectionView.frame.size.width / 2) - 20
//        }

        return CGSize(width: (collectionView.frame.size.width-10) / 2 , height: collectionView.frame.size.height)
    }
    
    
}

//MARK:- Collection View DataSource Method

extension PopularShopTVC: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 2
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "NewPopularShopCVC", for: indexPath) as! NewPopularShopCVC
//        let top = shopCollection?.shop?[indexPath.item * 2]
//        let bottom = shopCollection?.shop?[indexPath.item * 2 + 1]
        let shopCount = shopCollection?.shop?.count ?? 0
        let topIndex = indexPath.item * 2
        let bottomIndex = topIndex + 1

        let top = topIndex < shopCount ? shopCollection?.shop?[topIndex] : nil
        let bottom = bottomIndex < shopCount ? shopCollection?.shop?[bottomIndex] : nil
        cell.topView.isHidden = top == nil
        cell.bottomView.alpha = bottom == nil ? 0 : 1
        cell.topView.tag = indexPath.item * 2
        cell.bottomView.tag = indexPath.item * 2 + 1
        cell.topView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(handleShopDetails)))
        cell.bottomView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(handleShopDetails)))
        cell.setupView(topModel: top, bottomModel: bottom)
        if indexPath.row == 0 {
            cell.stackTop.constant = 0
            cell.stackBottom.constant = 20
        }
        else {
            cell.stackTop.constant = 20
            cell.stackBottom.constant = 0
        }
        cell.layoutIfNeeded()
        return cell
        
    }
    
    @objc func handleShopDetails(sender: UITapGestureRecognizer) {
        guard let index = sender.view?.tag else { return }
        guard let shopId = shopCollection?.shop?[index].shopId else { return }
        if let typ = self.type{
            if typ == .sponsoredshopLayout{
                self.traceShopIds(Id: shopId)
            }
        }
        Utils.topViewController()?.handleShopDetailsPage(shopId: shopId, shopName: shopCollection?.shop?[index].shopName)
    }
    
//    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        guard let shopId = shopCollection?.shop?[indexPath.item].shopId else { return }
//        if let typ = self.type{
//            if typ == .sponsoredshopLayout{
//                self.traceShopIds(Id: shopId)
//            }
//        }
//        Utils.topViewController()?.handleShopDetailsPage(shopId: shopId, shopName: shopCollection?.shop?[indexPath.item].shopName)
//    }
    func traceShopIds(Id:String) {
        APIManager.trackShopIds(id:Id ,successCallback: { (responseDict) in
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

