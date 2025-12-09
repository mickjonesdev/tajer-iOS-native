import Foundation
import UIKit
import MaterialComponents
import PureLayout

typealias YKFilledTextField = MDCFilledTextField

class Utils {
    
    static func getMDCFilledTextField()-> MDCFilledTextField {
        let textField = MDCFilledTextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.returnKeyType = .next
        textField.textContentType = .none
        textField.keyboardType = .default
        textField.autocapitalizationType = .none
        textField.backgroundColor = .clear
        textField.font = UIFont.appFont(.NunitoSansRegular, size: 15)
        textField.setFilledBackgroundColor(.clear, for: .normal)
        textField.setFilledBackgroundColor(.clear, for: .editing)
        textField.label.textColor = .appThemeNavigationColor
        textField.tintColor = .appThemeNavigationColor
        textField.setFloatingLabelColor(.appThemeNavigationColor, for: .editing)
        textField.setLeadingAssistiveLabelColor(.redThemeColor, for: .normal)
        textField.setLeadingAssistiveLabelColor(.redThemeColor, for: .editing)
        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
         //   textField.mdc_elevationDidChange() effectiveUserInterfaceLayoutDirection = UIUserInterfaceLayoutDirection.rightToLeft
        textField.semanticContentAttribute = .forceRightToLeft
        textField.textAlignment = .right
        } else {
            textField.textAlignment = .left
            textField.semanticContentAttribute = .forceLeftToRight
        }
        
        return textField
    }
    
    static func getAllTextFields(fromView view: UIView)-> [UITextField] {
        return view.subviews.compactMap { (view) -> [UITextField]? in
            if view is UITextField {
                return [(view as! UITextField)]
            } else {
                return getAllTextFields(fromView: view)
            }
            }.flatMap({$0})
    }
    
    static func encodeToDict<T>(_ value: T)-> [String: Any] where T : Encodable {
        do {
            let data = try JSONEncoder().encode(value)
            let dict = try JSONSerialization.jsonObject(with: data, options: .mutableContainers) as? [String: Any] ?? [:]
            return (dict.nullsRemoved)
        } catch let error {
            print(error)
            return [:]
        }
    }
    
    static func uniq<S : Sequence, T : Hashable>(source: S) -> [T] where S.Iterator.Element == T {
        var buffer = [T]()
        var added = Set<T>()
        for elem in source {
            if !added.contains(elem) {
                buffer.append(elem)
                added.insert(elem)
            }
        }
        return buffer
    }
    
    static func union<T>(_ values: [T]) -> [T] where T : Equatable {
        var uniqueCars = [T]()
        for value in values {
            if !uniqueCars.contains(value) {
                uniqueCars.append(value)
            }
        }
        return uniqueCars
    }
    
    static func minus<T>(newValues: [T], from: [T]) -> [T] where T : Equatable {
        var uniqueCars = [T]()
        for value in newValues {
            if !from.contains(value) {
                uniqueCars.append(value)
            }
        }
        return uniqueCars
        
    }
    
    static func topViewController(base: UIViewController? = {
        guard Thread.isMainThread else {
            var rootVC: UIViewController?
            DispatchQueue.main.async {
                rootVC = UIApplication.shared.connectedScenes
                    .compactMap { $0 as? UIWindowScene }
                    .flatMap { $0.windows }
                    .first { $0.isKeyWindow }?.rootViewController
            }
            return rootVC
        }

        return UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .first { $0.isKeyWindow }?.rootViewController
    }()) -> UIViewController? {
        guard let base = base else { return nil }

        if Thread.isMainThread {
            if let nav = base as? UINavigationController {
                return topViewController(base: nav.visibleViewController)
            }
            if let tab = base as? UITabBarController, let selected = tab.selectedViewController {
                return topViewController(base: selected)
            }
            if let presented = base.presentedViewController {
                return topViewController(base: presented)
            }
            return base
        } else {
            var nextBase: UIViewController?
            DispatchQueue.main.async {
                if let nav = base as? UINavigationController {
                    nextBase = nav.visibleViewController
                } else if let tab = base as? UITabBarController {
                    nextBase = tab.selectedViewController
                } else if let presented = base.presentedViewController {
                    nextBase = presented
                } else {
                    nextBase = base
                }
            }
            return topViewController(base: nextBase)
        }
    }
    
    //MARK:- EMPTY STATIC FUNC.
    static func addEmptyIndicationView(inView view : UIView,emptyMsgText : String = "No Data Found!") {
        let noDataView = NoDataView(frame: view.bounds)
        view.addSubview(noDataView)
        noDataView.emptyLabel.text = emptyMsgText
        
        view.layoutIfNeeded()
    }
    
    //MARK:- EMPTY STATIC FUNC With Image.
    static func addEmptyWithImageIndicationView(inView view : UIView,emptyMsgText : String = "No Data Found!",emptyImageView : UIImage? ,middleConstant : CGFloat) {
        let noDataView = NoDataView(frame: view.bounds)
        view.addSubview(noDataView)
        noDataView.emptyLabel.text = emptyMsgText
        noDataView.emptyView.image = emptyImageView
        noDataView.centerConstant.constant = middleConstant
        view.layoutIfNeeded()
    }
    
    
    static func addEmptyIndicatorViewConstant(inView view : UIView,emptyMsgeTxt : String , middleConstant : CGFloat) {
        let noDataView = NoDataView(frame: view.bounds)
        view.addSubview(noDataView)
        noDataView.center = view.center 
        noDataView.emptyLabel.text = emptyMsgeTxt
        noDataView.centerConstant.constant = middleConstant
    }
    
    static func removeEmptyIndicationView(inView view : UIView) {
        view.subviews.filter({$0 is NoDataView}).first?.removeFromSuperview()
    }
    
    
    //MARK:- Discount Calculation
    static var unsafeBottomHeight: CGFloat {
        if #available(iOS 11.0, *) {
            let window = UIApplication.shared.windows.first { $0.isKeyWindow }
            let bottomPadding = window?.safeAreaInsets.bottom ?? 0.0
            return bottomPadding
        } else {
            return 0
        }
    }
    
    static var unsafeTopHeight: CGFloat {
        if #available(iOS 11.0, *) {
            let window = UIApplication.shared.windows.first { $0.isKeyWindow }
            let topPadding = window?.safeAreaInsets.top ?? 0.0
            return topPadding
        } else {
            return 0
        }
    }
    
    static var appSmatic: UISemanticContentAttribute {
        return UserDeafultData.currentLanguage?.language_layout_direction.semantic ?? .forceLeftToRight
    }
    
    static func showListingLoading(forTargetVC viewController: UIViewController? = nil) {
        guard let targetVC = (viewController ?? Utils.topViewController()) else { return }
        if targetVC.view.subviews.map({ $0 is Loader }).contains(true) {
            return
        }
        let loader = Loader(forView: targetVC.view)
        loader.showListingLoading()
    }
    
    
    /**
     Remove loading view from current view controller to hide loading
     */
    static func hideListingLoading(forTargetVC viewController: UIViewController? = nil) {
        guard let targetVC = (viewController ?? Utils.topViewController()) else { return }
        for view in targetVC.view.subviews {
            if let view = view as? Loader {
                view.hideListingLoading()
                break
            }
        }
    }

    /**
     Add loading view to current view controller to show loading
     */
    static func showLoading(forTargetVC viewController: UIViewController? = nil) {
        guard let targetVC = (viewController ?? Utils.topViewController()) else { return }
        if targetVC.view.subviews.map({ $0 is Loader }).contains(true) {
            return
        }
        let loader = Loader(forView: targetVC.view)
        loader.showLoading()
    }
    
    /**
     Remove loading view from current view controller to hide loading
     */
    static func hideLoading(forTargetVC viewController: UIViewController? = nil) {
        guard let targetVC = (viewController ?? Utils.topViewController()) else { return }
        for view in targetVC.view.subviews {
            if let view = view as? Loader {
                view.hideLoading()
                break
            }
        }
    }
    
}


