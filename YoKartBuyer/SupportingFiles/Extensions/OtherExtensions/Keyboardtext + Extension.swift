//
//  Keyboardtext + Extension.swift
//  YoKartBuyer
//
//  Created by Mac on 8/6/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

extension UITextField {

    func addCustomKeyBoardToobar(withReturnTitle returnTitle: String, returnSelector: Selector?, target: Any? = nil) {
        let flexBarButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: target, action: nil)
        let returnBarButton = UIBarButtonItem(title: returnTitle, style: UIBarButtonItem.Style.done, target: target, action: returnSelector)
        let keyboardToolbar = UIToolbar()
        keyboardToolbar.sizeToFit()
        keyboardToolbar.items = [flexBarButton, returnBarButton]
        keyboardToolbar.tintColor = .black
        self.inputAccessoryView = keyboardToolbar
    }
    
    func addPickerView(withDelegate delegate: UIPickerViewDelegate?, dataSource: UIPickerViewDataSource)-> UIPickerView {
        let pickerView = UIPickerView()
        pickerView.delegate = delegate
        pickerView.dataSource = dataSource
        self.inputView = pickerView
        self.inputAssistantItem.leadingBarButtonGroups.removeAll()
        self.inputAssistantItem.trailingBarButtonGroups.removeAll()
        return pickerView
    }

}

extension UITextView {

    func addCustomKeyBoardToobar(withReturnTitle returnTitle: String, returnSelector: Selector?) {
        let flexBarButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        let returnBarButton = UIBarButtonItem(title: returnTitle, style: UIBarButtonItem.Style.done, target: nil, action: returnSelector)
        let keyboardToolbar = UIToolbar()
        keyboardToolbar.tag = self.tag
        keyboardToolbar.sizeToFit()
        keyboardToolbar.items = [flexBarButton, returnBarButton]
        keyboardToolbar.tintColor = .black
        self.inputAccessoryView = keyboardToolbar
    }

}

