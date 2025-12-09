//
//  Country.swift
//  CountryCodeInSwift3
//
//  Created by Cl-macmini-100 on 12/19/16.
//  Copyright © 2016 Suryakant. All rights reserved.
//

import Foundation
import UIKit

//open class Country {
//
//    // MARK:- Variable
//    open var countryCode: String
//
//    /// Name of the country
//    open var countryName: String
//    
//    /// - Returns: Dialing code for country instance with a `+` sign
//    open var dialingCode: String? {
//        guard let digitCountrycode = digitCountrycode else {
//            return nil
//        }
//        
//        return "+" + digitCountrycode
//    }
//    
//    /// - Returns: Digit country code without a `+` sign
//    open var digitCountrycode: String? {
//        return isoToDigitCountryCodeDictionary[countryCode]
//    }
//    
//    /// Image (Flag) of country
//    open var flag: UIImage? {
//        if image != nil {
//            return image
//        }
//        
//        #if SWIFT_PACKAGE
//            let bundle = Bundle.module
//        #else
//            let bundle = Bundle(for: Country.self)
//        #endif
//        
//        let flagImg = UIImage(named: imagePath, in: bundle, compatibleWith: nil)
//        image = flagImg
//        return image
//    }
//
//    var imagePath: String
//    private var image: UIImage?
//
//    // MARK: - Functions
//    public init(countryCode code: String) {
//        self.countryCode = code
//        countryName = mapCountryName(self.countryCode)
//        imagePath = "CountryPickerController.bundle/\(self.countryCode)"
//    }
//
//    func countryName(with locale: Locale) -> String {
//        guard let localisedCountryName = locale.localizedString(forRegionCode: self.countryCode) else {
//            let message = "Failed to localised country name for Country Code:- \(self.countryCode)"
//            fatalError(message)
//        }
//        return localisedCountryName
//    }
//
//    func countryName(withLocaleIdentifier localeIdentifier: String) -> String {
//        let locale = Locale(identifier: localeIdentifier)
//        return self.countryName(with: locale)
//    }
//}
//
//func mapCountryName(_ countryCode: String) -> String {
//    let locale = Locale(identifier: Locale.preferredLanguages.first!)
//    guard let localisedCountryName = locale.localizedString(forRegionCode: countryCode) else {
//        let message = "Failed to localised country name for Country Code:- \(countryCode)"
//        fatalError(message)
//    }
//    return localisedCountryName
//}
//
//extension Country: Equatable {
//    public static func == (lhs: Country, rhs: Country) -> Bool {
//        return (lhs.countryCode == rhs.countryCode && lhs.dialingCode == rhs.dialingCode)
//    }
//}
open class Country {

    // MARK:- Variable
    open var countryCode: String
    open var countryName: String

    // Return Dialing Code
    open var dialingCode: String? {
        guard let digitCountrycode = digitCountrycode else {
            return nil
        }
        
        return "+" + digitCountrycode
    }
    
    // Return Digit Country Code
    open var digitCountrycode: String? {
        return isoToDigitCountryCodeDictionary[countryCode]
    }
    
    // Return Flag Image
    open var flag: UIImage? {
        if image != nil {
            return image
        }
        
        #if SWIFT_PACKAGE
            let bundle = Bundle.module
        #else
            let bundle = Bundle(for: Country.self)
        #endif
        
        let flagImg = UIImage(named: imagePath, in: bundle, compatibleWith: nil)
        image = flagImg
        return image
    }

    var imagePath: String
    private var image: UIImage?

    // MARK: - Functions

    // Modified init to check and filter Israel (countryCode == "IL")
    public init(countryCode code: String) {
        // Exclude Israel during initialization
        if code == "IL" {
            self.countryCode = "IN" // Default to India or any other country
            self.countryName = "India"
            self.imagePath = "CountryPickerController.bundle/IN" // Default image path
        } else {
            if code == "+91" {
                self.countryCode = "IN"
            }
            else {
                self.countryCode = code
            }
            self.countryName = mapCountryName(self.countryCode)
            self.imagePath = "CountryPickerController.bundle/\(self.countryCode)"
        }
    }

    func countryName(with locale: Locale) -> String {
        guard let localisedCountryName = locale.localizedString(forRegionCode: self.countryCode) else {
            let message = "Failed to localised country name for Country Code:- \(self.countryCode)"
            fatalError(message)
        }
        return localisedCountryName
    }

    func countryName(withLocaleIdentifier localeIdentifier: String) -> String {
        let locale = Locale(identifier: localeIdentifier)
        return self.countryName(with: locale)
    }
}

// Utility function to get country name
func mapCountryName(_ countryCode: String) -> String {
    let locale = Locale(identifier: Locale.preferredLanguages.first!)
    guard let localisedCountryName = locale.localizedString(forRegionCode: countryCode) else {
        let message = "Failed to localised country name for Country Code:- \(countryCode)"
        fatalError(message)
    }
    return localisedCountryName
}

extension Country: Equatable {
    public static func == (lhs: Country, rhs: Country) -> Bool {
        return (lhs.countryCode == rhs.countryCode && lhs.dialingCode == rhs.dialingCode)
    }
}

