//
//  ShareEarnVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/13/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class ShareEarnVC: BaseVC {
   
    
    @IBOutlet weak var shareEarnLbl: UILabel!
    @IBOutlet weak var navigationView: UIView!
    @IBOutlet weak var headerLbl: UILabel!
    @IBOutlet weak var upperconstantLbl: UILabel!
    @IBOutlet weak var lowerconstantLbl: UILabel!
    @IBOutlet weak var linkLbl: UILabel!
    @IBOutlet weak var copyBtn: MSBButton!
    @IBOutlet weak var shareBtn: MSBButton!
    @IBOutlet weak var linkTxt: UILabel!
    
    lazy private var viewModel = { return UserVM() }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        getShareUrl()
        setUpUI()
         self.navigationItem.title = "app_share_earn".localized
        // Do any additional setup after loading the view.
    }
    
    func setUpUI(){
        headerLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 18.0)
        upperconstantLbl.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        lowerconstantLbl.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        linkTxt.font = UIFont.appFont(.NunitoSansRegular, size: 17.0)
        self.linkLbl.textColor = UIColor.appThemeNavigationColor
        headerLbl.text = "app_want_more_offers_or_less".localized
        upperconstantLbl.text = "app_share_text1".localized
        lowerconstantLbl.text = "app_share_text2".localized
        copyBtn.setTitle("app_caption_copy".localized, for: .normal)
        copyBtn.setTitleColor(UIColor.buttonbagroundColor, for: .normal)
        copyBtn.backgroundColor = UIColor.buttonbagroundColor.withAlphaComponent(0.2)
        shareBtn.setTitle("app_caption_share".localized, for: .normal)
        shareBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        shareBtn.backgroundColor = UIColor.buttonbagroundColor
        shareEarnLbl.attributedText = "Share and Earn".localized.toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!)
     }
    
    @IBAction func backBtnPress(_ sender: UIButton) {
//        self.navigationController?.popViewController(animated: true)
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func copyBtnActn(_ sender: Any) {
        guard let reffrenceLink = linkLbl.text else {
            return
        }
        UIPasteboard.general.string = reffrenceLink
        self.view.makeToast("app_copied".localized, duration: 1.0, position: .bottom)
    }
    
  
    
    @IBAction func shareBtnActn(_ sender: Any) {
        let Applink = viewModel.ShareUrl
        let activityViewController = UIActivityViewController(activityItems: [Applink] , applicationActivities: nil)
        activityViewController.popoverPresentationController?.sourceView = self.view
        self.present(activityViewController, animated: true, completion: nil)
    }
   

}//

extension ShareEarnVC {
    func getShareUrl(){
         Utils.showLoading(forTargetVC: self)
         viewModel.shareEarnUrl{ (success, message, error) in
              Utils.hideLoading(forTargetVC: self)
                if error == nil{
                if success{
                  self.linkLbl.text = self.viewModel.ShareUrl
                } else {
                    self.showAlert(message: message, title: "", otherButtons: nil, cancelTitle: "app_Ok".localized, cancelAction: { (Action) in
                        self.navigationController?.popViewController(animated: true)
                    })
                 }
               } else {
                 if error?.code == -1009{
                }
               } }
              }
        }

          
