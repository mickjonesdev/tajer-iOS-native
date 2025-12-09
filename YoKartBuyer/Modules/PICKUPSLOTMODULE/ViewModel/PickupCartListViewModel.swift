//
//  PickupCartListViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 10/22/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//
import Foundation

protocol PickupCartListViewModelDelegate: AnyObject {
    func pickupSummery(_viewModel:PickupCartListViewModel, didGetPickupCartListSucessfully message: String)
    func pickupSummery(_viewModel:PickupCartListViewModel, didGetError error: YKApiError)
    func pickupSummary(_viewModel:PickupCartListViewModel, didPickupCheckoutSucessfully message: String)
}


class PickupCartListViewModel {
    
    //MARK:- Variables
    weak var delegate: PickupCartListViewModelDelegate?
    var pickupSectionVM: [MainPickupSectionVM] = []
    
    lazy var controller: PickupCartListManager = {
        let manager = PickupCartListManager(withDelegate: self)
        return manager
    }()
    
   
    //MARK:- INIT
    init(withDelegate delegate: PickupCartListViewModelDelegate) {
        self.delegate = delegate
    }
    
    func fetchpickupCartSummary(fulfilmentType: Int,conditionType:String,condition:[String:String]) {
        Utils.showLoading()
        controller.fetchPickupSummaryCartList(fulfilmentType: fulfilmentType, conditionType: conditionType, condition: condition)
    }
    
    func pickupCheckout(pickupSlot: JSONDictionary) {
        Utils.showLoading()
        controller.pickupCheckout(pickupSlot: pickupSlot)
    }
    
    func createCellViewModels(message: String) {
        if let productsItems = controller.pickupSummaryDetails?.productItems, productsItems.count != 0 {
             let priceSectionVM = PickupCartPriceSummarySectionsViewModel(priceDetails: controller.pickupSummaryDetails?.priceDetail ?? [])
            let productSectionVM = productsItems.map({ PickupSummarySectionViewModels(shopName: $0.title, pickupAddress: $0.pickup_addresses ?? [], products: $0.products ?? [], pickupBy: $0.pickup_by)})
            
            let pickupPriceSectionVM = MainPickupSectionVM(cartpriceVM: priceSectionVM)
            let pickupProductSectionVM = MainPickupSectionVM(productsVM: productSectionVM)
            
            pickupSectionVM.append(pickupProductSectionVM)
            pickupSectionVM.append(pickupPriceSectionVM)
        }
         self.delegate?.pickupSummery(_viewModel: self, didGetPickupCartListSucessfully: message)
    }
}


//MARK:- Manager Class Delegate Methods

extension PickupCartListViewModel: PickupCartListManagerDelegate {
    func pickupSummary(_manager: PickupCartListManager, didPickupCheckoutSucessfully message: String) {
        self.delegate?.pickupSummary(_viewModel: self, didPickupCheckoutSucessfully: message)
    }
    
    func pickupSummery(_manager: PickupCartListManager, didGetPickupCartListSucessfully message: String) {
        createCellViewModels(message: message)
       
    }
    
    func pickupSummery(_manager: PickupCartListManager, didGetError error: YKApiError) {
        self.delegate?.pickupSummery(_viewModel: self, didGetError: error)
    }
}


//MARK:- Cell View Models
 class MainPickupSectionVM {
    let type: ShippingSummarySections
    var productsVM:[PickupSummarySectionViewModels]?
    var cartpriceVM: PickupCartPriceSummarySectionsViewModel?
    
    init(productsVM:[PickupSummarySectionViewModels]?) {
        self.productsVM = productsVM
        self.type = .products
    }
    
    init(cartpriceVM: PickupCartPriceSummarySectionsViewModel?) {
        self.cartpriceVM = cartpriceVM
        self.type = .price
    }
}

class PickupSummarySectionViewModels {
    var shopName: String?
    var products: [ProductItemsCellVM]?
    var pickupAddress: [PickUpAddressCellViewModel]?
    var pickupBy: String?
    
    init(shopName: String?, pickupAddress: [PickUpAddressModel], products: [CartItemProductModel],pickupBy: String?) {
        self.shopName = shopName
        self.pickupBy = pickupBy
        self.pickupAddress = pickupAddress.map({
            return PickUpAddressCellViewModel(addressModel: $0)
        })
        self.products = products.map({
            return ProductItemsCellVM(productVM: $0)
        })
    }
}

class PickupCartPriceSummarySectionsViewModel {
    var priceDetails: [PriceDetail]?
    
    init(priceDetails: [PriceDetail]) {
        self.priceDetails = priceDetails
    }
}

class ProductItemsCellVM {
    var productImageUrl: URL?
    var selproductTitle: String?
    var options: String?
    var productVM: CartItemProductModel?
    var isSelected:Bool = false
    
     init(productVM: CartItemProductModel) {
        let options = productVM.options?.map({($0.option_name ?? "") + ":" + ($0.optionvalue_name ?? "")}).joined(separator: ",")
        self.productImageUrl  = URL(string: productVM.imageUrl ?? "")
        self.selproductTitle  = productVM.selprod_title
        self.options          = options
         self.productVM = productVM
    }
}


class PickUpAddressCellViewModel {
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
    var isTypeDigital: Bool?
    
    init(addressModel: PickUpAddressModel?) {
        self.addressType   = addressModel?.addr_title
        self.name = addressModel?.addr_name
        self.addressLine1 = addressModel?.addr_address1
        self.addressLine2 = addressModel?.addr_address2
        self.countryName = addressModel?.country_name
        self.stateName = addressModel?.state_name
        self.cityName = addressModel?.addr_city
        self.zipCode = addressModel?.addr_zip
        self.phoneNumber = addressModel?.addr_phone
        self.isSeletedAddress = addressModel?.isSeletedAddress
        self.timeSlot = addressModel?.timeSlot
        self.seletdDate = addressModel?.seletdDate
        self.seletdDate = addressModel?.timeSlotId
        self.addressId = addressModel?.addr_id
        self.pickupTime = addressModel?.time
        var addressTxt: String = ""
        
        if let addressLine1 = addressModel?.addr_address1?.emptyIsNIL {
            addressTxt += addressLine1 + ","
        }
        if let adddressLine2 = addressModel?.addr_address2?.emptyIsNIL {
            addressTxt += adddressLine2 + ","
        }
        if let city = addressModel?.addr_city {
            addressTxt += city + ","
        }
        if let state =  addressModel?.state_name,let country = addressModel?.country_name {
           // let zipCode = "app_zip".localized + ": " + zip
            addressTxt += state + "," + country + "\n"
        }
        
        if let zip = addressModel?.addr_zip?.emptyIsNIL {
              let zipCode = "app_zip".localized + ": " + zip
            addressTxt += zipCode + "\n\n"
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
