//
//  PlaceOrderViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/21/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

enum OrderDetailsType {
    case billingAddress
    case shippingAddress
    case products
    case priceListArray
}


protocol PlaceOrderViewModelDelegate: AnyObject {
    func fetchOrderDetails(_viewModel: PlaceOrderViewModel, didfetchOrderDetailSucessfully message: String)
    func fetchOrderDetails(_viewModel: PlaceOrderViewModel, didGetError error: YKApiError)
}


class PlaceOrderViewModel {
    
    //MARK:- Variables
    
    weak var delegate: PlaceOrderViewModelDelegate?
    
    var orderDetailsVm: ViewOrderData?
    var placeOrderCellVm: [PlaceOrderReviewCellViewModel] = []
    
    
    lazy var controller: PlaceOrderReviewManager = {
        return PlaceOrderReviewManager(withDelegate: self)
    }()
       
    
    //MARK:- INIT

    init(withDelegate delegate: PlaceOrderViewModelDelegate?) {
        self.delegate = delegate
    }
    
    
    //MARK:- Call Manager Class
    
    func fetchOrderReviewDetails(orderId: String) {
        Utils.showLoading()
        controller.fetchOrderDetails(orderId: orderId)
    }
    
    
    func createCellViewModels() {
        orderDetailsVm = controller.orderDetail
        
        let shippingAddress = orderDetailsVm?.orderDetail?.shippingAddress.map({ OrderDetailAddressCellViewModel(addressModel: $0)})
        let billingAdddress = orderDetailsVm?.orderDetail?.billingAddress.map({ OrderDetailAddressCellViewModel(addressModel: $0)})
        let products = orderDetailsVm?.childOrderDetail?.map({ OrderProductListingCellViewModel(productModel: $0) })
        
        let priceDetails = orderDetailsVm?.orderSummary
       
        
        let shippingVM = PlaceOrderReviewCellViewModel(shippingAddress: shippingAddress)
        let billingAddressVm = PlaceOrderReviewCellViewModel(billingAddress: billingAdddress)
        let productListVm = PlaceOrderReviewCellViewModel(productListing: products)
        let price = PlaceOrderReviewCellViewModel(priceDetails: priceDetails)
        
        placeOrderCellVm.append(billingAddressVm)
        
        if let productsArr = products{
            for item in productsArr{
                if item.productVm?.op_product_type == "1" {
                    if shippingVM.shippingAddress?.address?.oua_order_id != nil {
                        placeOrderCellVm.append(shippingVM)
                        break
                    }
                }
            }
        }
        
        placeOrderCellVm.append(productListVm)
        placeOrderCellVm.append(price)
        
        self.delegate?.fetchOrderDetails(_viewModel: self, didfetchOrderDetailSucessfully: "")
    }
}

class PlaceOrderReviewCellViewModel {
    
    let type: OrderDetailsType
    var shippingAddress: OrderDetailAddressCellViewModel?
    var billingAddress: OrderDetailAddressCellViewModel?
    var productListing: [OrderProductListingCellViewModel]?
    var priceDetails: [PriceDetail]?
    var headerTitle: String?
    
    
    init(shippingAddress: OrderDetailAddressCellViewModel?) {
        self.headerTitle = "app_shipping_address".localized
        self.type = .shippingAddress
        self.shippingAddress = shippingAddress
    }
    
    init(billingAddress: OrderDetailAddressCellViewModel?) {
        self.headerTitle = "app_billing_address".localized
        self.type = .billingAddress
        self.billingAddress = billingAddress
    }
    
    init(productListing: [OrderProductListingCellViewModel]?) {
        self.type = .products
        self.productListing = productListing
        self.headerTitle = "Products"
    }
    
    init(priceDetails: [PriceDetail]?) {
        self.priceDetails = priceDetails
        self.type = .priceListArray
    }
}

class OrderDetailAddressCellViewModel {
    
    let name: NSAttributedString?
    let fulladdress: NSAttributedString?
    var address: ShippingAddress?
    
    init(addressModel: ShippingAddress?) {
        self.address = addressModel
        var addressTxt: String = ""
        
        if let address1 =  addressModel?.oua_address1?.emptyIsNIL {
            addressTxt += address1 + "\n"
        }
        if let address2 =  addressModel?.oua_address2?.emptyIsNIL {
            addressTxt += address2 + "\n"
        }
        if let city =  addressModel?.oua_city, let state = addressModel?.oua_state, let country = addressModel?.oua_country {
            addressTxt += city + "," + state + "," + country + "\n"
        }
        if let zip =  addressModel?.oua_zip {
            addressTxt += zip + "\n"
        }
        if let phone = addressModel?.oua_phone?.emptyIsNIL, let code = addressModel?.oua_phone_dcode?.components(separatedBy: "-"), code.first?.emptyIsNIL != nil {
            addressTxt += "\n\(code.first ?? "")\(phone)"
        }else {
            if let phone = addressModel?.oua_phone?.emptyIsNIL {
                addressTxt += "\n\(phone)"
            }
        }
        self.fulladdress = addressTxt.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.textBlackColor)
        self.name = addressModel?.oua_name?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 11.0)!).addForgroundColor(.textBlackColor)
    }
}

class OrderProductListingCellViewModel {
    let productImage: String?
    let shopName: String?
    let productTitle: String?
    let options: String?
    let orderQuanity: String? //
    var productVm: ChildOrderDetail?
    
    init(productModel: ChildOrderDetail?) {
        self.productVm = productModel
        self.productImage = productModel?.product_image_url
        self.shopName = productModel?.op_shop_name
        self.productTitle = productModel?.selprod_title
        self.options = productModel?.op_selprod_options
        self.orderQuanity = "\("app_quantity".localized)\(productModel?.op_qty ?? "")"
    }
}

//MARK:- Manager Delegate Method
extension PlaceOrderViewModel: PlaceOrderReviewManagerDelegate {
    func fetchOrderDetails(_manager: PlaceOrderReviewManager, didfetchOrderDetailSucessfully message: String) {
       createCellViewModels()
    }
    
    func fetchOrderDetails(_manager: PlaceOrderReviewManager, didGetError error: YKApiError) {
        self.delegate?.fetchOrderDetails(_viewModel: self, didGetError: error)
    }
}
