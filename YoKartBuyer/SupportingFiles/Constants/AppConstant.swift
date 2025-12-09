import Foundation
import UIKit


let kMessage = "kMessage"

//MARK:- BASE URLS

// let BASE_URL = "https://tajershops.com"
 let BASE_URL = "https://beta.tajershops.com"

//let BASE_URL = "https://tajer.yokart.4livedemo.com"

//let BASE_URL = "https://uat-tajer.yokart.4livedemo.com"
//https://tajer.yokart.4livedemo.com


//PATH
let PATH = "/app-api/3.1/"
let DASHBOARD_PATH = "/app-api/3.1/dashboard/"

//MAIN URL
let BASE_API_URL = BASE_URL + PATH
let BASE_API_URL_FOR_DASHBOARD = BASE_URL + DASHBOARD_PATH

let DownLoadURL = BASE_URL + "/dashboard/"

//MARK:- Set Fonts
enum DefaultFont : String {
    case NunitoSansLightItalic = "Montserrat-LightItalic"
    case NunitoSansBoldItalic = "Montserrat-BoldItalic"
    case NunitoSansExtraLight = "Montserrat-ExtraLight"
    case NunitoSansLight = "Montserrat-Light"
    case NunitoSansBlackItalic = "Montserrat-BlackItalic"
    case NunitoSansExtraBold = "Montserrat-ExtraBold"
    case NunitoSansRegular = "Montserrat-Regular"
    case NunitoSansSemiBoldItalic = "Montserrat-SemiBoldItalic"
    case NunitoSansItalic = "Montserrat-Italic"
    case NunitoSansBold = "Montserrat-Bold"
    case NunitoSansSemiBold = "Montserrat-SemiBold"
    case NunitoSansBlack = "Montserrat-Black"
    case NunitoSansExtraBoldItalic = "Montserrat-ExtraBoldItalic"
    case NunitoSansExtraLightItalic = "Montserrat-ExtraLightItalic"
    case NunitoSansMedium = "Montserrat-Medium"
}

extension UIFont {
    static func appFont(_ name: DefaultFont?, size : CGFloat?) -> UIFont? {
        if(Device.IS_IPHONE) {
            return UIFont.init(name: name?.rawValue ?? "", size: size ?? CGFloat())
        } else {
            return UIFont.init(name: name?.rawValue ?? "", size: (size ?? CGFloat()) + 1.5)
        }
    }
}

//MARK:- Color Codes

extension UIColor{
    
    class var lightGrayColor: UIColor {
       return hexStringToUIColor(hex: "EEEEEE")
       // return hexStringToUIColor(hex: "#FFFFFF")
    }
    class var homePageBackgroundColor: UIColor {
       //return hexStringToUIColor(hex: "#EEEEEE")
        return hexStringToUIColor(hex: "#FFFFFF")
    }
    class var healthBeautyMediumColor: UIColor {
        return hexStringToUIColor(hex: "#FBBECB")
    }
    class var healthBeautyLightColor: UIColor {
        return hexStringToUIColor(hex: "#FDCDD7")
    }
    class var healthBeautyDarkColor: UIColor {
        return hexStringToUIColor(hex: "#FEB3C2")
    }
    
    class var lightGrayDividerColor: UIColor {
       return hexStringToUIColor(hex: "F2F2F2")
    }
    class var textGray : UIColor {
       return hexStringToUIColor(hex: "#505050")
    }
    class var buttonbagroundColor : UIColor {
        let buttonFontColor = UserDeafultData.appThemeSetting?.secondaryThemeColor ?? "323B36"
       return hexStringToUIColor(hex: buttonFontColor)
    }
    class var deepOceanGrey : UIColor {
        return hexStringToUIColor(hex: "#676767")
    }
    class var headerBlackColor : UIColor {
        return hexStringToUIColor(hex: "#000000")
    }
    class var textBlackColor : UIColor {
        return hexStringToUIColor(hex: "#000000")
    }
    class var radioSelect : UIColor {
        return hexStringToUIColor(hex: "#000000")
    }
    class var optonsColorSelected : UIColor {
        return hexStringToUIColor(hex: "#000000")
    }
    class var optonsSizeSelected : UIColor {
        return hexStringToUIColor(hex: "#000000")
    }
    class var optonsSizeUnSelected : UIColor {
        return hexStringToUIColor(hex: "#FFFFFF")
    }
    class var radioUnSelect : UIColor {
        return UIColor.lightGray
    }
    class var sliderActiveColor : UIColor {
        return hexStringToUIColor(hex: "#000000")
    }
    class var sliderInActiveColor : UIColor {
        return hexStringToUIColor(hex: "#989898")
    }
    
    class var calenderBackgroundColor : UIColor {
        return hexStringToUIColor(hex: "#000000")
    }
    class var calenderSelectedDateColor : UIColor {
        return hexStringToUIColor(hex: "#0795E6")
    }
    
    
    class var dividerUnderlineColor : UIColor {
        return hexStringToUIColor(hex: "#878787")
    }
    class var textLightColor : UIColor {
        return hexStringToUIColor(hex: "#777777")
    }
    
    class var appThemeNavigationColor: UIColor {
        let themeColor = UserDeafultData.appThemeSetting?.primaryThemeColor ?? "323B36"
        return hexStringToUIColor(hex: themeColor)
    }
    
    class var buttonTextColor : UIColor {
//        let buttonFontColor = UserDeafultData.appThemeSetting?.secondaryInverseThemeColor ?? "FFFFF"
//        return hexStringToUIColor(hex: buttonFontColor)
        return hexStringToUIColor(hex: "#FFFFFF")
    }
    
    class var headerTextColor : UIColor {
//        let buttonFontColor = UserDeafultData.appThemeSetting?.primaryInverseThemeColor ?? "FFFFF"
//        return hexStringToUIColor(hex: buttonFontColor)
        
        return hexStringToUIColor(hex: "#FFFFFF")
    }
    
    class var containerViewBgColor : UIColor {
        let color =  "DDE6EB"
        return hexStringToUIColor(hex: color)
    }
    
    class var emptyViewBgColor : UIColor {
        let color =  "D7E2E6"
        return hexStringToUIColor(hex: color)
    }
    
    class var appBaggroundColor: UIColor {
        let color = "EBF2F5"
        return hexStringToUIColor(hex: color)
        
        //return hexStringToUIColor(hex: "#FFFFFF")
    }
    class var appShopColor: UIColor {
        let color = "f3f3f3"
        return hexStringToUIColor(hex: color)
        
        //return hexStringToUIColor(hex: "#FFFFFF")
    }
    
    
    class var lightTextColor: UIColor {
        return hexStringToUIColor(hex: "808080")
    }
    class var borderColorGray: UIColor {
        return hexStringToUIColor(hex: "DDDDDD")
    }
    
    class var redColor: UIColor {
        let color = "F13627"
        return hexStringToUIColor(hex: color)
    }
    
    class var offerCoponsBaggroundColor: UIColor {
        let color = "D4EAF2"
        return hexStringToUIColor(hex: color)
    }

    class var userAunteticationPageColor : UIColor {
        return UIColor(red: 51/255, green: 51/255, blue: 51/255, alpha: 1.0)
    }
    
    class var imageViewBackColor : UIColor {
        return UIColor(red:246/255, green: 246/255, blue: 246/255, alpha: 1.0)
    }
    
    class var applightTextColor: UIColor {
        return hexStringToUIColor(hex: "E6E6E6")
    }
    
    class var baggroundColor : UIColor {
        return UIColor(red: 235/255, green: 242/255, blue: 245/255, alpha: 1.0)
    }
    
    class var redThemeColor : UIColor {
        //return UIColor(red: 255/255, green: 57/255, blue: 57/255, alpha: 1.0)
        return hexStringToUIColor(hex: "#000000")
        
    }
    
    class var ratingBackgroundColor : UIColor {
        return hexStringToUIColor(hex: "#39B277")
    }
    
    class var greemTranstationColor : UIColor {
        return hexStringToUIColor(hex: "#40B336")
    }
    
    class var orangeRatingColor : UIColor {
        return hexStringToUIColor(hex: "#F5951C")
    }
    
    class var blackLight : UIColor {
        return hexStringToUIColor(hex: "#403F3F")
    }
    class var lightBlack : UIColor {
        return hexStringToUIColor(hex: "#333333")
    }
    
    class var readAllColor : UIColor {
        return hexStringToUIColor(hex: "0795E6")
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
    
    var rgbValue:UInt64 = 0
    Scanner(string: cString).scanHexInt64(&rgbValue)
    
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
        if var topController = UIApplication.shared.windows.first(where: {$0.isKeyWindow})?.rootViewController {
            while let presentedViewController = topController.presentedViewController {
                topController = presentedViewController
            }
            return topController
        }
        return nil
    }
}

struct PaymentConstant {
    static var paymentSuccess: String {
        return "custom/payment-success"
    }
    static var paymentFail: String {
        return "custom/payment-failed"
    }
    static var paymentCancel: String {
        return "custom/payment-cancel"
    }
    static var paymentError: String {
        return BASE_URL.appending("/")
    }
}

//MARK:- Instagram IDS

struct INSTAGRAM_IDS {
    
    static let INSTAGRAM_AUTHURL = "https://api.instagram.com/oauth/authorize/"
    static let INSTAGRAM_APIURl  = "https://api.instagram.com/v1/users/"
    static let INSTAGRAM_CLIENT_ID  = "246116737338326"
    static let INSTAGRAM_CLIENTSERCRET = "6b5bff975c6aef017e9a2f31627c942a"
    static let INSTAGRAM_REDIRECT_URI = "https://demo.yo-kart.com/public/instalogin.php"
    static let INSTAGRAM_ACCESS_TOKEN =  "access_token"
    static let INSTAGRAM_SCOPE = "user_profile"
}

var shopNameTxt = ""
