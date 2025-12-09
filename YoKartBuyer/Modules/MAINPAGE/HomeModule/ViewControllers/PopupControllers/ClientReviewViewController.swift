//
//  ClientReviewViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 12/23/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class ClientReviewViewController: UIViewController, UIGestureRecognizerDelegate {
    
    //MARK:- IBOutlets
    @IBOutlet private weak var mainView: UIView!
    @IBOutlet private weak var containerView: MSBView!
    @IBOutlet private weak var containerViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet private weak var userImage: MSBImageView!
    @IBOutlet private weak var usernameLbl: UILabel!
    @IBOutlet private weak var reviewlbl: UILabel!
   
    //MARK:- Variables
    var clientReviewVm: TestimonialsCellViewModel?

    override func viewDidLoad() {
        super.viewDidLoad()
        _addTapgesture()
        _setupUI()

    }
    
    private func _addTapgesture() {
        let tapGesture : UITapGestureRecognizer = UITapGestureRecognizer.init(target: self, action:
            #selector(dismissView(tapGesture:)))
        tapGesture.delegate = self
        tapGesture.numberOfTapsRequired = 1
        mainView.isUserInteractionEnabled = true
       // containerView.isUserInteractionEnabled = true
        mainView.addGestureRecognizer(tapGesture)
        //containerView.addGestureRecognizer(tapGesture)
    }
    
    private func _setupUI() {
        reviewlbl.attributedText = clientReviewVm?.reviewTxt
        if let url = URL(string: clientReviewVm?.userImage ?? "") {
            userImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        usernameLbl.attributedText = clientReviewVm?.userName
        
        // let reviewFont = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        // let width = self.view.frame.size.width - 60
        // let reviewLblHeight = heightForLabel(text: clientReviewVm?.reviewTxt ?? "", font: reviewFont!, width: width)
        // let constant = reviewLblHeight + 130.0
        
        // let viewHeight = self.view.frame.size.height - 100
        
        // if constant > viewHeight {
        //     containerViewHeightAnchor.constant = viewHeight
        // } else {
        //     containerViewHeightAnchor.constant = constant
        // }
        view.layoutIfNeeded()
    }
    
    @objc func dismissView(tapGesture:UITapGestureRecognizer){
        self.dismiss(animated: true, completion: nil)
    }
    
    func heightForLabel(text:String, font:UIFont, width:CGFloat) -> CGFloat{
           let label:UILabel = UILabel(frame: CGRect(x: 0, y: 0, width: width, height: CGFloat.greatestFiniteMagnitude))
           label.numberOfLines = 0
           label.lineBreakMode = NSLineBreakMode.byWordWrapping
           label.font = font
           label.text = text

           label.sizeToFit()
           return label.frame.height
       }



}
