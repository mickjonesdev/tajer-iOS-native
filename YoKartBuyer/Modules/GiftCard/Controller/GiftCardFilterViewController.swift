//
//  GiftCardFilterViewController.swift
//  YoKartBuyer
//
//  Created by iOS on 26/08/24.
//  Copyright © 2024 FatBit.com. All rights reserved.
//

import UIKit
enum StatusType{
    case payment
    case status
}
enum SelectedPaymentStatus:Int{
    case selectStatus = -1
    case pending = 0
    case paid = 1
    var title:String{
        switch self {
        case .selectStatus:
            return "app_select_status".localized
        case .pending:
            return "app_pending".localized
        default:
            return "app_paid".localized
        }
    }
    var value:SelectedPaymentStatus{
        switch title {
        case "app_select_status".localized:
            return .selectStatus
        case "app_pending".localized:
            return .pending
        default:
            return .paid
        }
    }
}
enum SelectedStatus:Int{
    case selectStatus = -1
    case unused = 0
    case used = 1
    var title:String{
        switch self {
        case .selectStatus:
            return "app_select_status".localized
        case .unused:
            return "app_unused".localized
        default:
            return "app_used".localized
        }
    }
    var value:SelectedStatus{
        switch title {
        case "app_select_status".localized:
            return .selectStatus
        case "app_unused".localized:
            return .unused
        default:
            return .used
        }
    }
    
}
struct GiftFilterData {
    var searchText:String?
    var selectedStatus:SelectedStatus?
    var selectedPaymentStatus:SelectedPaymentStatus?
    var allStatus:[String] = []
    var allPaymentStatus:[String] = []
}

protocol GiftCardFilterDelegate{
    func didApplyFilter(status:SelectedStatus?,PaymentStatus:SelectedPaymentStatus?,searchText:String?)
    func clearFilter()
}

class GiftCardFilterViewController: UIViewController {

    @IBOutlet weak var btnApply: UIButton!
    @IBOutlet weak var btnClear: UIButton!
    @IBOutlet weak var lblPaymentStatus: UILabel!
    @IBOutlet weak var viewPaymentStatus: UIView!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var viewStatus: UIView!
    @IBOutlet weak var txtSearch: UITextField!
    @IBOutlet weak var viewSearch: UIView!
    @IBOutlet weak var lblHeader: UILabel!
    @IBOutlet weak var viewSuper: UIView!
    var objGiftFilterData:GiftFilterData?
    var objDelegate:GiftCardFilterDelegate?
    var objStatusType:StatusType?
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupUI()

        // Do any additional setup after loading the view.
    }
    private func setupUI(){
        self.lblHeader.attributedText = "app_apply_filters".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.black)
        
        self.viewSearch.layer.cornerRadius = 10
        self.viewSearch.layer.borderColor = UIColor.black.cgColor
        self.viewSearch.layer.borderWidth = 1
        self.txtSearch.text = objGiftFilterData?.searchText
        self.txtSearch.attributedPlaceholder = "app_search_by_receiver_name_,_email_or_code".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.lightGray)
        
        self.viewStatus.layer.cornerRadius = 10
        self.viewStatus.layer.borderColor = UIColor.black.cgColor
        self.viewStatus.layer.borderWidth = 1
        self.lblStatus.attributedText = (self.objGiftFilterData?.selectedStatus?.title.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.black)) ?? ("app_select_status".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.lightGray))
        
        self.viewPaymentStatus.layer.cornerRadius = 10
        self.viewPaymentStatus.layer.borderColor = UIColor.black.cgColor
        self.viewPaymentStatus.layer.borderWidth = 1
        self.lblPaymentStatus.attributedText = (self.objGiftFilterData?.selectedPaymentStatus?.title.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.black)) ?? ("app_select_status".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.lightGray))
        
        self.btnClear.layer.borderColor = UIColor.black.cgColor
        self.btnClear.layer.borderWidth = 1
        self.btnClear.setAttributedTitle("app_clear_all".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.black), for: .normal)
        
        self.btnApply.backgroundColor = .black
        self.btnApply.setAttributedTitle("app_apply".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.white), for: .normal)
        var initialStatus = ["app_select_status".localized]
        initialStatus.append(contentsOf:  self.objGiftFilterData?.allStatus ?? [])
        self.objGiftFilterData?.allStatus = initialStatus
        
        var initialAllPaymentStatus = ["app_select_status".localized]
        initialAllPaymentStatus.append(contentsOf:  self.objGiftFilterData?.allPaymentStatus ?? [])
        self.objGiftFilterData?.allPaymentStatus = initialAllPaymentStatus
        
    }
    func reloadData(){
        self.objGiftFilterData?.searchText = txtSearch.text ?? ""
        self.txtSearch.text = txtSearch.text ?? ""
        self.lblStatus.attributedText = (self.objGiftFilterData?.selectedStatus?.title.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.black)) ?? ("app_select_status".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.lightGray))
        self.lblPaymentStatus.attributedText = (self.objGiftFilterData?.selectedPaymentStatus?.title.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.black)) ?? ("app_select_status".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.lightGray))
    }
    @IBAction func actionCancel(_ sender: Any) {
        self.dismiss(animated: true)
    }
    @IBAction func actionStatus(_ sender: Any) {
        if let statusArr = self.objGiftFilterData?.allStatus{
            if statusArr.count > 0{
                objStatusType = .status
                self.popoverViewcontroller(values: statusArr, selectedView: self.viewStatus)
            }
        }
    }
    @IBAction func actionPaymentStatus(_ sender: Any) {
        if let statusArr = self.objGiftFilterData?.allPaymentStatus{
            if statusArr.count > 0{
                objStatusType = .payment
                self.popoverViewcontroller(values: statusArr, selectedView: self.viewPaymentStatus)
            }
        }
    }
    @IBAction func actionClear(_ sender: Any) {
        self.dismiss(animated: true) {
            self.objDelegate?.clearFilter()
        }
    }
    @IBAction func actionApply(_ sender: Any) {
        self.dismiss(animated: true) {
            self.objGiftFilterData?.searchText = self.txtSearch.text ?? ""
            self.objDelegate?.didApplyFilter(status: self.objGiftFilterData?.selectedStatus, PaymentStatus: self.objGiftFilterData?.selectedPaymentStatus, searchText: self.objGiftFilterData?.searchText)
        }
    }
    func popoverViewcontroller(values:[String],selectedView:UIView){
        let popoverContent = self.storyboard?.instantiateViewController(withIdentifier: "FilterContentViewController")as! FilterContentViewController
        popoverContent.filterContentArr = values
        popoverContent.objDelegate = self
        let nav = UINavigationController(rootViewController: popoverContent)
        nav.modalPresentationStyle = UIModalPresentationStyle.popover
        let popover = nav.popoverPresentationController
        popoverContent.preferredContentSize = CGSizeMake(250,50)
        popover?.delegate = self
        popover?.sourceView = selectedView
        popover?.sourceRect = CGRectMake((selectedView.frame.width/2),20,0,0)
        self.present(nav, animated: true)
    }

}
extension GiftCardFilterViewController:UIPopoverPresentationControllerDelegate{
    func adaptivePresentationStyle(for controller: UIPresentationController, traitCollection: UITraitCollection) -> UIModalPresentationStyle {
        return .none
    }
}
extension GiftCardFilterViewController:FilterContentViewDelegate{
    func didSelectStatus(status: String?) {
        if objStatusType == .status{
            switch status {
            case "app_select_status".localized:
                self.objGiftFilterData?.selectedStatus = .selectStatus
            case "app_unused".localized:
                self.objGiftFilterData?.selectedStatus = .unused
            default:
                self.objGiftFilterData?.selectedStatus = .used
            }
            
        }else{
            switch status {
            case "app_select_status".localized:
                self.objGiftFilterData?.selectedPaymentStatus = .selectStatus
            case "app_pending".localized:
                self.objGiftFilterData?.selectedPaymentStatus = .pending
            default:
                self.objGiftFilterData?.selectedPaymentStatus = .paid
            }
        }
        self.reloadData()
    }
}
