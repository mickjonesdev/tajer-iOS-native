import Foundation
import CarbonKit
import UIKit

extension CarbonTabSwipeNavigation {
    
    func setCustomSegmentView(items: [String], targetView: UIView?, rootView: UIViewController, delegate : CarbonTabSwipeNavigationDelegate, txtNormalColor: UIColor = UIColor.black, textEmpty: String = "") {
        let carbonTabSwipeNavigation = CarbonTabSwipeNavigation(items: items, delegate: delegate)
        
        
        if textEmpty == "" {
            carbonTabSwipeNavigation.setIndicatorColor(UIColor.appThemeNavigationColor)
            carbonTabSwipeNavigation.setSelectedColor(UIColor.appThemeNavigationColor)
            carbonTabSwipeNavigation.toolbar.barTintColor = UIColor.white//UIColor(rgb: 0xF8823C)
            carbonTabSwipeNavigation.setTabBarHeight(CGFloat(100))
            carbonTabSwipeNavigation.setIndicatorHeight(CGFloat(3))
            carbonTabSwipeNavigation.setIndicatorColor(UIColor.appThemeNavigationColor)
            carbonTabSwipeNavigation.setSelectedColor(UIColor.appThemeNavigationColor)
            carbonTabSwipeNavigation.setNormalColor(UIColor.black, font: .boldSystemFont(ofSize: 14)) //txtNormalColor
        } else {
            carbonTabSwipeNavigation.setIndicatorColor(UIColor.clear)
            carbonTabSwipeNavigation.setSelectedColor(UIColor.clear)
            carbonTabSwipeNavigation.setTabBarHeight(CGFloat(0))
            carbonTabSwipeNavigation.setIndicatorHeight(CGFloat(0))
            carbonTabSwipeNavigation.setIndicatorColor(UIColor.clear)
            carbonTabSwipeNavigation.setSelectedColor(UIColor.clear)
            carbonTabSwipeNavigation.setNormalColor(UIColor.clear, font: .boldSystemFont(ofSize: 14)) //txtNormalColor
            //carbonTabSwipeNavigation.pagesScrollView?.isPagingEnabled = false
            //carbonTabSwipeNavigation.carbonTabSwipeScrollView.isPagingEnabled = false
        }
        
       
        let width = Int(UIScreen.main.bounds.size.width)/items.count
        
        for i in 0..<items.count {
            carbonTabSwipeNavigation.carbonSegmentedControl?.setWidth(CGFloat(width), forSegmentAt: i)
        }
        
        if let targetView = targetView {
            carbonTabSwipeNavigation.insert(intoRootViewController: rootView, andTargetView: targetView)
        } else {
            carbonTabSwipeNavigation.insert(intoRootViewController: rootView)
        }
    }
}

