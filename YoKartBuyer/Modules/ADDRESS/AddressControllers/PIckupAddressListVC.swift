//
//  PIckupAddressListVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/31/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class PIckupAddressListVC: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //_setupNavigationUI()
        self.setupView()
        self.setupHeaderView()
        setupBottomView()
        _registerTableViewCell()
        tableView.reloadData()
        // Do any additional setup after loading the view.
    }
    func setupView(){
        self.view.backgroundColor = .lightGrayColor
        self.tableView.backgroundColor = .clear
    }
    //MARK:- Variables
    
    var addressList:[PickUpAddressCellViewModel] = []
    var pickupTypeStr = ""
    var productListVM: PickupSummarySectionViewModels?
    var delegate: SelectTimeSlotDelegate?
    
    
    private func _registerTableViewCell() {
        tableView.register(UINib(nibName: "PickupAddressTableViewCell", bundle: nil), forCellReuseIdentifier: "PickupAddressTableViewCell")
    }
    
    //MARK:- Naviagtion UI
    
    private func _setupNavigationUI() {
        navigationItem.title = "app_choose_pickup_address".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 17)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        //self.navigationController?.navigationBar.setValue(true, forKey: "hidesShadow")
    }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }

    func setupHeaderView(){
            headerView.delegate = self
            headerView.setTitleHeader(title: "app_choose_pickup_address")
        }

   
    func setupBottomView() {
        let bottomSheetView = ProceedBottomView(frame: bottomView.bounds)
        bottomView.addSubview(bottomSheetView)
        bottomSheetView.proceedBtn.addTarget(self, action: #selector(self.proceedButtonAction(_:)), for: .touchUpInside)
        bottomSheetView.autoPinEdgesToSuperviewEdges()
        bottomView.layoutIfNeeded()
    }
   
    @objc func proceedButtonAction(_ sender : UIButton){
       
    }
   
    
}

//MARK:- TableView Delegate Method

extension PIckupAddressListVC: UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK:- TableView DataSource Method

extension PIckupAddressListVC: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return addressList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PickupAddressTableViewCell", for: indexPath) as! PickupAddressTableViewCell
        cell.selectionStyle = .none
        cell.setupPickupAddressView(addressModel: addressList[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyboard = AppStoryboard.PickupModule.instance
        let pickupSechVC = storyboard.instantiateViewController(withIdentifier: "PickupSechdularViewController") as! PickupSechdularViewController
        pickupSechVC.addressTypeSlot = addressList[indexPath.row]
        pickupSechVC.productPickupTypeCellVM = productListVM
        pickupSechVC.pickupBy = pickupTypeStr
        self.navigationController?.pushViewController(pickupSechVC, animated: true)
    }
    
    
}
extension PIckupAddressListVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
