//
//  YKAddressSearchManager.swift
//  YoKartBuyer
//
//  Created by Mac on 9/15/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation


class YKAddressSearchManager {
    
    var CountryDataArr: [LocationData] = []
    
    func getCountries(response: @escaping ResponseCallBack) {
        APIManager.getCountries(successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1", let responseDict = responseDict {
                self.countriesList(responseDict : responseDict)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
    func getStateList(countryID: String,response: @escaping ResponseCallBack) {
        APIManager.getStateList(countryID: countryID, successCallback: { (responseDict) in
            let success = responseDict?[APIKeys.kStatus].string
            let message = responseDict?[APIKeys.kMsg].string
            if success == "1",let responseDict = responseDict {
                self.countriesList(responseDict : responseDict)
                response(true, message, nil)
            }else{
                response(false, message, nil)
            }
        }) { (errorReason, error) in
            response(false, nil, APIManager.errorForNetworkErrorReason(errorReason: errorReason!))
        }
    }
    
    
    func countriesList(responseDict : ResponseJSON){
        let userData = responseDict["data"]
        
        if let addressesArrayData = try? userData["countries"].rawData() {
            do {
                CountryDataArr = try JSONDecoder().decode([LocationData].self, from: addressesArrayData)
            } catch let error {
                print("Error: Parsing Addresses error ", error)
            }
        }
        
        if let addressesArrayData = try? userData["states"].rawData() {
            do {
                CountryDataArr = try JSONDecoder().decode([LocationData].self, from: addressesArrayData)
            } catch let error {
                print("Error: Parsing Addresses error ", error)
            }
        }
        
        
    }

}
