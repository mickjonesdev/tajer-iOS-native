//
//  VariantOptionsTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/10/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit


protocol SelectedProductOptionsDelegate: AnyObject {
    func seletedOptions(seletedOptions: Values?)
}

class VariantOptionsTableViewCell: UITableViewCell {
   
    //MARK:- IBOulets
    @IBOutlet weak var ciollectionView: UICollectionView!
    @IBOutlet weak var collectionViewHeightAnchor: NSLayoutConstraint!
    
    //MARK:- variables
    
    var optionsCellVM: OptionRows?
    weak var delegate: SelectedProductOptionsDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        _registerCollectionViewCell()
        _collectionViewMethods()
        // Initialization code
    }
    
    private func _registerCollectionViewCell() {
        ciollectionView.register(UINib.init(nibName: "ColorVariantCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ColorVariantCollectionViewCell")
        ciollectionView.register(UINib.init(nibName: "SizeVariantCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "SizeVariantCollectionViewCell")
    }
    
    private func _collectionViewMethods() {
        ciollectionView.delegate = self
        ciollectionView.dataSource = self
        
    }
    
    func setupView(variantsOptions: OptionRows) {
        optionsCellVM = variantsOptions
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

//MARK:- CollectionView Delegate Methods

extension VariantOptionsTableViewCell: UICollectionViewDelegate,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if optionsCellVM?.option_is_color == "1" {
              return CGSize(width: 65, height: 100)
        } else {
            let size: CGSize = (optionsCellVM?.values?[indexPath.item].optionvalue_name?.size(withAttributes: [NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 13)!]))!
            return CGSize(width: size.width + 35, height: 40)
        }
        
    }
    
}

//MARK:- CollectionView DataSource Methods

extension VariantOptionsTableViewCell: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return optionsCellVM?.values?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let colorOptionsCell = collectionView.dequeueReusableCell(withReuseIdentifier: "ColorVariantCollectionViewCell", for: indexPath) as! ColorVariantCollectionViewCell
        let otherOptionsCell = collectionView.dequeueReusableCell(withReuseIdentifier: "SizeVariantCollectionViewCell", for: indexPath) as! SizeVariantCollectionViewCell
        
        guard let optionsVM = optionsCellVM?.values?[indexPath.item] else { return colorOptionsCell }
       
        if optionsCellVM?.option_is_color == "1" {
            colorOptionsCell.setupColorOptionsUI(optionsVM: optionsVM)
           return colorOptionsCell
        } else {
            otherOptionsCell.setupSizeOptionsUI(optionsVM: optionsVM)
            return otherOptionsCell
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let optionsVM = optionsCellVM?.values?[indexPath.item] else { return  }
        if optionsVM.isAvailable == "1" {
            Utils.topViewController()?.navigationController?.popViewController(animated: true)
            self.delegate?.seletedOptions(seletedOptions: optionsVM)
        }
    }
    
    
    
}
