//
//  DeviceType.swift
//  YoKartBuyer
//
//  Created by Mac on 8/28/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

struct Device {
    static let IS_IPAD = UIDevice.current.userInterfaceIdiom == .pad
    static let IS_IPHONE = UIDevice.current.userInterfaceIdiom == .phone
}

extension UIDevice {
    
    enum DeviceTopDesign {
        case noNotch
        case notch
        case dynamicIsland
    }

    var topDesign: DeviceTopDesign {
        guard let window = UIApplication.shared.windows.first else {
            return .noNotch
        }

        let topInset = window.safeAreaInsets.top

        // Devices with Dynamic Island (e.g., iPhone 14 Pro, 15 Pro)
        if topInset >= 54 {
            return .dynamicIsland
        }
        // Devices with regular notch (e.g., iPhone X - 13)
        else if topInset >= 20 {
            return .notch
        }

        // No notch (e.g., iPhone SE, older iPads)
        return .noNotch
    }
}
