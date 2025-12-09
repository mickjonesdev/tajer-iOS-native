//
//  CancelRequestVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/17/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import IQKeyboardManagerSwift

class CancelRequestVC: BaseVC {
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    @IBOutlet weak var cancelOrderTblView: UITableView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    var isViewHidden : Bool = true
    
    override func viewDidLoad() {
        _registerTableviewCell()
        self.setupHeaderView()
        super.viewDidLoad()
         cancelOrderTblView.layer.cornerRadius = 8
         navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
         cancelRequestListApi()
     }
    
    private func _registerTableviewCell() {
         cancelOrderTblView.register(UINib.init(nibName: "RequestOrderCell", bundle: nil), forCellReuseIdentifier: "RequestOrderCell")
    }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }

    func setupHeaderView(){
            headerView.delegate = self
            headerView.setTitleHeader(title: "app_cancellation_requests")
        }

    
   

}

//MARK:- Tableview Methods

extension CancelRequestVC : UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.cancelRequestList?.requests?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "RequestOrderCell") as! RequestOrderCell
        let cancelRequestData = viewModel.cancelRequestList?.requests?[indexPath.row]
        
        let reasontitleTxt = "app_reason".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.userAunteticationPageColor)
        let resonTxt = " \(cancelRequestData?.ocreason_title ?? "")"
        let reasonMsgeTxt =  resonTxt.toAttributedString()
        reasontitleTxt.append(reasonMsgeTxt)
        cell.resonTxt.attributedText = reasontitleTxt
        
        let commenttitleTxt = "app_label_comments".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.userAunteticationPageColor)
        let commentTxt = " \(cancelRequestData?.ocrequest_message ?? "")"
        let commentMsgTxt =  commentTxt.toAttributedString()
        commenttitleTxt.append(commentMsgTxt)
        cell.userreturnComment.attributedText = commenttitleTxt
        
       
        cell.invoiceIDTxt.text = "#" + (cancelRequestData?.op_invoice_number)!
        cell.productNameTxt.text = cancelRequestData?.op_selprod_title
        cell.orderDateTxt.text =  "app_order_on".localized + " " + (cancelRequestData?.ocrequest_date)!
        if let url = URL(string: cancelRequestData?.product_image_url ?? "") {
            cell.productImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        
        if isViewHidden {
            cell.btnDropDown.setImage(UIImage(named: "downward_icon"), for: .normal) 
        } else {
            cell.btnDropDown.setImage(UIImage(named: "upward_icon"), for: .normal)
        }
        cell.containerStackView.isHidden = isViewHidden
        cell.btnDropDown.isUserInteractionEnabled = false
        //cell.btnDropDown.tag = indexPath.row
      //  cell.btnDropDown.addTarget(self, action: #selector(btnDropDownTapped), for: .touchUpInside)
        cell.statusLbl.text =  cancelRequestData?.statusName
        cell.selectionStyle = .none
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        isViewHidden.toggle()
        let index = IndexPath(row: indexPath.row, section: 0)
        let cell = cancelOrderTblView.cellForRow(at: index) as? RequestOrderCell
        cell?.containerStackView.isHiddenAnimated(value: isViewHidden, duration: 2.0)
        self.cancelOrderTblView.reloadRows(at: [index], with: .none)
    }
    /*
    @objc func btnDropDownTapped(_ sender : UIButton) {
        isViewHidden.toggle()
        let index = IndexPath(row: sender.tag, section: 0)
        let cell = cancelOrderTblView.cellForRow(at: index) as? RequestOrderCell
        cell?.containerStackView.isHiddenAnimated(value: isViewHidden, duration: 2.0)
        self.cancelOrderTblView.reloadRows(at: [index], with: .none)
    }
    */
    
}

//MARK:- API Method
extension CancelRequestVC {
    func cancelRequestListApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.getCancelRequestList(page: 0){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                  self.cancelOrderTblView.reloadData()
                    if self.viewModel.cancelRequestList?.requests?.count == 0 {
                        Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_recent_cancel_order_yet".localized)
                    } else {
                        Utils.removeEmptyIndicationView(inView: self.view)
                    }
                } else {
                    Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_recent_cancel_order_yet".localized)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
            self.view.bringSubviewToFront(self.headerView)
        }
    }
}
extension CancelRequestVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
