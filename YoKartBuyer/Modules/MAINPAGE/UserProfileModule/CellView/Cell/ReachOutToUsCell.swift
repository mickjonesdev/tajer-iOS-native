//
//  ReachOutToUsCell.swift
//  YoKartBuyer
//
//  Created by SUMIT on 02/05/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class ReachOutToUsCell: UITableViewCell {

    @IBOutlet weak var tandcBtn: UIButton!
    @IBOutlet weak var tajerAgreeBtn: UIButton!
    @IBOutlet weak var contactUsBtn: UIButton!
    @IBOutlet weak var faqBtn: UIButton!
    @IBOutlet weak var privacyPolicyBtn: UIButton!
    @IBOutlet weak var warrantPolicyBtn: UIButton!
    
    @IBOutlet weak var contactUsTitle: UIButton!
    @IBOutlet weak var tandcTitle: UIButton!
    @IBOutlet weak var warrantTitle: UIButton!
    @IBOutlet weak var privacyTitle: UIButton!
    @IBOutlet weak var allTajerTitle: UIButton!
    @IBOutlet weak var faqTitle: UIButton!
    
    lazy var userInfoViewModel: UserVM = {
        return UserVM()
    }()

    override func awakeFromNib() {
        super.awakeFromNib()
        contactUsTitle.setAttributedTitle("app_contact_us".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 10)!), for: .normal)
        tandcTitle.setAttributedTitle("app_term_condition".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 10)!), for: .normal)
        warrantTitle.setAttributedTitle("app_warranty_exchange".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 10)!), for: .normal)
        privacyTitle.setAttributedTitle("app_privacy_policy".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 10)!), for: .normal)
        allTajerTitle.setAttributedTitle("app_all_tajer_user_agreement".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 10)!), for: .normal)
        faqTitle.setAttributedTitle("app_Faqs".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 10)!), for: .normal)

        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func termConditionBtnAct(_ sender: UIButton) {
        var urlstring = ""
        if UserDeafultData.loginToken != nil {
            urlstring = userInfoViewModel.userInfoData.constantData?.termsAndConditionsLink ?? ""
        } else {
            urlstring = userInfoViewModel.aggrementUrl?.termsAndConditionsLink ?? ""
        }
        if let url = Utils.topViewController()?.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
            let storyboard = AppStoryboard.ShopReview.instance
            let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
            socialLinkVC.urlString = url
            socialLinkVC.comeFrom = true
            socialLinkVC.headerName = (tandcTitle.titleLabel?.text ?? "").replacingOccurrences(of: "\n", with: "")
            socialLinkVC.hidesBottomBarWhenPushed = true
            Utils.topViewController()?.navigationController?.pushViewController(socialLinkVC, animated: true)
        }

    }
    
    @IBAction func agreementBtnAct(_ sender: UIButton) {
        var urlstring = ""
        if UserDeafultData.loginToken != nil {
            urlstring = userInfoViewModel.userInfoData.constantData?.userAggrementLink ?? ""
        } else {
            urlstring = userInfoViewModel.aggrementUrl?.userAggrementLink ?? ""
        }
        if let url = Utils.topViewController()?.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
            let storyboard = AppStoryboard.ShopReview.instance
            let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
            socialLinkVC.urlString = url
            socialLinkVC.comeFrom = true
            socialLinkVC.headerName = (allTajerTitle.titleLabel?.text ?? "").replacingOccurrences(of: "\n", with: "")
            socialLinkVC.hidesBottomBarWhenPushed = true
            Utils.topViewController()?.navigationController?.pushViewController(socialLinkVC, animated: true)
        }

    }
    
    @IBAction func contactUsBtnAct(_ sender: UIButton) {
        let storyboard = AppStoryboard.ContactUs.instance
        let contactVC = storyboard.instantiateViewController(withIdentifier: "ContactUsViewController") as! ContactUsViewController
        contactVC.hidesBottomBarWhenPushed = true
        Utils.topViewController()?.navigationController?.pushViewController(contactVC, animated: true)
    }
    
    @IBAction func faqBtnAct(_ sender: UIButton) {
        let storyboard = AppStoryboard.FaQModule.instance
        let faQVC = storyboard.instantiateViewController(withIdentifier: "FaQViewController") as! FaQViewController
        faQVC.hidesBottomBarWhenPushed = true
        Utils.topViewController()?.navigationController?.pushViewController(faQVC, animated: true)

    }
    
    @IBAction func privacyPolicyBtnAct(_ sender: UIButton) {
        var urlstring = ""
        if UserDeafultData.loginToken != nil {
            urlstring = userInfoViewModel.userInfoData.constantData?.privacyPolicyLink ?? ""
        } else {
            urlstring = userInfoViewModel.aggrementUrl?.privacyPolicyLink ?? ""
        }
        if let url = Utils.topViewController()?.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
            let storyboard = AppStoryboard.ShopReview.instance
            let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
            socialLinkVC.urlString = url
            socialLinkVC.comeFrom = true
            socialLinkVC.headerName = (privacyTitle.titleLabel?.text ?? "").replacingOccurrences(of: "\n", with: "")
            socialLinkVC.hidesBottomBarWhenPushed = true
            Utils.topViewController()?.navigationController?.pushViewController(socialLinkVC, animated: true)
        }

    }
    
    @IBAction func warrantyPolicyBtnAct(_ sender: UIButton) {
        var urlstring = ""
        if UserDeafultData.loginToken != nil {
            urlstring = userInfoViewModel.userInfoData.constantData?.warrantyExchangeLink ?? ""
        } else {
            urlstring = userInfoViewModel.aggrementUrl?.warrantyExchangeLink ?? ""
        }
        if let url = Utils.topViewController()?.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
            let storyboard = AppStoryboard.ShopReview.instance
            let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
            socialLinkVC.urlString = url
            socialLinkVC.comeFrom = true
            socialLinkVC.headerName = (warrantTitle.titleLabel?.text ?? "").replacingOccurrences(of: "\n", with: "")
            socialLinkVC.hidesBottomBarWhenPushed = true
            Utils.topViewController()?.navigationController?.pushViewController(socialLinkVC, animated: true)
        }
    }
}
