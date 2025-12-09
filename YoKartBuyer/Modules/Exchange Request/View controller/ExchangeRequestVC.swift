//
//  ExchangeRequestVC.swift
//  YoKartBuyer
//
//  Created by Fatbit Developer on 23/01/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

class ExchangeRequestVC: UIViewController {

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
        returnOrderTblview.register(UINib.init(nibName: "ExchangeTVC", bundle: nil), forCellReuseIdentifier: "ExchangeTVC")
    }
    override func viewWillAppear(_ animated: Bool) {
        returnRequestListApi()
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_exchange_requests")
    }
    
}

//MARK:- Tableview Methods

extension ExchangeRequestVC : UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.exchangeRequestList?.requests?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExchangeTVC") as! ExchangeTVC
        let returnRequestData = viewModel.exchangeRequestList?.requests?[indexPath.row]
        
        let titleTxt = "app_reason".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.userAunteticationPageColor)
        let resonTxt = " \(returnRequestData?.requestReason ?? "")"
        let msgeTxt =  resonTxt.toAttributedString()
        titleTxt.append(msgeTxt)
        cell.resonTxt.attributedText = titleTxt
        
        //cell.resonTxt.text = "app_reason".localized + " " + (returnRequestData?.requestReason)!
        cell.invoiceIDTxt.text = "#" + (returnRequestData?.opInvoiceNumber)!
        cell.productNameTxt.text = returnRequestData?.opSelprodTitle
        cell.orderDateTxt.text =  "app_order_on".localized +  " " + (returnRequestData?.oerequestDate)!
        if let url = URL(string: returnRequestData?.productImageURL ?? "") {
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
        let retDetVC = storyboard.instantiateViewController(withIdentifier: "ExchangeRequestDetailVC") as!  ExchangeRequestDetailVC
        retDetVC.orderReturnID = viewModel.exchangeRequestList?.requests?[indexPath.row].orrequestId ?? ""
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
extension ExchangeRequestVC {
    func returnRequestListApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.getExchangeRequestList(page: 0){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                  self.returnOrderTblview.reloadData()
                    if self.viewModel.exchangeRequestList?.requests?.count == 0 {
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

extension ExchangeRequestVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}




