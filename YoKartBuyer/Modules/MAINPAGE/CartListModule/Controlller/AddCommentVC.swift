//
//  AddCommentVC.swift
//  YoKartBuyer
//
//  Created by SUMIT on 15/07/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class AddCommentVC: UIViewController {
    
    @IBOutlet weak var headerLbl: UILabel!
    @IBOutlet weak var commentTV: UITextView!
    @IBOutlet weak var cancelBtn: UIButton!
    @IBOutlet weak var addCommentBtn: UIButton!
    @IBOutlet weak var textViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var centerYConstraint: NSLayoutConstraint!
    @IBOutlet var mainView: UIView!
    
    //MARK: Variables
    var placeHolderText = "app_please_enter_other_info".localized
    let placeholderColor = UIColor.lightGray
    let normalTextColor = UIColor.black.withAlphaComponent(0.8)
    var idSelProd = ""
    var messagesDataDict : [String:String] = [:]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        customiseUI()
    }
    
    func animateView() {
        self.mainView.alpha = 0
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25, execute: {
            UIView.animate(withDuration: 0.5, delay: 0, usingSpringWithDamping: 1, initialSpringVelocity: 1, options: UIView.AnimationOptions.curveEaseIn, animations: {
                self.mainView.alpha = 0.6
                self.mainView.backgroundColor = .black
                self.view.layoutIfNeeded()
            }, completion: nil)
        })
    }
    
    @objc func dismissView() {
        self.mainView.alpha = 0
        self.dismiss(animated: true)
    }

    func customiseUI() {
        animateView()
        addCommentBtn.setAttributedTitle("app_add_comment".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14)!), for: .normal)
        cancelBtn.setAttributedTitle("app_cancel".localized.toAttributedString().addForgroundColor(UIColor.black.withAlphaComponent(0.7)).setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14)!), for: .normal)
        commentTV.isScrollEnabled = false
        commentTV.delegate = self
        headerLbl.attributedText = "app_label_comments".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 15)!).addForgroundColor(.black)
        commentTV.attributedText = placeHolderText.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14)!).addForgroundColor(.placeholderText)
        
        addCommentBtn.isEnabled = false
        addCommentBtn.alpha = 0.7
        messagesDataDict.enumerated().forEach { (index, element) in
            if element.key.contains(idSelProd) {
                let text = messagesDataDict["op_comments[\(idSelProd)]"] ?? ""
                addCommentBtn.isEnabled = true
                addCommentBtn.alpha = 1.0
                commentTV.attributedText = text.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14)!).addForgroundColor(.placeholderText)
                commentTV.textColor = normalTextColor
            }
        }
    }
    
    func setPlaceholder() {
        commentTV.text = placeHolderText
        commentTV.textColor = placeholderColor
    }
    
    @IBAction func cancelBtnAct(_ sender: UIButton) {
        dismissView()
    }
    
    @IBAction func addCommentBtnAct(_ sender: UIButton) {
        dismissView()
        if let message = commentTV.text{
            NotificationCenter.default.post(name: NSNotification.Name("updateMessage"), object: nil,userInfo: ["data":["message":message,"id":self.idSelProd]])
        }
    }
    
}

extension AddCommentVC: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = normalTextColor
        }
        centerYConstraint.constant = -100  // move view up by 100 pts
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        // Trim whitespace and new lines
        let trimmed = textView.text.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            setPlaceholder()
        }
        centerYConstraint.constant = 0  // move view up by 100 pts
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        }
    }
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        let currentText = textView.text ?? ""
        // attempt to read the range they are trying to change, or exit if we can't
        guard let stringRange = Range(range, in: currentText) else { return false }
        // add their new text to the existing text
        let updatedText = currentText.replacingCharacters(in: stringRange, with: text)
        // make sure the result is under 16 characters
        if  updatedText.count > 250 {
            let remaningCount =  updatedText.count - 250
            Utils.topViewController()?.showAlertMessage(title: "Your message is too long", message: "Please edit it down to \(remaningCount) characters")
        }
        return updatedText.count <= 250
    }
    
    
    func textViewDidChange(_ textView: UITextView) {
        let fixedWidth = textView.frame.size.width
        let newSize = textView.sizeThatFits(CGSize(width: fixedWidth, height: CGFloat.greatestFiniteMagnitude))
        
        let minHeight: CGFloat = 40      // Minimum height
        let maxHeight: CGFloat = 150     // Maximum height
        
        let clampedHeight = min(max(newSize.height, minHeight), maxHeight)
        
        textViewHeightConstraint.constant = clampedHeight
        textView.isScrollEnabled = newSize.height > maxHeight
        view.layoutIfNeeded()
        let trimmedText = textView.text.trimmingCharacters(in: .whitespacesAndNewlines)
        addCommentBtn.isEnabled = trimmedText.count >= 5
        addCommentBtn.alpha = trimmedText.count >= 5 ? 1.0 : 0.7
    }
}
