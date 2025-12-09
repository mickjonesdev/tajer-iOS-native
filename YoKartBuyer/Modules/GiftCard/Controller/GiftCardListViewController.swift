//
//  GiftCardListViewController.swift
//  YoKartBuyer
//
//  Created by iOS on 22/08/24.
//  Copyright © 2024 FatBit.com. All rights reserved.
//

import UIKit

class GiftCardListViewController: UIViewController {
    @IBOutlet weak var layoutHeightTopHeader: NSLayoutConstraint!
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var txtSearch: UITextField!
    @IBOutlet weak var viewSearch: UIView!
    @IBOutlet weak var imgSearch: UIImageView!
    @IBOutlet weak var btnFilter: UIButton!
    
    @IBOutlet weak var lblError: UILabel!
    private lazy var viewModel: GiftCardListViewModel = { [unowned self] in
        return GiftCardListViewModel(withDelegate: self)
    }()
    var objGiftFilterData:GiftFilterData?
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupHeaderView()
        self.setUIAndData()
        self.getGidtList(page: "1", keyword: "", ogcards_status: "-1", order_payment_status: "-1")
        self.setupCell()
    }
    
    private func setUIAndData(){
        btnFilter.backgroundColor = .buttonbagroundColor
        btnFilter.layer.cornerRadius = 25
        txtSearch.addTarget(self, action: #selector(self.didChangeText(textField:)), for: .editingChanged)
        imgSearch.image = UIImage(named: "search_new_black")
        self.viewSearch.layer.cornerRadius = 5
        self.viewSearch.layer.borderColor = UIColor.black.cgColor
        self.viewSearch.layer.borderWidth = 1
        self.txtSearch.attributedPlaceholder = "app_search_by_receiver_name_,_email_or_code".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.lightGray)
        self.lblError.attributedText = "app_no_data_found".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.lightGray)
        self.lblError.isHidden = true
    }
    @objc func didChangeText(textField:UITextField){
        if let text = textField.text{
            if text == ""{
                self.getGidtList(page: "1", keyword: "", ogcards_status: "-1", order_payment_status: "-1")
                imgSearch.image = UIImage(named: "search_new_black")
            }else{
                if text.trimmingCharacters(in: .whitespacesAndNewlines) != ""{
                    imgSearch.image = UIImage(named: "cross")?.withRenderingMode(.alwaysTemplate)
                    imgSearch.tintColor = .black
                }
            }
        }
    }
    private func getGidtList(page: String, keyword:String,ogcards_status:String,order_payment_status:String){
        if Reachability.isConnectedToNetwork() {
            viewModel.fetchGiftCardList(page: page, keyword: keyword, ogcards_status: ogcards_status, order_payment_status: order_payment_status)
        }
    }
    private func setupCell(){
        self.tblView.register(GiftCardListTableViewCell.nib, forCellReuseIdentifier: GiftCardListTableViewCell.identifier)
        self.tblView.dataSource = self
        self.tblView.delegate = self
    }
    private func setupHeaderView(){
        headerView.setGiftCardButton()
        headerView.viewBackButton.isHidden = false
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_gift_card")
    }
//    @IBAction func actionSearch(_ sender: Any) {
//        if let searchText = self.txtSearch.text?.trimmingCharacters(in: .whitespacesAndNewlines){
//            if searchText.count > 3{
//                self.getGidtList(page: "1", keyword: searchText, ogcards_status: "-1", order_payment_status: "-1")
//            }
//        }
//    }
    @IBAction func actionFilter(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "GiftCardFilterViewController")as!GiftCardFilterViewController
        vc.objGiftFilterData = self.objGiftFilterData
        vc.objDelegate = self
        self.present(vc, animated: true)
    }
    
}
extension GiftCardListViewController:UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.viewModel.objGiftCardsArrModel?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: GiftCardListTableViewCell.identifier) as! GiftCardListTableViewCell
        cell.setData(data: self.viewModel.objGiftCardsArrModel?[indexPath.row],orderPaymentStatusArr: self.viewModel.orderPaymentStatusArr,useStatusArr: self.viewModel.useStatusArr)
        return cell
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if let totalCount = self.viewModel.objGiftCardsArrModel?.count{
            if (totalCount - 1) == indexPath.row{
                self.viewModel.currentPage += 1
                self.getGidtList(page: self.viewModel.currentPage.toString, keyword: self.objGiftFilterData?.searchText ?? "", ogcards_status: self.objGiftFilterData?.selectedStatus?.rawValue.toString ?? "-1", order_payment_status: self.objGiftFilterData?.selectedPaymentStatus?.rawValue.toString ?? "-1")
            }
        }
        
    }
}
extension GiftCardListViewController: GiftCardListViewModelDelegate{
    func fetchGiftCardList(_manager: GiftCardListViewModel, didFetchGiftCardListSucessfully message: String) {
        DispatchQueue.main.async {
            Utils.hideLoading()
            if (self.viewModel.objGiftCardsArrModel?.count ?? 0) > 0{
                self.lblError.isHidden = true
                self.tblView.isHidden = false
                self.objGiftFilterData = GiftFilterData(searchText: self.objGiftFilterData?.searchText ?? "",selectedStatus:self.objGiftFilterData?.selectedStatus ?? .selectStatus ,selectedPaymentStatus: self.objGiftFilterData?.selectedPaymentStatus ?? .selectStatus,allStatus: self.viewModel.useStatusArr ?? [],allPaymentStatus: self.viewModel.orderPaymentStatusArr ?? [])
                self.tblView.reloadData()
            }else{
                self.lblError.isHidden = false
                self.tblView.isHidden = true
            }
        }
    }
    
    func fetchGiftCardList(_manager: GiftCardListViewModel, didGetError error: YKApiError) {
        DispatchQueue.main.async {
            Utils.hideLoading()
            self.showToast(withMessage: error.localizedDescription)
        }
    }
    
    func setAutoRenewSubscription(_manager: GiftCardListViewModel, didSetAutoRenewSubscriptionSucessfully message: String) {
        
    }
    
    func setAutoRenewSubscription(_manager: GiftCardListViewModel, didGetError error: YKApiError) {
        
    }
    
    func renewSubscription(_manager: GiftCardListViewModel, didRenewSubscriptionSucessfully message: String) {
        
    }
    
    func renewSubscription(_manager: GiftCardListViewModel, didGetError error: YKApiError) {
        
    }
    
        
}

extension GiftCardListViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
    func didTapOnGiftCard() {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "AddGiftCardViewController")as!AddGiftCardViewController
        self.navigationController?.pushViewController(vc, animated: true)
    }
}
extension GiftCardListViewController:GiftCardFilterDelegate{
    func didApplyFilter(status: SelectedStatus?, PaymentStatus: SelectedPaymentStatus?, searchText: String?) {
        let objGiftFilterData = GiftFilterData(searchText: searchText,selectedStatus:status,selectedPaymentStatus: PaymentStatus,allStatus: self.viewModel.useStatusArr ?? [],allPaymentStatus: self.viewModel.orderPaymentStatusArr ?? [])
        self.objGiftFilterData = objGiftFilterData
        self.viewModel.currentPage = 1
        self.getGidtList(page: self.viewModel.currentPage.toString, keyword: self.objGiftFilterData?.searchText ?? "", ogcards_status: self.objGiftFilterData?.selectedStatus?.rawValue.toString ?? "-1", order_payment_status: self.objGiftFilterData?.selectedPaymentStatus?.rawValue.toString ?? "-1")
        
    }
    func clearFilter() {
        self.objGiftFilterData = nil
        self.viewModel.currentPage = 1
        self.viewModel.totalPage = 1
        self.getGidtList(page: "1", keyword: "", ogcards_status: "-1", order_payment_status: "-1")
    }
}
