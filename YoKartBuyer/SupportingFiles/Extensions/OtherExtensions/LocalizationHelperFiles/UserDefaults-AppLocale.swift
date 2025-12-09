//
//  UserDefaults-AppLocale.swift
//  YoKart
//
//  Created by User on 26/04/18.
//  Copyright © 2018 User. All rights reserved.
//

import Foundation

extension UserDefaults {
    private enum Key : String {
        case languageCode = "LanguageCode"
        case regionCode = "RegionCode"
        case isSingleVender = "isSingleVender"
    }
    
    static var languageCode: String? {
        get {
            let defs = UserDefaults.standard
            return defs.string(forKey: Key.languageCode.rawValue)
        }
        set(value) {
            let defs = UserDefaults.standard
            if let value = value {
                defs.set(value, forKey: Key.languageCode.rawValue)
                return
            }
            defs.removeObject(forKey: Key.languageCode.rawValue)
        }
    }
    
    static var regionCode: String? {
        get {
            let defs = UserDefaults.standard
            return defs.string(forKey: Key.regionCode.rawValue)
        }
        set(value) {
            let defs = UserDefaults.standard
            if let value = value {
                defs.set(value, forKey: Key.regionCode.rawValue)
                return
            }
            defs.removeObject(forKey: Key.regionCode.rawValue)
        }
    }
    static var isSingleVender: Bool? {
        get {
            return _get(valueForKey: .isSingleVender) as? Bool
        } set {
            _set(value: newValue, forKey: .isSingleVender)
        }
    }
    private static func _get(valueForKey key: Key)-> Any? {
        return UserDefaults.standard.value(forKey: key.rawValue)
    }
    private static func _set(value: Any?, forKey key: Key) {
        UserDefaults.standard.set(value, forKey: key.rawValue)
    }
}
