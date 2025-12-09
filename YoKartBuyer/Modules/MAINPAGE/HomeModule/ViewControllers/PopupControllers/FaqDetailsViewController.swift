//
//  FaqDetailsViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 12/23/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class FaqDetailsViewController: UIViewController,UIGestureRecognizerDelegate {
   
    //MARK:- IBOutlets
    @IBOutlet private weak var heightAnchor: NSLayoutConstraint!
    @IBOutlet private weak var categoryName: UILabel!
    @IBOutlet private weak var mainView: UIView!
    @IBOutlet weak var categoryDescTxtView: UITextView!
    
    
    //MARK:- Variables
    var faQDetailsVm: HomePageFaqsCellViewModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
         _setupView()
        _addTapgesture()
    }
    
    private func _addTapgesture() {
        let tapGesture : UITapGestureRecognizer = UITapGestureRecognizer.init(target: self, action:
            #selector(dismissView(tapGesture:)))
        tapGesture.delegate = self
        tapGesture.numberOfTapsRequired = 1
        mainView.isUserInteractionEnabled = true
        mainView.addGestureRecognizer(tapGesture)
    }
    
    @objc func dismissView(tapGesture:UITapGestureRecognizer){
        self.dismiss(animated: true, completion: nil)
    }
    
    
    private func _setupView() {
        categoryName.attributedText = faQDetailsVm?.faqTitle?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 15.0)!)
        categoryDescTxtView.attributedText = faQDetailsVm?.faqDesc
        categoryDescTxtView.isEditable = false
        
        var constant = categoryDescTxtView.contentSize.height + 100
        
        if constant > 500 {
            constant = 500
        }
        heightAnchor.constant = constant
        view.layoutIfNeeded()
    }
    
}
