//
//  CategoryListViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/10/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import TagListView

//MARK:- Protocol Delgate
protocol reloadCategoryCellDelegate {
    func seletedCategoryItems(category : [SelectedItemsModel],tapIndex : Int?)
}


class CategoryListViewCell: UITableViewCell {
  @IBOutlet weak var categoryTagView: TagListView!
    
    //MARK:- Variable
    
    var delegate : reloadCategoryCellDelegate?
    var tapIndex : Int?
   
    
    override func awakeFromNib() {
        super.awakeFromNib()
        //categoryTagView.addTags(seletedCategoryTag)
        categoryTagView.delegate = self
        // Initialization code
    }
}


//MARK:- TagViewList Delegate Method

extension CategoryListViewCell : TagListViewDelegate {
  func tagRemoveButtonPressed(_ title: String, tagView: TagView, sender: TagListView) {
        print("hello")
        delegate?.seletedCategoryItems(category: [], tapIndex: tapIndex)
         sender.removeTagView(tagView)
        
   }
   
}
