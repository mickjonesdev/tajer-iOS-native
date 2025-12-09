//
//  SendshopMessageVC.swift
//  YoKartBuyer
//
//  Created by Mac on 8/3/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class SendshopMessageVC: BaseVC {
    @IBOutlet weak var headerTxt: UILabel!
    @IBOutlet weak var fromMsgKey: UILabel!
    @IBOutlet weak var fromValueTxt: UILabel!
    @IBOutlet weak var toMsgeKeyTxt: UILabel!
    @IBOutlet weak var toMsgevalueTxt: UILabel!
    @IBOutlet weak var subjectTxt: UITextField!
    @IBOutlet weak var messageTxtview: UITextView!
    @IBOutlet weak var sendMsgeBtn: MSBButton!
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var withLoginView: UIView!
    @IBOutlet weak var alertView: UILabel!
    @IBOutlet weak var loginBtn: MSBButton!
    
    weak var scrolDelegate: ContainerScrollingDelegate?
    var shopID = Int()
    var shopName = ""
    var userName = ""
    var isHiddenHeader = false
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        headerTxt.font = UIFont.appFont(.NunitoSansRegular, size: 16.0)
        fromMsgKey.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        fromValueTxt.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        toMsgeKeyTxt.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        toMsgevalueTxt.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        alertView.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
        self.view.backgroundColor = .lightGrayColor
        NotificationCenter.default.addObserver(self, selector: #selector(self._refreshData), name: .YKUserSucessLogin, object: nil)
        _setupStaticDataUI()
        self.setupHeaderView()
        //navigationItem.title = "app_ask_questions".localized
        if UserDeafultData.loginToken != nil {
            withLoginView.isHidden = true
            _setupUI()
        } else {
            _withoutLoginUI()
        }
        
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        self.headerView.isHidden = isHiddenHeader
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_ask_questions")
    }
    
    
    @objc private func _refreshData() {
        if UserDeafultData.loginToken != nil {
            withLoginView.isHidden = true
            _setupUI()
        } else {
            _withoutLoginUI()
        }
    }
    
    
    private func _setupStaticDataUI() {
        headerTxt.text = "app_your_contact_information_will_not_be_shared_with_the_merchant".localized
        fromMsgKey.text = "app_from".localized + ":"
        toMsgeKeyTxt.text = "app_to".localized + ":"
        subjectTxt.placeholder = "app_subject".localized
        sendMsgeBtn.setTitle("app_caption_send_message".localized, for: .normal)
        sendMsgeBtn.backgroundColor = UIColor.buttonbagroundColor
        sendMsgeBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        sendMsgeBtn.titleLabel?.font = UIFont.appFont(.NunitoSansRegular, size: 17.0)
    }
    
    fileprivate func _withoutLoginUI() {
        withLoginView.isHidden = false
        alertView.text = "app_please_signin_for_more_options".localized
        loginBtn.setTitle("app_login".localized, for: .normal)
        loginBtn.backgroundColor = UIColor.buttonbagroundColor
        loginBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        loginBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
    }
    
    private func _clearDataAfterSucess() {
        messageTxtview.text = "app_write_your_message".localized
        messageTxtview.textColor = UIColor.lightGray
        subjectTxt.text = ""
    }
    
    @IBAction func loginBtnpress(_ sender: Any) {
        self.presentLoginPage()
    }
    
    private func _setupUI(){
        messageTxtview.layer.cornerRadius = 7
        messageTxtview.layer.masksToBounds = true
        messageTxtview.layer.borderColor = UIColor.lightGray.cgColor
        messageTxtview.layer.borderWidth = 0.5
        messageTxtview.text = "app_write_your_message".localized
        messageTxtview.textColor = UIColor.lightGray
        toMsgevalueTxt.text = shopName
        if UserDeafultData.loginToken == nil {
            fromValueTxt.text = ""
        } else {
            fromValueTxt.text = UserDeafultData.Username
        }
        
    }
    
    @IBAction func msgeBtnActn(_ sender: Any) {
        
        if UserDeafultData.loginToken == nil {
            self.showAlert(message: "app_please_signin_for_more_options".localized)
            return
        }
        
        if subjectTxt.isEmpty {
            self.showAlert(message: "app_please_enter_subject".localized)
            return
        }
        if messageTxtview.text == "app_write_your_message".localized {
            self.showAlert(message: "app_please_enter_message".localized)
            return
        }
        sendShopMsgeApi()
    }
    
}

extension  ShopprivacyPolicyVC : UIScrollViewDelegate {
    //    func scrollViewDidScroll(_ scrollView: UIScrollView) {
    //        self.scrolDelegate?.containerScrollViewDidScroll(scrollView)
    //    }
}


//MARK:- Textfield Delegates

extension SendshopMessageVC : UITextViewDelegate{
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == UIColor.lightGray {
            textView.text = nil
            textView.textColor = UIColor.black
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        
        if textView.text.isEmpty {
            textView.text = "write_your_message".localized
            textView.textColor = UIColor.lightGray
        }
    }
}


//MARK:- API MEthods

extension SendshopMessageVC {
    func sendShopMsgeApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.sendMessageShop(thread_subject : subjectTxt.text!,message_text : messageTxtview.text!,shop_id : shopID){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self._clearDataAfterSucess()
                    self.showAlert(message: message)
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
}
extension SendshopMessageVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
