//
//  ViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 6/3/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

var isComingfromCartPage = Bool()

class MainPageVC: UIViewController {
    
    //MARK:- IBOutlets
    @IBOutlet weak var mainImageView: UIImageView!
    @IBOutlet weak var logoImage: UIImageView!
    @IBOutlet weak var signInBtn: MSBButton!
    @IBOutlet weak var signupBtn: MSBButton!
    @IBOutlet weak var skipNowBtn: UIButton!
    
    //MARK:- Variables
    var window: UIWindow?
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUI()
    }
    
    private func setUI(){
        signInBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        signupBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        skipNowBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        
        signInBtn.setTitle("app_login".localized, for: .normal)
        signupBtn.setTitle("app_signup".localized, for: .normal)
        skipNowBtn.setAttributedTitle("app_skip_for_now".localized.toAttributedString().addUnderline(), for: .normal)
        skipNowBtn.tintColor = UIColor.white
        skipNowBtn.setTitleColor(UIColor.white, for: .normal)
    }
    
    private func _setNaviagtionSematic() {
        if UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue {
            navigationController?.view.semanticContentAttribute = .forceRightToLeft
            navigationController?.navigationBar.semanticContentAttribute = .forceRightToLeft
            UITextView.appearance().semanticContentAttribute = .forceRightToLeft
            UITextField.appearance().semanticContentAttribute = .forceRightToLeft
            UISearchBar.appearance().semanticContentAttribute = .forceRightToLeft
            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .right

        } else {
            navigationController?.view.semanticContentAttribute = .forceLeftToRight
            navigationController?.navigationBar.semanticContentAttribute = .forceLeftToRight
            UITextView.appearance().semanticContentAttribute = .forceLeftToRight
             UITextField.appearance().semanticContentAttribute = .forceLeftToRight
            UISearchBar.appearance().semanticContentAttribute = .forceLeftToRight
            UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).textAlignment = .left
        }
        let langaugeCode: LocalLanguage = UserDeafultData.currentLanguage?.language_layout_direction.rawValue == YKLaguageDirection.rtl.rawValue ? .arabic : .english
       
        LocalLanguage.language = langaugeCode
        
        
    }
    
    //MARK:- Button Actions
   
    @IBAction func signInBtnActn(_ sender: Any) {
        
        let pulginModel = UserDeafultData.socialEnablePulgins
        if pulginModel?.googleLogin == "1" || pulginModel?.facebookLogin == "1" || pulginModel?.instagramLogin == "1"  {
            self.openSocialLoginVC()
        }else {
            if UserDeafultData.isLoginWithMobileEnable == "1" {
               openSocialLoginVC()
            } else {
                if let vc = self.navigationController?.hasViewController(ofKind: LoginVC.self) as? LoginVC {
                    self.navigationController?.popToViewController(vc, animated: true)
                }else {
                    self.openLoginVC(loginWithMobile: false)
                }
            }
        }
    }
   
    @IBAction func signupBtnActn(_ sender: Any) {
        self.openRegisterView(isNavigationBarHidden: false,isNavigatMain: true)
    }
   
    @IBAction func skipBtn(_ sender: Any) {
        UserDeafultData.isLoginSkipped = true
        self.dismiss(animated: true, completion: nil)
    }
}

//Language Change Support

extension MainPageVC {
    open override func awakeFromNib() {
        super.awakeFromNib()
        _setNaviagtionSematic()
    }
}



extension URL {
    func valueOf(_ queryParamaterName: String) -> String? {
        guard let url = URLComponents(string: self.absoluteString) else { return nil }
        return url.queryItems?.first(where: { $0.name == queryParamaterName })?.value
    }
}
