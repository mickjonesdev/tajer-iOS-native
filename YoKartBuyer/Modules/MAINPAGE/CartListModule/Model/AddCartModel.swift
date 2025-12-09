//
//  AddCartModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/16/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


class AddCartModel {
    
    var selproductId: String?
    var quanity: Int?
    var addonStr: String?
    var rowAction: Int?
    var wishListId: String?
    var favouriteId: String?
    
    func getparmas()-> [String:Any] {
        var dict = [String:Any]()
        dict["selprod_id"] = selproductId
        dict["quantity"] = quanity
        dict["addons"] = addonStr
        dict["rowAction"] = rowAction
        dict["uwlist_id"] = wishListId
        dict["ufp_id"] = favouriteId
        return dict
    }
    
    
}
