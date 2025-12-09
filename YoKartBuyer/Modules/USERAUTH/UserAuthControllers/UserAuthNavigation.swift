//
//  UserAuthNavigation.swift
//  YoKartBuyer
//
//  Created by Mac on 1/4/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class UserAuthNavigation: UINavigationController {

    override func viewDidLoad() {
        super.viewDidLoad()
        _setNaviagtionSematic()

        // Do any additional setup after loading the view.
    }
    
    private func _setNaviagtionSematic() {
        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
            navigationController?.view.semanticContentAttribute = .forceRightToLeft
            navigationController?.navigationBar.semanticContentAttribute = .forceRightToLeft
            UIView.appearance().semanticContentAttribute = .forceRightToLeft
            UITextField.appearance().semanticContentAttribute = .forceRightToLeft
            UISearchBar.appearance().semanticContentAttribute = .forceRightToLeft
            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .right
            
        } else {
            navigationController?.view.semanticContentAttribute = .forceLeftToRight
            navigationController?.navigationBar.semanticContentAttribute = .forceLeftToRight
            UIView.appearance().semanticContentAttribute = .forceLeftToRight
            UITextField.appearance().semanticContentAttribute = .forceLeftToRight
            UISearchBar.appearance().semanticContentAttribute = .forceLeftToRight
            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .left
        }
        let langaugeCode: LocalLanguage = UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue ? .arabic : .english
        
        DispatchQueue.main.async {
            LocalLanguage.language = langaugeCode
        }
    }

}
