//
//  ProductOptionTblViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/19/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delegate

protocol selectedOptionCellDelegate : AnyObject {
    func selectedProductOption(_cell : ProductOptionTblViewCell,selectdOption OptionId : String)
    func selectedProductOption(pageCount:Int)
}


class ProductOptionTblViewCell: UITableViewCell {
   
    //MARK:- IBOulets
    @IBOutlet weak var optionsCollectionView: UICollectionView!
    @IBOutlet weak var optionsView: MSBView!
    @IBOutlet weak var seletedColor: UILabel!
    @IBOutlet weak var optionsTypeLbl: UILabel!
    
    //MARK:- StaticData
    var optionsListData : OptionRows?
   
   
    
    override func awakeFromNib() {
        super.awakeFromNib()
        seletedColor.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        optionsTypeLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        self.optionsCollectionView.dataSource = self
        self.optionsCollectionView.delegate = self
        // Initialization code
    }
    
    //MARK:- Setup OptionsView
    func setupOptionsView(optionsData cellVM : OptionRows) {
        optionsListData = cellVM
        setupOptionsView()
       // optionsCollectionView.reloadData()
    }
    
    func setupOptionsView() {
        optionsTypeLbl.text = optionsListData?.option_name
        let selectedOption = optionsListData?.values?.filter({$0.isSelected == "1"})
        seletedColor.text = selectedOption?.first?.optionvalue_name
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

//MARK:- CollectionView Delegate Method

extension ProductOptionTblViewCell : UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
           let size: CGSize = (optionsListData?.values?[indexPath.row].optionvalue_name?.size(withAttributes: [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14.0)]))!
           return CGSize(width: size.width + 30, height: 40)
       }
    
}

//MARK:- CollectionView DataSource Methods

extension ProductOptionTblViewCell : UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return optionsListData?.values?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "OptionsCollectionViewCell", for: indexPath) as! OptionsCollectionViewCell
        let optionsItem = optionsListData?.values?[indexPath.item]
        cell.optionLabel.text = optionsItem?.optionvalue_name
        let isAvailable = optionsItem?.isAvailable == "1"
        let isSelected = optionsItem?.isSelected == "1"
        cell.isUserInteractionEnabled = isAvailable
        cell.optionView.layer.borderColor = isSelected ? UIColor.appThemeNavigationColor.cgColor : UIColor.lightGray.cgColor
        cell.optionView.backgroundColor = isAvailable ? .white : .lightGray
        cell.optionView.alpha = isAvailable ? 1 : 0.4
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if optionsListData?.values?[indexPath.item].isAvailable == "1" {
            guard let _ = optionsListData?.values?[indexPath.item].optionUrlValue else { return }
           // optionDelegate?.selectedProductOption(_cell: self, selectdOption: itemId)
        }
    }
    
   
    
}
