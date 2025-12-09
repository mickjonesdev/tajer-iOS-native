//
//  AppConstant.swift
//  YoKartBuyer
//
//  Created by Mac on 6/5/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import UIKit


let kMessage = "kMessage"


//MARK:- BASE URLS

//YOKART PRE DEMO BASE URL
//let BASE_URL = "https://predemo.yokartv8.4livedemo.com"




//LIVE URL
//let BASE_URL = "https://v9.demo.yo-kart.com"
//YOKART CHECK URL
//let BASE_URL = "https://yokartv8.4livedemo.com"

//YOKART DEMO URL
//let BASE_URL = "https://satbir.yokartv8.4livedemo.com"

//let BASE_URL = "https://test.yokartv8.4livedemo.com"


// YOKART LIVE URL
let BASE_URL = "https://v9.demo.yo-kart.com"

//PATH
let PATH = "/app-api/2.0/"

//MAIN URL
let BASE_API_URL = BASE_URL + PATH 




//MARK:- Color Codes

extension UIColor {
    class var appThemeNavigationColor: UIColor {
        let themeColor = UserDeafultData.appThemeSetting?.primaryThemeColor ?? "323B36"
       return hexStringToUIColor(hex: themeColor)
    }
}

extension UIColor{
    class var buttonbagroundColor : UIColor {
        let buttonFontColor = UserDeafultData.appThemeSetting?.secondaryThemeColor ?? "323B36"
       return hexStringToUIColor(hex: buttonFontColor)
    }
}

extension UIColor{
    class var buttonTextColor : UIColor {
        let buttonFontColor = UserDeafultData.appThemeSetting?.secondaryInverseThemeColor ?? "FFFFF"
       return hexStringToUIColor(hex: buttonFontColor)
    }
}


extension UIColor{
    class var headerTextColor : UIColor {
        let buttonFontColor = UserDeafultData.appThemeSetting?.primaryInverseThemeColor ?? "FFFFF"
       return hexStringToUIColor(hex: buttonFontColor)
    }
}




extension UIColor {
    class var applightTextColor: UIColor {
        return hexStringToUIColor(hex: "E6E6E6")
    }
}

extension UIColor{
    class var userAunteticationPageColor : UIColor {
         return UIColor(red: 51/255, green: 51/255, blue: 51/255, alpha: 1.0)
    }
}



extension UIColor {
    class var baggroundColor : UIColor {
        return UIColor(red: 230/255, green: 230/255, blue: 230/255, alpha: 1.0)
    }
    
}


extension UIColor{
    class var redThemeColor : UIColor {
        return UIColor(red: 255/255, green: 57/255, blue: 57/255, alpha: 1.0)
    }
}

extension UIColor{
    class var greemTranstationColor : UIColor {
        return hexStringToUIColor(hex: "00BF20")
    }
}


extension UIColor {
    func isLight(threshold: Float = 0.5) -> Bool? {
        let originalCGColor = self.cgColor
        let RGBCGColor = originalCGColor.converted(to: CGColorSpaceCreateDeviceRGB(), intent: .defaultIntent, options: nil)
        guard let components = RGBCGColor?.components else {
            return nil
        }
        guard components.count >= 3 else {
            return nil
        }

        let brightness = Float(((components[0] * 299) + (components[1] * 587) + (components[2] * 114)) / 1000)
        return (brightness > threshold)
    }
}



//MARK:- Hex Color Extension

    func hexStringToUIColor (hex:String) -> UIColor {
        var cString:String = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        
        if (cString.hasPrefix("#")) {
            cString.remove(at: cString.startIndex)
        }
        
        if ((cString.count) != 6) {
            return UIColor.gray
        }
        
        var rgbValue:UInt32 = 0
        Scanner(string: cString).scanHexInt32(&rgbValue)
        
        return UIColor(
            red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
            green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
            blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
            alpha: CGFloat(1.0)
        )
    }

//MARK:- Find Current VC

var currentViewController: UIViewController? {
    get {
        if var topController = UIApplication.shared.keyWindow?.rootViewController {
            while let presentedViewController = topController.presentedViewController {
                topController = presentedViewController
            }
            return topController
        }
        
        return nil
    }
}





//MARK:- Instagram IDS

struct INSTAGRAM_IDS {
    
    static let INSTAGRAM_AUTHURL = "https://api.instagram.com/oauth/authorize/"
    static let INSTAGRAM_APIURl  = "https://api.instagram.com/v1/users/"
    static let INSTAGRAM_CLIENT_ID  = "e44b4245a7794296bc557128c6bd88b9"
    static let INSTAGRAM_CLIENTSERCRET = "4490437f182b48198320509caedaf13d"
    static let INSTAGRAM_REDIRECT_URI = "https://dev.yokartv8.4livedemo.com/guest-user/login-instagram"
    static let INSTAGRAM_ACCESS_TOKEN =  "access_token"
    static let INSTAGRAM_SCOPE = "basic"
    
}
