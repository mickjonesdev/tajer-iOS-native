//
//  ReauestDataVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 15/07/22.
//  Copyright © 2022 FatBit.com. All rights reserved.
//

import UIKit

class ReauestDataVC : BaseVC{
    
    
    //MARK:- IBOUTLET'S
    @IBOutlet private weak var txtViewMessage : UITextView!
    @IBOutlet private weak var customButtonContainerView : CustomButton!
    @IBOutlet weak var viewTextFieldFullNameContainer : UIView!
    @IBOutlet weak var viewTextFieldEmailContainer : UIView!
    @IBOutlet weak var txtViewAlertLbl: UILabel!
    @IBOutlet weak var lblTermsConditions : UILabel!
    @IBOutlet weak var lblHeading: UILabel!
    @IBOutlet weak var btnEnableTerms : UIButton!
    @IBOutlet weak var headerView: NavigationHeaderView!
    //MARK:- VARIABLES
    
    var urlstring = ""
    
    /// TEXTFIELDS
    lazy var txtFldFullName: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    lazy var txtFldEmail: YKFilledTextField = {
        return Utils.getMDCFilledTextField()
    }()
    
    ///  TEXTFIELD CONTROLLERS
    //        lazy var textFieldFullNameController: YKFilledTextFieldController = {
    //            return Utils.getAppTextFieldController(forTextField: txtFldFullName)
    //        }()
    //
    //        lazy var textFieldEmailController: YKFilledTextFieldController = {
    //            return Utils.getAppTextFieldController(forTextField: txtFldEmail)
    //        }()
    
    lazy var viewModel : RequestDataViewModel = {
        return RequestDataViewModel(withDelegate: self, delegate: self)
    }()
    
    let placeHolderText = "app_write_your_message".localized
    
    //MARK:- VIEW_LIFE_CYCLE
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_request_data")
    }
    
    
    //MARK:- GENERAL_METHOD'S
    
    func setupView() {
        
        //_setupNavigationUI()
        self.setupHeaderView()
        lblHeading.textColor = UIColor.userAunteticationPageColor
        lblHeading.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 14.0)
        lblHeading.text = "app_request_info".localized
        
        
        let contactAttributes = [NSAttributedString.Key.foregroundColor: UIColor.userAunteticationPageColor, NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 16.0)!]
        let linkAttributes = [NSAttributedString.Key.foregroundColor: UIColor.red, NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 16.0)!]
        
        let contactText = NSMutableAttributedString(string: "app_agree_Privacy".localized, attributes: contactAttributes)
        let string_to_color = NSMutableAttributedString(string: "app_click_here".localized, attributes: linkAttributes)
        
        string_to_color.append(NSMutableAttributedString(string: " ".localized, attributes: contactAttributes))
        string_to_color.append(contactText)
        
        lblTermsConditions.attributedText = string_to_color
        
        // ADD TEXTFIELD
        txtFldFullName.placeholder = RequestDataFields.fullname.title
        txtFldEmail.placeholder = RequestDataFields.email.title
        
        txtFldEmail.text = UserDeafultData.userEmail ?? ""
        txtFldFullName.text = UserDeafultData.Username ?? ""
        
        viewModel.setupModelData(value: UserDeafultData.Username ?? "", txtFieldType: .fullname)
        viewModel.setupModelData(value: UserDeafultData.userEmail ?? "", txtFieldType: .email)
        
        
        
        self.viewModel.viewTextFieldFullName.error = nil
        txtFldFullName.leadingAssistiveLabel.text = nil
        self.viewModel.viewTextFieldEmail.error = nil
        txtFldEmail.leadingAssistiveLabel.text = nil
        
        viewTextFieldFullNameContainer.backgroundColor = .baggroundColor
        viewTextFieldEmailContainer.backgroundColor = .baggroundColor
        
        _addTextField(txtFld: txtFldFullName, container: viewTextFieldFullNameContainer)
        _addTextField(txtFld: txtFldEmail, container: viewTextFieldEmailContainer)
        
        // SET UP CUSTOM BUTTON
        customButtonContainerView.btnPayAmount.setTitle("app_submit".localized, for: .normal)
        customButtonContainerView.btnPayAmount.addTarget(self, action: #selector(btnSubmitTapped), for: .touchUpInside)
        
        // SET UP TEXT VIEW
        txtViewMessage.text = RequestDataFields.message.title
        txtViewMessage.layer.borderWidth = 1.0
        txtViewMessage.layer.borderColor = UIColor.gray.cgColor
        txtViewMessage.backgroundColor = defaultBackgroundColor
        txtViewMessage.layer.cornerRadius = 10.0
        txtViewMessage.clipsToBounds = true
        txtViewMessage.layer.masksToBounds = true
        txtViewMessage.delegate = self
        txtViewMessage.text = placeHolderText
        txtViewMessage.textColor = UIColor.darkGray
        txtViewMessage.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        txtViewMessage.textContainerInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        
        view.backgroundColor = defaultBackgroundColor
        
        
    }
    
    private func _addTextField(txtFld: YKFilledTextField, container : UIView) {
        txtFld.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        txtFld.delegate = self
        //  txtFld.addTarget(self, action: #selector(self.textFieldDidChange(_:)), for: .editingChanged)
        
        container.addSubview(txtFld)
        txtFld.autoPinEdgesToSuperviewEdges()
    }
    
    private func _setupNavigationUI() {
        
        navigationItem.title = "app_request_data".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    func formDidGetError() {
        txtFldFullName.leadingAssistiveLabel.text = viewModel.viewTextFieldFullName.error?.localizedDescription
        txtFldEmail.leadingAssistiveLabel.text = viewModel.viewTextFieldEmail.error?.localizedDescription
        txtViewAlertLbl.text = viewModel.viewMessageTxtView.error?.localizedDescription
    }
    
    // MARK: - IBACTION'S
    @objc func btnBackAction(_ sender : Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @objc func btnSubmitTapped(_sender: UIButton) {
        print("Button submit tapped")
        if viewModel.tryValidateRequestDataForm() {
            viewModel.submitRequestDataForm()
        }
    }
    
    @IBAction func btnEnableAction(_ sender: UIButton) {
        if let url = self.handleLanguageCurrency(urlString: &urlstring, languageID: UserDeafultData.languageId, currencyID: UserDeafultData.currencyCode), UIApplication.shared.canOpenURL(url) {
            let storyboard = AppStoryboard.ShopReview.instance
            let socialLinkVC = storyboard.instantiateViewController(withIdentifier: "SocialLinkVC") as! SocialLinkVC
            socialLinkVC.urlString = url
            socialLinkVC.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(socialLinkVC, animated: true)
        }
        
    }
}
//MARK:- UITEXT_FIELD_DLEEGATE
extension ReauestDataVC: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case self.txtFldFullName:
            txtFldEmail.becomeFirstResponder()
        case self.txtFldEmail:
            txtViewMessage.becomeFirstResponder()
        default:
            textField.becomeFirstResponder()
        }
        return false
    }
    
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if let text = textField.text as NSString? {
            let txtAfterUpdate = text.replacingCharacters(in: range, with: string)
            switch textField {
            case self.txtFldFullName:
                self.viewModel.viewTextFieldFullName.error = nil
                self.txtFldFullName.leadingAssistiveLabel.text = nil
                viewModel.setupModelData(value: txtAfterUpdate, txtFieldType: .fullname)
                
            case self.txtFldEmail:
                self.viewModel.viewTextFieldEmail.error = nil
                self.txtFldEmail.leadingAssistiveLabel.text = nil
                viewModel.setupModelData(value: txtAfterUpdate, txtFieldType: .email)
            default: break
            }
        }
        
        return true
    }
}

//MARK:- UITEXT_VIEW_DELEGATE
extension ReauestDataVC : UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        txtViewAlertLbl.text = ""
        textView.layer.borderColor = appThreamColor.cgColor
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = appThreamColor
        }
    }
    
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        txtViewAlertLbl.text = ""
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = appThreamColor
            textView.layer.borderColor = appThreamColor.cgColor
        }
        viewModel.setupModelData(value: textView.text, txtFieldType: .message)
        //viewModel.txtMessage = textView.text
        return true
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        txtViewAlertLbl.text = ""
        textView.layer.borderColor = UIColor.gray.cgColor
        if textView.text.isEmpty {
            textView.text = placeHolderText
            textView.textColor = UIColor.darkGray
        }
    }
}

//MARK:- Contact Us ViewModel Delgate Methods

extension ReauestDataVC: RequestDataViewModelDelegate {
    func requestData(_ viewModel: RequestDataViewModel, didSentContactRequestSuccessfully message: String) {
        Utils.hideLoading()
        self.showToast(withMessage: message)
        self.navigationController?.popViewController(animated: true)
    }
    
    func requestData(_ viewModel: RequestDataViewModel, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription)
    }
}


extension ReauestDataVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
