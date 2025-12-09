//
//  PriceTVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 21/02/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit
import RangeSeekSlider
class PriceTVC: UITableViewCell {
    
    
    @IBOutlet weak var lblPriceRange: UILabel!
    @IBOutlet weak var resetBtn: UIButton!
    @IBOutlet weak var lblMinPrice: UILabel!
    @IBOutlet weak var lblMaxPrice: UILabel!
    @IBOutlet private weak var rangeSlider: RangeSeekSlider!
    
    @IBOutlet weak var lblReset: UILabel!
    var newFilters : ProductListingFilterModel!
    var appliedFilters: ProductListingFilterModel?
    var priceArrs : PriceArr?
    var currencySymbol: String?
   
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        lblPriceRange.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        lblMinPrice.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        lblMinPrice.text = "app_min_price".localized
        lblPriceRange.text = "app_price_range".localized
        
        lblReset.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        lblReset.text = "app_reset".localized
        lblMaxPrice.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        lblMaxPrice.text = "app_max_price".localized
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
     func _setRangeFilter(priceArr : PriceArr?){
        priceArrs = priceArr
        guard let minumPrice = priceArr?.minPrice  else{
            return
        }
        guard let maxPrice = priceArr?.maxPrice else{
            return
        }
        
        if newFilters?.minPriceRange == nil {
            newFilters?.minPriceRange = minumPrice
            newFilters?.maxPriceRange = maxPrice
        }
        let minPriceRange = newFilters?.minPriceRange ?? minumPrice
        let maxPriceRange = newFilters?.maxPriceRange ?? maxPrice
        
        newFilters?.minPriceRange = minPriceRange
        newFilters?.maxPriceRange = maxPriceRange
        rangeSlider.delegate = self
        // rangeSlider.minValue = CGFloat(minumPrice.toDouble! - 1.0)
        print("Min\(minumPrice.toDouble!)")
        let doubleValue = (minumPrice.toDouble ?? 0.0)
        let str = String(format:"%.f", doubleValue)
        rangeSlider.minValue = CGFloat(str.toDouble ?? 0.0)
        
        rangeSlider.maxValue = CGFloat(maxPrice.toDouble!)
        rangeSlider.selectedMaxValue = CGFloat((newFilters?.maxPriceRange?.toDouble) ?? maxPrice.toDouble ?? 0.0)
        
        rangeSlider.selectedMinValue = CGFloat((newFilters?.minPriceRange?.toDouble) ?? minumPrice.toDouble ?? 0.0) //Experiment
        
        //rangeSlider.selectedMinValue = CGFloat(appliedFilters?.minPriceRange ?? Int(minumPrice.toDouble!))
        rangeSlider.minDistance = 1.0
        rangeSlider.maxDistance =  CGFloat(maxPrice.toDouble!)
        rangeSlider.handleColor = UIColor.appThemeNavigationColor
         rangeSlider.handleDiameter = 20.0
        rangeSlider.selectedHandleDiameterMultiplier = 1.2
        rangeSlider.numberFormatter.numberStyle = .currency
        rangeSlider.numberFormatter.locale = Locale(identifier: "en_US")
        rangeSlider.colorBetweenHandles = UIColor.appThemeNavigationColor
        rangeSlider.numberFormatter.maximumFractionDigits = 2
        let Currency = currencySymbol
        rangeSlider.numberFormatter.positivePrefix = Currency
        rangeSlider.step = 1.0
        rangeSlider.layoutSubviews()
        rangeSlider.layoutIfNeeded()
    }
    
    
    private func _resetSlider() {
        //rangeSlider.removeFromSuperview()
        guard let minumPrice = priceArrs?.minPrice else{
            return
        }
        guard let maxPrice = priceArrs?.maxPrice else{
            return
        }
        
        newFilters?.minPriceRange = String(minumPrice.toDouble!)
        newFilters?.maxPriceRange = String(maxPrice.toDouble!)
//        let minPriceRange = newFilters?.minPriceRange ?? String(minumPrice.toDouble!)
//        let maxPriceRange = newFilters?.maxPriceRange ?? String(maxPrice.toDouble!)
//
//        newFilters?.minPriceRange = minPriceRange
//        newFilters?.maxPriceRange = maxPriceRange
        rangeSlider.delegate = self
        print("Min\(minumPrice.toDouble!)")
        let doubleValue = (minumPrice.toDouble ?? 0.0)
        let str = String(format:"%.f", doubleValue)
        rangeSlider.minValue = CGFloat(str.toDouble ?? 0.0)
        // rangeSlider.minValue = CGFloat(minumPrice.toDouble! - 1.0)
        rangeSlider.maxValue = CGFloat(maxPrice.toDouble!)
        
        
        rangeSlider.selectedMaxValue = CGFloat(Double(newFilters.maxPriceRange!) ?? maxPrice.toDouble ?? 0.0)
        rangeSlider.selectedMinValue = CGFloat((newFilters?.minPriceRange?.toDouble) ?? minumPrice.toDouble ?? 0.0)
        // rangeSlider.selectedMaxValue = CGFloat(newFilters?.maxPriceRange ?? String(maxPrice.toDouble!))
        
        // let rating = String(format:"%.f", Double((newFilters?.minPriceRange ?? "0.0")))
        
        // rangeSlider.selectedMinValue = CGFloat((rating.toInt)!) //Experiment
        
        //rangeSlider.selectedMinValue = CGFloat(newFilters?.minPriceRange ?? Int(minumPrice.toDouble!))
        rangeSlider.minDistance = 1.0
        rangeSlider.maxDistance =  CGFloat(maxPrice.toDouble!)
        rangeSlider.handleColor = UIColor.appThemeNavigationColor
        rangeSlider.handleDiameter = 20.0
        rangeSlider.selectedHandleDiameterMultiplier = 1.2
        rangeSlider.numberFormatter.numberStyle = .currency
        rangeSlider.colorBetweenHandles = UIColor.appThemeNavigationColor
        rangeSlider.numberFormatter.locale = Locale(identifier: "en_US")
        rangeSlider.numberFormatter.maximumFractionDigits = 2
        let Currency = currencySymbol
        rangeSlider.numberFormatter.positivePrefix = Currency
        rangeSlider.step = 1.0
        rangeSlider.layoutSubviews()
        rangeSlider.layoutIfNeeded()
        
    }
    
    @IBAction func actionReset(_ sender: Any) {
        
        _resetSlider()
        
    }
}

extension PriceTVC : RangeSeekSliderDelegate {
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        if slider === rangeSlider {
            let min = "\(minValue)"
            let max = "\(maxValue)"
            newFilters?.minPriceRange = min
            newFilters?.maxPriceRange = max
            print("Standard slider updated. Min Value: \(minValue) Max Value: \(maxValue)")
        }
    }
}
