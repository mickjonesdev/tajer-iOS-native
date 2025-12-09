//
//  OrderDetailSections.swift
//  YoKartBuyer
//
//  Created by Mac on 9/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

enum OrderDetailSections {
    case orderItem
    case orderCurrentStatus
    case orderStatusList
    case paymentMethod
    case shippingDetails
    case billingDetails
    case pickupOrderAddress
    case comments
    case priceDetails
    case orderReview
    case emailOrder
    
}

struct OrderSectionItemVM {
    var sectionType : OrderDetailSections
    var cellData: Any
}


