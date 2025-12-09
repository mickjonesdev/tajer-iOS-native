//
//  NewProductLayoutTVC.swift
//  YoKartBuyer
//
//  Created by SUMIT on 07/06/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class NewProductLayoutTVC: UITableViewCell {
    @IBOutlet weak var collectionView: UICollectionView!
    
    //MARK: Variables
    var productCollection: CollectionsCellViewModel?
    var productDetailDelegate: NewProductDetailPageVCDelegate?
    private var MAX_ITEM_COUNT = 3
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        setupCollection()
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    private func _collectionviewMethods() {
        collectionView.isScrollEnabled = true
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.delegate = self
        collectionView.dataSource = self
        setupCollection()
    }

    func setupCollection() -> Void {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .horizontal
        self.collectionView.collectionViewLayout = flowLayout
        collectionView.reloadData()
        collectionView.layoutIfNeeded()
    }
    
    
    private func _registerCollectionViewCell() {
        collectionView.register(UINib.init(nibName: "NewProductLayoutCVC", bundle: nil), forCellWithReuseIdentifier: "NewProductLayoutCVC")
    }
        
    func setupView(model: CollectionsCellViewModel) {
        productCollection = model
        DispatchQueue.main.async {
            self.collectionView.reloadData()
        }
    }
}

//MARK: Collection View DataSource Method
extension NewProductLayoutTVC: UICollectionViewDataSource,UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
      //  if productCollection?.products?.count ?? 0 > 3 {
            return productCollection?.products?.count ?? 0
      //  }
//        else {
//            let data = productCollection?.products ?? []
//            return data.count
//        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "NewProductLayoutCVC", for: indexPath) as! NewProductLayoutCVC
        
        let product = productCollection?.products?[indexPath.row]
        cell.productNameLbl.attributedText = product?.productModel?.product_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 10)!)
        if let url = URL.init(string: product?.productImage ?? "") {
            cell.productImage.sd_setImage(with: url, placeholderImage: nil)
        }
        cell.productPriceLbl.attributedText = product?.productModel?.selprod_price?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 13)!)
//        cell.imageBackView.roundCorners(corners: [.allCorners],radius: 20)
        cell.imageBackView.layer.cornerRadius = 20
        cell.imageBackView.clipsToBounds = true
        cell.imageBackView.backgroundColor = .healthBeautyMediumColor
        cell.contentView.backgroundColor = .clear
         if indexPath.row%2 != 0 {
             cell.mainViewTop.constant = 20
             cell.mainViewBottom.constant = 70
        }
        else {
            cell.mainViewTop.constant = 70
            cell.mainViewBottom.constant = 20
        }
        cell.layoutIfNeeded()
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let productId = productCollection?.products?[indexPath.row].productModel?.selprod_id else { return }
        let productName = productCollection?.products?[indexPath.row].sellproductTitle?.string ?? ""
        Utils.topViewController()?.openProductDetailPage(productId: productId, productName: productName, delegate: productDetailDelegate, homeProductModel: productCollection?.products?[indexPath.row])
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: (UIScreen.main.bounds.width - 40)/3 , height: 290)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets.init(top: 0, left: 10, bottom: 0, right: 15)
    }
}


