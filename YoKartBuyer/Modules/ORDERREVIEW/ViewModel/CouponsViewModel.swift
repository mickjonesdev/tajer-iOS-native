//
//  CouponsViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/27/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation



protocol CouponsViewModelDelegate: AnyObject {
    func fetchCoupons(_viewModel: CouponsViewModel, didFetchCouponsListSucessfully message: String)
    func  fetchCoupons(_viewModel: CouponsViewModel, didGetError error: YKApiError)
}



class CouponsViewModel {
    
    
    //MARK:- Variabes
    
    weak var delegate: CouponsViewModelDelegate?
    var couponsDetails: CouponsModel?
    
    var couponsCellVms: [CouponsCellViewModel] = []
    
    lazy var controller: CouponsManager = {
        return CouponsManager(withDelegate: self)
    }()
    
    //MARK:- INIT
    
    init(withDelegate delegate: CouponsViewModelDelegate?) {
        self.delegate = delegate
    }
    
    func fetchCouponsList() {
        controller.fetchCouponsList()
    }
    
    
    func createCouponsCellVMs() {
        couponsDetails = controller.couponseDetailsModel
        couponsCellVms = couponsDetails?.couponsList?.map({ CouponsCellViewModel(couponsModel: $0, currency: couponsDetails?.currencySymbol)}) ?? []
        self.delegate?.fetchCoupons(_viewModel: self, didFetchCouponsListSucessfully: "")
    }
    
}

extension CouponsViewModel: CouponsManagerDelegate {
    func fetchCoupons(_manager: CouponsManager, didFetchCouponsListSucessfully message: String) {
       createCouponsCellVMs()
    }
    
    func fetchCoupons(_manager: CouponsManager, didGetError error: YKApiError) {
        self.delegate?.fetchCoupons(_viewModel: self, didGetError: error)
    }
    
    
}


class CouponsCellViewModel {
    let couponCode: String?
    let couponImage: String?
    var descriptionTxt: String?
    let currency: String?
    let expireDate: NSMutableAttributedString?
    var isCouponsSeletd: Bool
    
    init(couponsModel: Offers?, currency: String?) {
        self.couponCode = couponsModel?.coupon_code
        self.couponImage = couponsModel?.offerImage
        self.currency = currency
        self.isCouponsSeletd = couponsModel?.isCouponsSeletd ?? false
        
        if couponsModel?.coupon_end_date ==  "0000-00-00" {
            self.expireDate = ("app_expire_on".localized + " " + " " + "app_n_a").localized.toAttributedString()
        } else {
            let expiryDateStr: NSMutableAttributedString = "app_expire_on".localized.toAttributedString()
            let expiryEndDate: NSMutableAttributedString = (couponsModel?.coupon_end_date ?? "N/A").toAttributedString().addForgroundColor(.redThemeColor)
            let space = NSMutableAttributedString.init(string: " ")
            expiryDateStr.append(space)
            expiryDateStr.append(expiryEndDate)
            self.expireDate = expiryDateStr
        }
        
        if couponsModel?.coupon_discount_in_percent == "1" {
            let discount = couponsModel?.coupon_discount_value?.toFloat ?? 0.0
            let dicString = String(format:"%.f", discount) + "%"
            let descr = "Flat \(dicString) \("app_off".localized) upto \(currency ?? "$")\(couponsModel?.coupon_max_discount_value ?? "") on minium purchase of \(currency ?? "$") \(couponsModel?.coupon_min_order_value ?? "")."
            self.descriptionTxt = descr + "\n"  + (self.expireDate?.string ?? "")
           // self.descriptionTxt! += (self.descriptionTxt ?? "") + (self.expireDate ?? "")
        
        } else {
           let descr = "Flat \(currency ?? "$")\(couponsModel?.coupon_discount_value ?? "") \("app_off".localized) upto \(currency ?? "$")\(couponsModel?.coupon_max_discount_value ?? "") on minium purchase of \(currency ?? "$") \(couponsModel?.coupon_min_order_value ?? "")."
           self.descriptionTxt = descr + "\n" + (self.expireDate?.string ?? "")
         //  self.descriptionTxt! += (self.descriptionTxt ?? "") + (self.expireDate ?? "")
        }
        
    }
    
}


