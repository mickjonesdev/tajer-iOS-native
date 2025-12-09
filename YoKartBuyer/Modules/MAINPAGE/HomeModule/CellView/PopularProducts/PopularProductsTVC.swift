//
//  PopularProductsTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 08/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PopularProductsTVC: UITableViewCell {

    
    @IBOutlet weak var collVwCatProdt: UICollectionView!
    @IBOutlet weak var collVwProduct: UICollectionView!
    
    
    //MARK:- Variables
    var categoryCollection: CollectionsCellViewModel?
    var productDetailDelegate: NewProductDetailPageVCDelegate?
    var selectedIndex = 0
    
    override func awakeFromNib() {
        super.awakeFromNib()
        collVwCatProdt.backgroundColor = .homePageBackgroundColor//.appBaggroundColor
        collVwProduct.backgroundColor = .homePageBackgroundColor//.appBaggroundColor
        _collectionviewMethods()
        _registerCollectionViewCell()
    }
    
    private func _collectionviewMethods() {
        collVwCatProdt.delegate = self
        collVwCatProdt.dataSource = self
        collVwProduct.delegate = self
        collVwProduct.dataSource = self
    }
    
    private func _registerCollectionViewCell() {
        collVwCatProdt.showsHorizontalScrollIndicator = false
        collVwCatProdt.showsVerticalScrollIndicator = false
        collVwCatProdt.register(UINib.init(nibName: "PopularProdCategoryCVC", bundle: nil), forCellWithReuseIdentifier: "PopularProdCategoryCVC")
        collVwProduct.showsHorizontalScrollIndicator = false
        collVwProduct.showsVerticalScrollIndicator = false
        collVwProduct.register(UINib.init(nibName: "SummerProductsCVC", bundle: nil), forCellWithReuseIdentifier: "SummerProductsCVC")
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    func setupView(model: CollectionsCellViewModel) {
        categoryCollection = model
        collVwCatProdt.reloadData()
        collVwProduct.reloadData()
    }
    
    
}

extension PopularProductsTVC: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if collectionView == collVwProduct {
            
            let screenWidth = collectionView.frame.size.width
            let miniumWidth = CGFloat(180)
            let createMiniumCell = screenWidth / miniumWidth
            let createMiniumCellCount = Int(createMiniumCell)
            let widthAfterpadding = (screenWidth - CGFloat(15 * createMiniumCellCount))
            let cellWidth = widthAfterpadding / CGFloat(createMiniumCellCount)
            return CGSize(width: (collVwProduct.frame.width-10)/2, height: collVwProduct.frame.height)
          //  let width = (collectionView.frame.size.width - 30) / 2
            //return CGSize(width: width, height: 260)
        } else {
            let sectionInset = (collectionViewLayout as! UICollectionViewFlowLayout).sectionInset
            let referenceWidth = collectionView.safeAreaLayoutGuide.layoutFrame.width
                        - sectionInset.left
                        - sectionInset.right
                        - collectionView.contentInset.left
                        - collectionView.contentInset.right
            return CGSize(width: collVwCatProdt.frame.width/4, height: collVwCatProdt.frame.height)
        }
        
    }
}

//MARK:- Collection View DataSource Method

extension PopularProductsTVC: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if collectionView == collVwCatProdt {
            return categoryCollection?.category?.count ?? 0
        } else {
            return categoryCollection?.category?[selectedIndex].products?.count ?? 0
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == collVwCatProdt {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PopularProdCategoryCVC", for: indexPath) as! PopularProdCategoryCVC
            
            if selectedIndex == indexPath.row {
                
                cell.vwSelectedCat.backgroundColor = .white
                cell.vwSelectedCat.borderWidth = 1.0
                cell.vwSelectedCat.borderColor = .appThemeNavigationColor
                cell.lblProdCat.attributedText = categoryCollection?.category?[indexPath.item].categoryName?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.appThemeNavigationColor)
            } else {
                cell.vwSelectedCat.backgroundColor = .clear
                cell.vwSelectedCat.borderWidth = 0.0
                cell.vwSelectedCat.borderColor = .clear
                cell.lblProdCat.attributedText = categoryCollection?.category?[indexPath.item].categoryName?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.textBlackColor)
                
            }
            //cell.setupView(model: categoryCollection?.category?[indexPath.item])
            cell.contentView.backgroundColor = .homePageBackgroundColor
            return cell
        } else {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SummerProductsCVC", for: indexPath) as! SummerProductsCVC
            cell.contentView.layer.cornerRadius = 8
            cell.contentView.layer.masksToBounds = true
            categoryCollection?.products = categoryCollection?.category?[selectedIndex].products?.map({ HomeProductCellViewModel(model: $0, currency: "$" )})
            
            cell.setupView(model: categoryCollection?.products?[indexPath.item])
            cell.contentView.backgroundColor = .homePageBackgroundColor
            cell.notAvliableView.isHidden = true
            cell.soldOutContainerView.isHidden = true
            cell.btnSoldOut.isHidden = true
            return cell
            
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        if collectionView == collVwCatProdt {
            selectedIndex = indexPath.row
            collVwCatProdt.reloadData()
            collVwProduct.reloadData()
            let indexpath = IndexPath(item: indexPath.item, section: 0)
            collectionView.scrollToItem(at: indexpath, at: .left, animated: true)
        } else {
            guard let productId = categoryCollection?.products?[indexPath.item].productModel?.selprod_id else { return }
            let productName = categoryCollection?.products?[indexPath.item].sellproductTitle?.string ?? ""
            Utils.topViewController()?.openProductDetailPage(productId: productId, productName: productName, delegate: productDetailDelegate, homeProductModel: categoryCollection?.products?[indexPath.item])
        }
        
//        guard let categoryId = categoryCollection?.category?[indexPath.item].categoryId else { return }
//        let categoryName =  categoryCollection?.category?[indexPath.item].categoryName ?? ""
//        Utils.topViewController()?.openAllProductListPage(type: .categoryList, id: categoryId, title: categoryName)
    }
}
