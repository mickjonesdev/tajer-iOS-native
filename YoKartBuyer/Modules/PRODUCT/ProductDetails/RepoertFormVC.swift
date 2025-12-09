//
//  RepoertFormVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 08/01/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit
class RepoertFormVC: UIViewController {
    // MARK: - IBOUTLET'S Configuration
    @IBOutlet weak var repoertTiltleLbl: UILabel!
    @IBOutlet weak var crossView: UIView!
    @IBOutlet weak var saveBtn: UIButton!
    @IBOutlet weak var repoertTitleView: UIView!
    @IBOutlet weak var productNameView: UIView!
    @IBOutlet weak var nsLayoutforcommentTxtView: NSLayoutConstraint!
    @IBOutlet weak var reportTitleTextTop: UILabel!
    @IBOutlet weak var ReportCommentsTextView: UITextView!
    @IBOutlet weak var reportTitleTxtField: UITextField!
    @IBOutlet weak var repertTitleLabel: UILabel!
    @IBOutlet weak var productNameTextField: UITextField!
    @IBOutlet weak var mainView: UIView!
    
    var spreportSelprodid:String?
    var productName:String?
    let placeHolderText = "app_report_comments".localized
    private lazy var viewModel: PostVM = {
           return PostVM()
       }()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        repoertTiltleLbl.text = "app_report_form".localized
        reportTitleTxtField.placeholder = "app_report_title".localized
        mainView.layer.cornerRadius = 5
        crossView.layer.cornerRadius = crossView.frame.size.width / 2
        crossView.clipsToBounds = true
        crossView.backgroundColor = defaultBackgroundColor
        
        configureTextView(ReportCommentsTextView)
        nsLayoutforcommentTxtView.constant = 100
        saveBtn.layer.backgroundColor = UIColor.black.cgColor
        saveBtn.layer.cornerRadius = 5
        saveBtn.setTitleColor(.white, for: .normal)
       // saveBtn.setTitle("Save", for: .normal)
        saveBtn.setTitle("app_submit".localized, for: .normal)
        reportTitleTxtField.textColor = UIColor.lightGray
        productNameTextField.text = productName ?? ""
        productNameTextField.textColor = UIColor.lightGray
        
        aReportFormApi(selprod_name: productNameTextField.text ?? "", spreport_title: reportTitleTxtField.text ?? "", spreport_comments: ReportCommentsTextView.text ?? "", spreport_selprod_id: spreportSelprodid ?? "")
    }
    func aReportFormApi(selprod_name:String,spreport_title:String,spreport_comments:String,spreport_selprod_id:String){
        Utils.showLoading()
        viewModel.reportFrom(selprod_name: selprod_name, spreport_title: spreport_title, spreport_comments: spreport_comments, spreport_selprod_id:spreport_selprod_id ){ (success, message, error) in
            Utils.hideLoading()
            if error == nil{
                if success{
                    self.dismiss(animated: true, completion: nil)
                }else{
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
    // MARK: - UI Configuration
    /// Configures the appearance of a `UIView`
    private func configureView(_ view: UIView) {
        view.layer.cornerRadius = 5
        view.layer.borderWidth = 0.4
        view.layer.borderColor = UIColor.gray.cgColor
        view.backgroundColor = .white
    }
    
    /// Configures the appearance of a `UITextView`
    private func configureTextView(_ textView: UITextView) {
//        textView.layer.cornerRadius = 5
//        textView.layer.borderWidth = 1
//        textView.layer.borderColor = UIColor.gray.cgColor
//        textView.backgroundColor = .white
//        textView.delegate = self
        
        textView.text = ContactUsFields.message.title
        textView.layer.borderWidth = 1.0
        textView.layer.borderColor = UIColor.gray.cgColor
       // textView.backgroundColor = defaultBackgroundColor
        textView.layer.cornerRadius = 5.0
        textView.clipsToBounds = true
        textView.layer.masksToBounds = true
        textView.delegate = self
        textView.text = placeHolderText
        textView.textColor = UIColor.darkGray
        textView.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 15.0)
        textView.textContainerInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
    }
    
    @IBAction func didPressSaveBtn(_ sender: Any) {
        
        // Validation: Check if both report title and comments are filled
        guard let reportTitle = reportTitleTxtField.text, !reportTitle.isEmpty else {
            showAlert(message: "app_error_report_title".localized)
            return
        }
        
        guard let reportComments = ReportCommentsTextView.text, !reportComments.isEmpty else {
            showAlert(message: "app_error_report_comment".localized)
            return
        }
    
        // If validation passes, call the API
        aReportFormApi(selprod_name: productNameTextField.text ?? "", spreport_title: reportTitle, spreport_comments: reportComments, spreport_selprod_id: spreportSelprodid ?? "")
    }
    
    // Function to show an alert with a custom message
    func showAlert(message: String) {
        let alertController = UIAlertController(title: "", message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "app_Ok".localized, style: .default, handler: nil)
        alertController.addAction(okAction)
        self.present(alertController, animated: true, completion: nil)
    
}
@IBAction func didPressBackbtn(_ sender: Any) {
    dismiss(animated: true)
    
  }
}
// MARK: - UITextViewDelegate
extension RepoertFormVC: UITextViewDelegate {
    
    func textViewDidChange(_ textView: UITextView) {
        // Adjust textView height dynamically
        let size = textView.sizeThatFits(CGSize(width: textView.frame.width, height: CGFloat.greatestFiniteMagnitude))
        nsLayoutforcommentTxtView.constant = max(100, size.height)
        
        // Animate the layout change
        UIView.animate(withDuration: 0.2) {
            self.view.layoutIfNeeded()
        }
    }
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        textView.layer.borderColor = appThreamColor.cgColor
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = appThreamColor
        }
    }
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
       
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = appThreamColor
            textView.layer.borderColor = appThreamColor.cgColor
        }
        return true
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        textView.layer.borderColor = UIColor.gray.cgColor
        if textView.text.isEmpty {
            textView.text = placeHolderText
            textView.textColor = UIColor.darkGray
        }
    }
}
