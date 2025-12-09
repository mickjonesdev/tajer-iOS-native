//
//  ReportShopViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 9/14/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class ReportShopViewController: BaseVC {
    
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    @IBOutlet weak var reportReasonsTblView: UITableView!
    @IBOutlet weak var messageTxt: UITextView!
    @IBOutlet weak var submitBtn: MSBButton!
    @IBOutlet weak var reportTblViewHeight: NSLayoutConstraint!
    @IBOutlet weak var withoutLoginView: UIView!
    @IBOutlet weak var alertLblTxt: UILabel!
    @IBOutlet weak var loginBtn: MSBButton!
    
    weak var scrolDelegate: ContainerScrollingDelegate?
    var previousContantOffset = CGPoint()
    var shopId = Int()
    var seltedindex = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if UserDeafultData.loginToken != nil {
            withoutLoginView.isHidden = true
            reportList()
            _setupUI()
        } else {
          _withoutLoginUI()
        }
      }
    
    fileprivate func _withoutLoginUI() {
        withoutLoginView.isHidden = false
        loginBtn.setTitle("app_login".localized, for: .normal)
        loginBtn.backgroundColor = UIColor.appThemeNavigationColor
        loginBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        loginBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
    }
    
    private func _setupUI(){
        messageTxt.layer.cornerRadius = 7
        messageTxt.layer.borderColor = UIColor.lightGray.cgColor
        messageTxt.layer.borderWidth = 0.3
        messageTxt.layer.masksToBounds = true
        messageTxt.text =  "app_write_your_message".localized
        messageTxt.textColor = UIColor.lightGray
        submitBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        submitBtn.setTitle("app_submit".localized, for: .normal)
        submitBtn.backgroundColor = UIColor.appThemeNavigationColor
        submitBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
    }
    
    
    @IBAction func submitBtnActn(_ sender: Any) {
        if messageTxt.text == "app_write_your_message".localized {
            self.showAlert(message: "app_please_enter_message".localized)
            return
        }
        reportShop()
        
    }
    
    @IBAction func loginBtnPress(_ sender: Any) {
        self.prsentUserLoginPage()
    }
}

//MARK:- Textview Delegate Methods
extension ReportShopViewController : UITextViewDelegate {
    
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

//Mark:- TableViewM Methods

extension ReportShopViewController : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.shopReoprtList?.reportReasons?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        tableView.register(UINib.init(nibName: "resonCellxib", bundle: nil), forCellReuseIdentifier: "resonCellxib")
        let cell = tableView.dequeueReusableCell(withIdentifier: "resonCellxib") as! resonCellxib
        cell.selectionStyle = .none
        let resons = viewModel.shopReoprtList?.reportReasons?[indexPath.row]
        cell.resonTxt.text = resons?.reportreason_title
        if seltedindex == indexPath.row {
            cell.radioImg.image = UIImage(named: "radio_click")
            cell.radioImg.tintColor = UIColor.appThemeNavigationColor
        }
        else{
            cell.radioImg.image = UIImage(named: "radio_unclick")
            cell.radioImg.tintColor = UIColor.lightGray
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print(indexPath.row)
        seltedindex = indexPath.row
        reportReasonsTblView.reloadData()
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 45
    }
    
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let diff = scrollView.contentOffset.y - previousContantOffset.y
        previousContantOffset.y = scrollView.contentOffset.y
        self.scrolDelegate?.containerScrollViewDidScroll(withHorizontalDifference: diff, scrollView: scrollView)
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        let isScrollingDown = scrollView.panGestureRecognizer.translation(in: scrollView.superview).y > 0
        if previousContantOffset.y <= 0 && isScrollingDown {
            scrolDelegate?.containerStartBouncingOnTop(scrollView: scrollView)
        }
    }
}

//MARK:- API Methods

extension ReportShopViewController {
    func reportShop(){
        let reportId = viewModel.shopReoprtList?.reportReasons?[seltedindex].reportreason_id?.toInt ?? 0
        viewModel.reportShop(sreport_reportreason_id : reportId,sreport_message : messageTxt.text,shop_id : shopId){ (success, message, error) in
            if error == nil{
                if success{
                    self.showAlert(message: message)
                    self.messageTxt.text =  "write_your_message".localized
                    self.messageTxt.textColor = UIColor.lightGray
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            }  }
       }
    
    func reportList(){
        viewModel.reportReasons { (success, message, error) in
            if error == nil{
                if success{
                    let height = (self.viewModel.shopReoprtList?.reportReasons?.count ?? 0) * 45
                    self.reportTblViewHeight.constant = CGFloat(height)
                    self.reportReasonsTblView.reloadData()
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            }  }
    }
 }

