//
//  SelectedAddressTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class SelectedAddressTableViewCell: UITableViewCell {
    
    @IBOutlet weak var layoutHeightTableView: NSLayoutConstraint!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet private weak var collectionView: UICollectionView!
    @IBOutlet private weak var sellerNameLbl: UILabel!
    @IBOutlet private weak var pickUpAddressLbl: UILabel!
    @IBOutlet private weak var addressChangeBtn: UIButton!
    @IBOutlet private weak var dateLbl: UILabel!
    @IBOutlet private weak var timeSlotLbl: UILabel!
    @IBOutlet private weak var changeTimeBtn: UIButton!
    @IBOutlet private weak var containerView: UIView!
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    var messagesDataDict : [String:String] = [:]
    var products : [CartItemProductModel]?
    override func awakeFromNib() {
        super.awakeFromNib()
        //_setupCollectionViewMethods()
        _setupTableViewViewMethods()
        self._registerTableViewViewCell()
        //_registerCollectionViewCell()
        setupUI()
        
        // Initialization code
    }
    
    //MARK:- Variables
     var delegate: SelectTimeSlotDelegate?
    var productscellVM: PickupSummarySectionViewModels?

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUI() {
        addressChangeBtn.setAttributedTitle("app_change".localized.uppercased().toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.appThemeNavigationColor).addUnderline(), for: .normal)
        //addressChangeBtn.tintColor = .userAunteticationPageColor
        changeTimeBtn.setAttributedTitle("".toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 13.0)!).addUnderline(), for: .normal)
        changeTimeBtn.tintColor = .userAunteticationPageColor
        if #available(iOS 15.0, *) {
            tableView.sectionHeaderTopPadding = 0
        } else {
            // Fallback on earlier versions
        }
        
    }
    
    func setupSeletedAddressUI(cellVM: PickupSummarySectionViewModels?) {
        productscellVM = cellVM
        if let address = cellVM?.pickupAddress?.first(where: {$0.isSeletedAddress == true}) {
            //collectionView.reloadData()
            let combineNameWithType = "".toAttributedString()
            let nextLine = ".\n".toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 5.0)!).addForgroundColor(.white)
            let typeAddress = (address.addressType ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
            let name = (address.name ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!)
            combineNameWithType.append(typeAddress)
            combineNameWithType.append(nextLine)
            combineNameWithType.append(nextLine)
            combineNameWithType.append(name)
            sellerNameLbl.attributedText = combineNameWithType//address.name?.toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!)
            pickUpAddressLbl.attributedText = address.fullAddress?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!)
            dateLbl.attributedText = address.seletdDate?.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!)
            timeSlotLbl.attributedText = address.timeSlot?.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!)
            
            self.layoutHeightTableView.constant = CGFloat(200 * (self.productscellVM?.products?.count ?? 0))
            tableView.reloadData{
                self.tableView.beginUpdates()
                self.tableView.endUpdates()
                self.tableView.layoutSubviews()
                self.tableView.layoutIfNeeded()
                self.layoutHeightTableView?.constant = self.tableView.contentSize.height
                self.updateRowHeight?(self.tableView.contentSize.height)
            }
        }
    
    }
    @IBAction func changeaddressSlotBtnPress(_ sender: Any) {
        if  let pickaddressListVM = productscellVM?.pickupAddress ,pickaddressListVM.count != 0 {
            Utils.topViewController()?.openpickupAddressListing(pickupaddressListModel: pickaddressListVM, pickupBy: productscellVM?.pickupBy ?? "", delegate: delegate, cellVM: productscellVM!)
        }
    }
    
    
    
    private func _setupCollectionViewMethods() {
        //self.collectionView.dataSource = self
        //elf.collectionView.delegate = self
    }
    private func _setupTableViewViewMethods() {
        self.tableView.dataSource = self
        self.tableView.delegate = self
    }
    private func _registerCollectionViewCell() {
        collectionView.register(UINib.init(nibName: "ProductGroupingCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ProductGroupingCollectionViewCell")
    }
    private func _registerTableViewViewCell() {
        tableView.register(UINib.init(nibName: "ProductShipingDetailTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductShipingDetailTableViewCell")
    }
}

//MARK:- CollectionView Delegate Methods

//extension SelectedAddressTableViewCell: UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
//
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        return CGSize(width: 40, height: 40)
//    }
//
//}

//MARK:- CollectionView dataSource Method

//extension SelectedAddressTableViewCell: UICollectionViewDataSource {
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return productscellVM?.products?.count ?? 0
//    }
//
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductGroupingCollectionViewCell", for: indexPath) as! ProductGroupingCollectionViewCell
//        let productModel = productscellVM?.products?[indexPath.item]
//        if let url = productModel?.productImageUrl {
//            cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
//        }
//        return cell
//    }
//}
//MARK:- TableView DataSource Methods

extension SelectedAddressTableViewCell: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return productscellVM?.products?.count ?? 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductShipingDetailTableViewCell")as!ProductShipingDetailTableViewCell
        cell.messagesDataDict = self.messagesDataDict
        cell.setupDataPickup(model: productscellVM?.products?[indexPath.row])
        cell.viewDivider.isHidden = false
        cell.updateRowHeight = {
            UIView.setAnimationsEnabled(false)
            self.tableView.beginUpdates()
            self.tableView.endUpdates()
            UIView.setAnimationsEnabled(true)
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.layoutHeightTableView.constant = self.tableView.contentSize.height
            self.updateRowHeight?(self.tableView.contentSize.height)
        }
       
        if indexPath.row == (productscellVM?.products?.count ?? 0)-1{
            cell.viewDivider.isHidden = true
        }
        return cell
    }
    
    
   
}
//MARK:- TableView Delegate Methods

extension SelectedAddressTableViewCell: UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK:- CollectionView dataSource Method

//extension SelectedAddressTableViewCell: UICollectionViewDataSource {
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return productscellVM?.products?.count ?? 0
//    }
//
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductGroupingCollectionViewCell", for: indexPath) as! ProductGroupingCollectionViewCell
//        let productModel = productscellVM?.products?[indexPath.item]
//        if let url = productModel?.productImageUrl {
//            cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
//        }
//        return cell
//    }
//}
