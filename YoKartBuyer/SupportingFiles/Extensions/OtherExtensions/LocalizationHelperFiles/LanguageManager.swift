//
//  String+Localizable.swift
//  YoKartBuyer
//
//  Created by Mac on 7/18/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import RangeSeekSlider
import Cosmos


 let appleLanguagesKey = "AppleLanguages"

enum LocalLanguage: String {
    
    case english = "en"
    case arabic = "ar"
    
    var semantic: UISemanticContentAttribute {
        switch self {
        case .english:
            return .forceLeftToRight
        case .arabic:
            return .forceRightToLeft
        }
    }
    
    static var language: LocalLanguage {
        get {
            if let languageCode = UserDefaults.standard.string(forKey: appleLanguagesKey),
                let language = LocalLanguage(rawValue: languageCode) {
                return language
            } else {
                let preferredLanguage = NSLocale.preferredLanguages[0] as String
                let index = preferredLanguage.index(
                    preferredLanguage.startIndex,
                    offsetBy: 2
                )
                guard let localization = LocalLanguage(
                    rawValue: String(preferredLanguage[..<index]) //preferredLanguage.substring(to: index)
                    ) else {
                        return LocalLanguage.english
                }
                
                return localization
            }
        } set {
             print(language)
              guard language != newValue else {
              return
            }
            
            //change language in the app
            //the language will be changed after restart
            UserDefaults.standard.set([newValue.rawValue], forKey: appleLanguagesKey)
            UserDefaults.standard.synchronize()
            
            //Changes semantic to all views
            //this hack needs in case of languages with different semantics: leftToRight(en/uk) & rightToLeft(ar)
            UIView.appearance().semanticContentAttribute = newValue.semantic
            UINavigationBar.appearance().semanticContentAttribute = newValue.semantic
            UITextField.appearance().semanticContentAttribute = newValue.semantic
            UITextView.appearance().semanticContentAttribute = newValue.semantic
            UITableView.appearance().semanticContentAttribute = newValue.semantic
            CosmosView.appearance().semanticContentAttribute = newValue.semantic
            RangeSeekSlider.appearance().semanticContentAttribute = newValue.semantic
            UILabel.appearance().semanticContentAttribute = newValue.semantic
            UISearchBar.appearance().semanticContentAttribute = newValue.semantic
            UIImageView.appearance().semanticContentAttribute = newValue.semantic
                        
            // allowing the customer to change the language / region
            Locale.updateLanguage(code: newValue.rawValue)
            
            //initialize the app from scratch
            //show initial view controller
            //so it seems like the is restarted
            //NOTE: do not localize storboards
            //After the app restart all labels/images will be set
            //see extension String below
            (UIApplication.shared.delegate as? AppDelegate)?.setMainRootView()
            
            
        }
    }
}

extension String {

//    var localized: String {
//        return Bundle.localizedBundle.localizedString(forKey: self, value: nil, table: nil)
//    }

    var localizedImage: UIImage? {
        return localizedImage()
            ?? localizedImage(type: ".png")
            ?? localizedImage(type: ".jpg")
            ?? localizedImage(type: ".jpeg")
            ?? UIImage(named: self)
    }

    private func localizedImage(type: String = "") -> UIImage? {
        guard let imagePath = Bundle.localizedBundle.path(forResource: self, ofType: type) else {
            return nil
        }
        return UIImage(contentsOfFile: imagePath)
    }
}

extension Bundle {
    //Here magic happens
    //when you localize resources: for instance Localizable.strings, images
    //it creates different bundles
    //we take appropriate bundle according to language
    static var localizedBundle: Bundle {
        let languageCode = LocalLanguage.language.rawValue
        guard let path = Bundle.main.path(forResource: languageCode, ofType: "lproj") else {
            return Bundle.main
        }
        return Bundle(path: path)!
    }
}
