//
//  PrivacyVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/13/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class PrivacyVC: UIViewController {
    @IBOutlet weak var privacyTxtview: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
         setupUI()
        // Do any additional setup after loading the view.
    }
    
    func setupUI(){
        self.navigationItem.title = "app_privacy_policy".localized
        privacyTxtview.text! = "Lorem ipsum dolor sit er elit lamet, consectetaur cillium adipisicing pecu, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum. Nam liber te conscient to factor tum poen legum odioque civiuda."
        privacyTxtview.layer.cornerRadius = 7
        privacyTxtview.layer.masksToBounds = true
        privacyTxtview.layer.borderColor = UIColor.lightGray.cgColor
        privacyTxtview.layer.borderWidth = 0.5
    }
  
}
