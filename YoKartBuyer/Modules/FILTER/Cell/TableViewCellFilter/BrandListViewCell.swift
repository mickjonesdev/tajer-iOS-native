//
//  BrandListViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/10/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import TagListView

//MARK:- Protocol Delgate
protocol reloadBrandCellDelegate {
    func seletedBrandItems(brands : [BrandsModel],tapIndex : Int?)
}

class BrandListViewCell: UITableViewCell {
  
    @IBOutlet weak var brandTagView: TagListView!
    
    //MARK:- Variables
    var delegate : reloadBrandCellDelegate?
    var brandTapIndex : Int?
    var brandArr : [BrandsModel] = []
    
    //MARK:- Setup Brand Cell Data
    func setupBrandData(seletdBrand : [BrandsModel] = []) {
        if seletdBrand.count != 0 {
            var brandNames : [String] = []
            seletdBrand.forEach { (brand) in
                let brandname = brand.brand_name
                brandNames.append(brandname ?? "")
            }
            brandArr = seletdBrand
            brandTagView.addTags(brandNames)
        }
    }
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        brandTagView.delegate = self
        //brandTagView.delegate = self
        //brandTagView.addTags(seletedBrandTag)
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

//MARK:- TagViewList Delegate Method

extension BrandListViewCell : TagListViewDelegate {
    func tagRemoveButtonPressed(_ title: String, tagView: TagView, sender: TagListView) {
        let index = brandTagView.tagViews.firstIndex(of: tagView)
        brandArr.remove(at: index ?? 0)
        delegate?.seletedBrandItems(brands: brandArr, tapIndex: brandTapIndex)
        sender.removeTagView(tagView)
        
    }
}
