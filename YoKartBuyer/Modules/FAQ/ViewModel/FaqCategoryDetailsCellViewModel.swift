//
//  FaqCategoryDetailsCellViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/4/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


class FaqCategoryDetailsCellViewModel {
    
    var headerTitle: NSAttributedString?
    var description: NSAttributedString?
    var categoryDetails: FaQCategoryDetailsList?
    var isExpand: Bool
    
    init(model: FaQCategoryDetailsList?) {
        self.categoryDetails = model
        self.headerTitle = model?.faq_title?.toAttributedString()
        self.description = model?.faq_content?.toAttributedString()
        self.isExpand = model?.isExpand ?? false
    }
    
    
}
