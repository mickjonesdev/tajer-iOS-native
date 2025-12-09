//
//  PickupOrderReviewCellViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/9/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


enum AddressType {
    case billingAddress
    case shippingAddress
    
    var type: String? {
        switch self {
            
        case .billingAddress:
            return "app_billing_details".localized
        case .shippingAddress:
            return "app_shipping_details".localized
        }
     }
}


enum OrderReviewSections {
    case products
    case shippingAddress
    case payment
    case priceDetailsList
}



class PickupOrderReviewCellViewModel {
    
    var products: [ProductItemSectionViewModel]?
    var shippingAddres: ShippingAddressCellViewModel?
    var payment: PaymentModuleCellViewModel?
    var priceDetails: [PriceDetailsCellViewModel]?
    var sectionType: OrderReviewSections
    
    init(products: [ProductItemSectionViewModel]) {
        self.products = products
        self.sectionType = .products
    }
    
    init(shippingAddres: ShippingAddressCellViewModel?) {
        self.shippingAddres = shippingAddres
        self.sectionType = .shippingAddress
    }
    
    init(payment: PaymentModuleCellViewModel?) {
        self.payment = payment
        self.sectionType = .payment
    }
    
    init(priceDetails: [PriceDetailsCellViewModel]? ) {
        self.priceDetails = priceDetails
        self.sectionType = .priceDetailsList
    }
    

}






class ProductItemSectionViewModel {
    
    let shopInfo: ProductShopInfo
    var cartProducts: [PickupCartOrederProductCellViewModel]
    var pickupInfo: ShippingAddressCellViewModel
    var pickupBy: String?
    var currency: String?
    
    init(model: PickupProductItems, currency: String?) {
        self.currency = currency
        self.shopInfo = ProductShopInfo(shopName: model.title, productCount: model.products?.count ?? 0)
        self.cartProducts = model.products?.map({ PickupCartOrederProductCellViewModel(productVM: $0)}) ?? []
        self.pickupInfo = ShippingAddressCellViewModel(addressModel: model.pickup_address)
    }
    
    
}

class ProductShopInfo {
    var shopName: String?
    var productCount: String?
    
    
    init(shopName: String?, productCount: Int) {
        self.shopName = shopName
        self.productCount = productCount.toString
    }
    
}

class PickupCartOrederProductCellViewModel {
    
    var productImage: URL?
    var sellProductPrice: String?
    var options: String?
    var title: String?
    var productVM:CartItemProductModel?
    init(productVM: CartItemProductModel) {
        let option = productVM.options?.map({($0.option_name ?? "") + ":" + ($0.optionvalue_name ?? "")}).joined(separator: ",")
        self.productImage  = URL(string: productVM.imageUrl ?? "")
        self.title  = productVM.selprod_title
        self.options          = option
        self.sellProductPrice = productVM.selprod_price
        self.productVM = productVM
    }
    
}

class PaymentModuleCellViewModel {
    
    var isUseWallet: String?
    var walletMoney: String?
    var walletMoneyToDisplay: String?
    var pluginModel: PaymentGatewaysViewModel?
    var cardModel: SavedCardListViewModel?
    
    init(walletMoney: String? = nil , isUseWallet: String? = nil, pluginModel: PaymentGatewaysViewModel? = nil, cardModel: SavedCardListViewModel? = nil, walletMoneyToDisplay: String? = nil) {
        self.isUseWallet = isUseWallet
        self.walletMoney = walletMoney
        self.pluginModel = pluginModel
        self.cardModel = cardModel
        self.walletMoneyToDisplay = walletMoneyToDisplay
    }
    
}


class PriceDetailsCellViewModel {
    var key: String?
    var value: String?
    
    init(model: PriceDetail?) {
        self.key = model?.key
        self.value = model?.value
    }
    
}

//SeletedPickupAddressModel

class ShippingAddressCellViewModel {
    var addressType:  String?
    var name:         String?
    var addressLine1: String?
    var addressLine2: String?
    var countryName:  String?
    var stateName:    String?
    var cityName:     String?
    var zipCode:      String?
    var phoneNumber:  String?
    var isSeletedAddress: Bool?
    var timeSlot:     String?
    var seletdDate:   String?
    var timeSlotId:   String?
    var fullAddress:  String?
    var addressId:    String?
    var pickupTime:   String?
    var isExandable:  Bool?
    
    init(addressModel: SeletedPickupAddressModel?) {
        self.addressType   = addressModel?.addr_title
        self.name = addressModel?.addr_name
        self.addressLine1 = addressModel?.addr_address1
        self.addressLine2 = addressModel?.addr_address2
        self.countryName = addressModel?.country_name
        self.stateName = addressModel?.state_name
        self.cityName = addressModel?.addr_city
        self.zipCode = addressModel?.addr_zip
        self.phoneNumber = addressModel?.addr_phone
        let timeSlot = "\(addressModel?.time_slot_from ?? "") - \(addressModel?.time_slot_to ?? "")"
        self.timeSlot = timeSlot
        self.seletdDate = addressModel?.time_slot_date
        self.addressId = addressModel?.addr_id
        self.pickupTime = timeSlot
        self.isExandable = addressModel?.isExpand
        
        var addressTxt: String = ""
        
        if let addressLine1 = addressModel?.addr_address1?.emptyIsNIL {
            addressTxt += addressLine1 + ","
        }
        if let adddressLine2 = addressModel?.addr_address2?.emptyIsNIL {
            addressTxt += adddressLine2 + ","
        }
        if let city = addressModel?.addr_city {
            addressTxt += city + "\n"
        }
        if let state =  addressModel?.state_name,let country = addressModel?.country_name, let zip = addressModel?.addr_zip {
            let zipCode = "app_zip".localized + ": " + zip
            addressTxt += state + "," + country + "," + zipCode + "\n"
        }
        
        if let phone = addressModel?.addr_phone?.emptyIsNIL, let code = addressModel?.addr_phone_dcode?.components(separatedBy: "-"), code.first?.emptyIsNIL != nil {
            addressTxt += "\(code.first ?? "")\(phone)"
        }else {
            if let phone = addressModel?.addr_phone?.emptyIsNIL {
                addressTxt += phone
            }
        }
        self.fullAddress = addressTxt
    }
}

