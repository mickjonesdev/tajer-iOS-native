//
//  Dictionary+Extension.swift
//  YoKartBuyer
//
//  Created by Mac on 8/2/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation

extension Dictionary {
    
    /// An immutable version of update. Returns a new dictionary containing self's values and the key/value passed in.
    func updatedValue(_ value: Value, forKey key: Key) -> Dictionary<Key, Value> {
        var result = self
        result[key] = value
        return result
    }
    
    var nullsRemoved: [Key: Value] {
        let tup = filter { !($0.1 is NSNull) }
        return tup.reduce([Key: Value]()) { $0.updatedValue($1.value, forKey: $1.key) }
    }
    
    func stringFromHttpParameters() -> String {
        let parameterArray = self.map { (key, value) -> String in
            let percentEscapedKey = (key as! String).addingPercentEncoding(withAllowedCharacters: CharacterSet.urlQueryAllowed)
            let percentEscapedValue = (value as! String).addingPercentEncoding(withAllowedCharacters: CharacterSet.urlQueryAllowed)
            return "\(String(describing: percentEscapedKey))=\(String(describing: percentEscapedValue))"
        }
        return parameterArray.joined(separator: "&")
    }
    
    
    
    // Merges the dictionary with dictionaries passed.
    /// values of the keys that are already set
    ///
    /// - parameter dictionaries: A comma seperated list of dictionaries
    func merge<K, V>(_ dictionaries: Dictionary<K, V>...)-> Dictionary {
        var tempDict = self
        for dict in dictionaries {
            for (key, value) in dict {
                tempDict.updateValue(value as! Value, forKey: key as! Key)
            }
        }
        return tempDict
    }
}

extension Collection {
    
    /// Returns the element at the specified index if it is within bounds, otherwise nil.
    subscript (safe index: Index) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
    
}
