//
//  ViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 6/3/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit



@IBDesignable class MSBTextField : UITextField{
    
    @IBInspectable var cornerRadius: CGFloat{
        get{
            return layer.cornerRadius
        }
        set{
            layer.cornerRadius = newValue
        }
        
    }
    
    @IBInspectable var borderWidth: CGFloat{
        get{
            return layer.borderWidth
        }
        set{
            layer.borderWidth = newValue
        }
    }
    
    @IBInspectable var borderColor: UIColor {
        get {
            return UIColor.init(cgColor: layer.borderColor!)
        }
        set {
            layer.borderColor = newValue.cgColor
        }
    }
    
    @IBInspectable var maskToBound: Bool {
        get {
            return layer.masksToBounds
        }
        set {
            layer.masksToBounds = newValue
        }
    }
    
}

extension UITextField{
    var isValidUserName: Bool {
        let RegEx = "^[a-zA-Z0-9_-]*$"
        let Test = NSPredicate(format:"SELF MATCHES %@", RegEx)
        return Test.evaluate(with: self.text)
    }
    
    var isEmpty: Bool {
        if self.text == nil || self.text == "" || self.text!.trimmingCharacters(in: .whitespaces) == "" {
            return true
        }
        return false
    }
    
    var isValidEmail: Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let emailTest = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailTest.evaluate(with: self.text!)
    }
    
    
    var isValidPhoneNo: Bool{
        if self.text!.count > 14{
            return true
        }
        return false
    }
    
    var isValidPassword: Bool{
        if self.text!.count < 7{
            let characterset = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789")
            if self.text!.rangeOfCharacter(from: characterset.inverted) != nil {
                return true
            }else{
                return false
            }
        }
        return false
    }
    
    func setInputViewDatePicker(target: Any, selector: Selector) {
        
        // Create a UIDatePicker object and assign to inputView
        let screenWidth = UIScreen.main.bounds.width
        let datePicker = UIDatePicker(frame: CGRect(x: 0, y: 0, width: screenWidth, height: 216))//1
        datePicker.datePickerMode = .date //2
        if #available(iOS 13.4, *) {
            datePicker.preferredDatePickerStyle = .wheels
        }
        self.inputView = datePicker //3
        
        // Create a toolbar and assign it to inputAccessoryView
        let toolBar = UIToolbar(frame: CGRect(x: 0.0, y: 0.0, width: screenWidth, height: 44.0)) //4
        let flexible = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil) //5
        let cancel = UIBarButtonItem(title: "Cancel", style: .plain, target: nil, action: #selector(tapCancel)) // 6
        let barButton = UIBarButtonItem(title: "Done", style: .plain, target: target, action: selector) //7
        toolBar.setItems([cancel, flexible, barButton], animated: false) //8
        self.inputAccessoryView = toolBar //9
    }
    
    @objc func tapCancel() {
        self.resignFirstResponder()
    }
    
    func setLeftPaddingPoints(_ amount:CGFloat){
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: self.frame.size.height))
        self.leftView = paddingView
        self.leftViewMode = .always
    }
    func setRightPaddingPoints(_ amount:CGFloat) {
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: self.frame.size.height))
        self.rightView = paddingView
        self.rightViewMode = .always
    }
    
    // MARK: Enable/Disable textfield longpress actions
    enum ResponderStandardEditActions {
        case cut, copy, paste, select, selectAll, delete
        case makeTextWritingDirectionLeftToRight, makeTextWritingDirectionRightToLeft
        case toggleBoldface, toggleItalics, toggleUnderline
        case increaseSize, decreaseSize

        var selector: Selector {
            switch self {
                case .cut:
                    return #selector(UIResponderStandardEditActions.cut)
                case .copy:
                    return #selector(UIResponderStandardEditActions.copy)
                case .paste:
                    return #selector(UIResponderStandardEditActions.paste)
                case .select:
                    return #selector(UIResponderStandardEditActions.select)
                case .selectAll:
                    return #selector(UIResponderStandardEditActions.selectAll)
                case .delete:
                    return #selector(UIResponderStandardEditActions.delete)
                case .makeTextWritingDirectionLeftToRight:
                    return #selector(UIResponderStandardEditActions.makeTextWritingDirectionLeftToRight)
                case .makeTextWritingDirectionRightToLeft:
                    return #selector(UIResponderStandardEditActions.makeTextWritingDirectionRightToLeft)
                case .toggleBoldface:
                    return #selector(UIResponderStandardEditActions.toggleBoldface)
                case .toggleItalics:
                    return #selector(UIResponderStandardEditActions.toggleItalics)
                case .toggleUnderline:
                    return #selector(UIResponderStandardEditActions.toggleUnderline)
                case .increaseSize:
                    return #selector(UIResponderStandardEditActions.increaseSize)
                case .decreaseSize:
                    return #selector(UIResponderStandardEditActions.decreaseSize)
            }
        }
    }

    static var editActions: [ResponderStandardEditActions: Bool]?
    static var filterEditActions: [ResponderStandardEditActions: Bool]?

        func setEditActions(only actions: [ResponderStandardEditActions]) {
            if UITextField.editActions == nil { UITextField.editActions = [:] }
            UITextField.filterEditActions = nil
            actions.forEach { UITextField.editActions?[$0] = true }
        }

        func addToCurrentEditActions(actions: [ResponderStandardEditActions]) {
            if UITextField.filterEditActions == nil { UITextField.filterEditActions = [:] }
            UITextField.editActions = nil
            actions.forEach { UITextField.filterEditActions?[$0] = true }
        }

        private func filterEditActions(actions: [ResponderStandardEditActions], allowed: Bool) {
            if UITextField.filterEditActions == nil { UITextField.filterEditActions = [:] }
            UITextField.editActions = nil
            actions.forEach { UITextField.filterEditActions?[$0] = allowed }
        }

        func filterEditActions(notAllowed: [ResponderStandardEditActions]) {
            filterEditActions(actions: notAllowed, allowed: false)
        }

    func resetEditActions() { UITextField.editActions = nil }

        open override func canPerformAction(_ action: Selector, withSender sender: Any?) -> Bool {
            if let actions = UITextField.editActions {
                for _action in actions where _action.key.selector == action { return _action.value }
                return false
            }

            if let actions = UITextField.filterEditActions {
                for _action in actions where _action.key.selector == action { return _action.value }
            }

            return super.canPerformAction(action, withSender: sender)
        }
}

extension UITextView {
    func addBottomBorderWithColor(color: UIColor, height: CGFloat) {
        let border = UIView()
        border.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        border.frame = CGRect(x: self.frame.origin.x,
                              y: self.frame.origin.y+self.frame.height-height, width: self.frame.width, height: height)
        border.backgroundColor = color
        self.superview!.insertSubview(border, aboveSubview: self)
    }
}
