//
//  FaQCategoryListCellViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/4/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


class FaQCategoryListCellViewModel {
    var categoryName: String?
    var categoryId: String?
    var count: String?
    
    init(model: FaqListCategories?) {
        self.categoryName = model?.faqcat_name
        self.categoryId = model?.faqcat_id
        self.count = model?.faq_count
    }
    
    
}
