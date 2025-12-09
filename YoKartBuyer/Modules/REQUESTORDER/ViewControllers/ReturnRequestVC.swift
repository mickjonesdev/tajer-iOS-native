//
//  ReturnRequestVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/17/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class ReturnRequestVC: BaseVC {
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    @IBOutlet weak var returnOrderTblview: UITableView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    fileprivate let pickerView = UIPickerView()
    
    var isViewHidden : Bool = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _registerTableviewCell()
        returnOrderTblview.layer.cornerRadius = 6
        //navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.setupHeaderView()
        returnRequestListApi()
    }
    
    private func _registerTableviewCell() {
        returnOrderTblview.register(UINib.init(nibName: "RequestOrderCell", bundle: nil), forCellReuseIdentifier: "RequestOrderCell")
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_return_requests")
    }
    
}

//MARK:- Tableview Methods

extension ReturnRequestVC : UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.returnRequestList?.requests?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "RequestOrderCell") as! RequestOrderCell
        let returnRequestData = viewModel.returnRequestList?.requests?[indexPath.row]
        
        let titleTxt = "app_reason".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.userAunteticationPageColor)
        let resonTxt = " \(returnRequestData?.requestReason ?? "")"
        let msgeTxt =  resonTxt.toAttributedString()
        titleTxt.append(msgeTxt)
        cell.resonTxt.attributedText = titleTxt
        
        //cell.resonTxt.text = "app_reason".localized + " " + (returnRequestData?.requestReason)!
        cell.invoiceIDTxt.text = "#" + (returnRequestData?.op_invoice_number)!
        cell.productNameTxt.text = returnRequestData?.op_selprod_title
        cell.orderDateTxt.text =  "app_order_on".localized +  " " + (returnRequestData?.orrequest_date)!
        if let url = URL(string: returnRequestData?.product_image_url ?? "") {
            cell.productImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        
        if isViewHidden {
            cell.btnDropDown.setImage(UIImage(named: "downward_icon"), for: .normal)
        } else {
            cell.btnDropDown.setImage(UIImage(named: "upward_icon"), for: .normal)
        }
        
       cell.containerStackView.isHidden = isViewHidden
       cell.btnDropDown.tag = indexPath.row
       cell.btnDropDown.addTarget(self, action: #selector(btnDropDownTapped), for: .touchUpInside)
       cell.statusLbl.text =  returnRequestData?.statusName
       cell.selectionStyle = .none
        return cell
    }
    
    //
   
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyboard = AppStoryboard.OrderRequest.instance
        let retDetVC = storyboard.instantiateViewController(withIdentifier: "ReturnOrderDetailVC") as!  ReturnOrderDetailVC
        retDetVC.orderReturnID = viewModel.returnRequestList?.requests?[indexPath.row].orrequest_id ?? ""
        self.navigationController?.pushViewController(retDetVC, animated: true)
    }
    
    @objc func btnDropDownTapped(_ sender : UIButton) {
        
        isViewHidden.toggle()
        let index = IndexPath(row: sender.tag, section: 0)
        let cell = returnOrderTblview.cellForRow(at: index) as? RequestOrderCell
        cell?.containerStackView.isHiddenAnimated(value: isViewHidden, duration: 2.0)
        self.returnOrderTblview.reloadRows(at: [index], with: .none)
    }
    
    
}

//MARK:- API Method
extension ReturnRequestVC {
    func returnRequestListApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.getReturnRequestList(page: 0){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                  self.returnOrderTblview.reloadData()
                    if self.viewModel.returnRequestList?.requests?.count == 0 {
                        Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_recent_return_order_yet".localized)
                    } else {
                        Utils.removeEmptyIndicationView(inView: self.view)
                    }
                } else {
                    Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_recent_return_order_yet".localized)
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

extension ReturnRequestVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}




