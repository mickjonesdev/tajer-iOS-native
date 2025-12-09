//
//  PartyDressTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 06/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PartyDressTVC: UITableViewCell {
    @IBOutlet weak var collVwPartyDress: UICollectionView!
    
    //MARK: Variables
    var productCollection: CollectionsCellViewModel?
    var productDetailDelegate: NewProductDetailPageVCDelegate?
    private var MAX_ITEM_COUNT = 3
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        setupCollection()
//        contentView.backgroundColor = .appBaggroundColor
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    private func _collectionviewMethods() {
        collVwPartyDress.showsHorizontalScrollIndicator = false
        collVwPartyDress.showsVerticalScrollIndicator = false
        collVwPartyDress.delegate = self
        collVwPartyDress.dataSource = self
        setupCollection()
    }

    func setupCollection() -> Void {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .horizontal
        self.collVwPartyDress.collectionViewLayout = flowLayout
        collVwPartyDress.reloadData()
        collVwPartyDress.layoutIfNeeded()
    }
    
    
    private func _registerCollectionViewCell() {
        collVwPartyDress.showsHorizontalScrollIndicator = false
        collVwPartyDress.showsVerticalScrollIndicator = false
//        collVwPartyDress.register(UINib.init(nibName: "PartyDressCVC", bundle: nil), forCellWithReuseIdentifier: "PartyDressCVC")
        collVwPartyDress.register(UINib.init(nibName: "NewPartyDressCVC", bundle: nil), forCellWithReuseIdentifier: "NewPartyDressCVC")
    }
    
    func setupView(model: CollectionsCellViewModel) {
        productCollection = model
        DispatchQueue.main.async {
            self.collVwPartyDress.reloadData()
        }
    }
}
//extension PartyDressTVC: SquareFlowLayoutDelegate {
//    func shouldExpandItem(at indexPath: IndexPath) -> Bool {
//        if indexPath.row % 3 == 0 {
//            return true
//        }
//        return false
//    }
//}


//MARK:- Collection View DataSource Method

extension PartyDressTVC: UICollectionViewDataSource,UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
//        if (productCollection?.products?.count ?? 0) > MAX_ITEM_COUNT {
//            return MAX_ITEM_COUNT
//        }
//        return productCollection?.products?.count ?? 0
        if productCollection?.products?.count ?? 0 > 8 {
            return 4
        }
        else {
            let data = productCollection?.products ?? []
            return (data.count + 1) / 2
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "NewPartyDressCVC", for: indexPath) as! NewPartyDressCVC
        
        
        let topIndex = indexPath.item * 2
        let bottomIndex = topIndex + 1

        let topItem = productCollection?.products?[topIndex]
        var bottomItem: HomeProductCellViewModel? = nil

        if bottomIndex < (productCollection?.products?.count ?? 0) {
            bottomItem = productCollection?.products?[bottomIndex]
        }


        cell.mainView.tag = indexPath.item * 2
        cell.bottomView.tag = indexPath.item * 2 + 1
        cell.mainView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(handleShopDetails)))
        cell.bottomView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(handleShopDetails)))
        cell.setupView(topModel: topItem,bottomModel: bottomItem)
        
                
        cell.addToCartBtn.tag = indexPath.item * 2
        cell.bottomAddToCartBtn.tag = indexPath.item * 2 + 1
        cell.notAvliableView.isHidden = true
        cell.bottomNotAvliableView.isHidden = true
//        cell.btnSoldOut.isHidden = true
//        cell.bottomBtnSoldOut.isHidden = true
        return cell
        
    }
    

    
    @objc func handleShopDetails(sender: UITapGestureRecognizer) {
        guard let index = sender.view?.tag else { return }

        guard let productId = productCollection?.products?[index].productModel?.selprod_id else { return }
        let productName = productCollection?.products?[index].sellproductTitle?.string ?? ""
        Utils.topViewController()?.openProductDetailPage(productId: productId, productName: productName, delegate: productDetailDelegate, homeProductModel: productCollection?.products?[index])

    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 146 , height: 356)
    }
    
    
//    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        guard let productId = productCollection?.products?[indexPath.item].productModel?.selprod_id else { return }
//        let productName = productCollection?.products?[indexPath.item].sellproductTitle?.string ?? ""
//        Utils.topViewController()?.openProductDetailPage(productId: productId, productName: productName, delegate: productDetailDelegate, homeProductModel: productCollection?.products?[indexPath.item])
//    }
}


