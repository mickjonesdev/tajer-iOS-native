//
//  AddShippingTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit


enum shippingTVCellVM {
    case groupTypeShipping
    case productBaseShipping
    case sellerBaseShipping
}


class AddShippingTableViewCell: UITableViewCell {
    
    //MARK:- IBOulets
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableviewHeightAnchor: NSLayoutConstraint!
    
    
    //MARK:- Variables
    var index = 0
    var cellTypeVM: [shippingTVCellVM] = []
    var shippingModel: ShippingSummarySectionsCellVms?
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    var notAvailableForShipping:(()->Void)?
    var productCount:Int?
    override func awakeFromNib() {
        super.awakeFromNib()
        _setupViewStyle()
        _tableViewMethods()
        _registertableViewCell()
        if #available(iOS 15.0, *) {
            self.tableView.sectionHeaderTopPadding = 0.0
        } else {
            // Fallback on earlier versions
        }
    }
    
    private func _setupViewStyle() {
        tableView.layer.cornerRadius = 8
        tableView.layer.masksToBounds = true
    }
    
    private func _registertableViewCell() {
//         tableView.register(UINib(nibName: "GroupShippingTableViewCell", bundle: nil), forCellReuseIdentifier: "GroupShippingTableViewCell")
//          tableView.register(UINib(nibName: "SingleProductShippingTableViewCell", bundle: nil), forCellReuseIdentifier: "SingleProductShippingTableViewCell")
        tableView.register(UINib(nibName: "CartListHeaderView", bundle: nil), forCellReuseIdentifier: "CartListHeaderView")
        tableView.register(UINib(nibName: "VerticalGroupShippingTableViewCell", bundle: nil), forCellReuseIdentifier: "VerticalGroupShippingTableViewCell")
        
        tableView.contentInset = UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 0.0)
    }
    
    private func _tableViewMethods() {
        self.tableView.delegate = self
        self.tableView.dataSource = self
    }
    
    func setupShippingSummaryView(viewModel: ShippingSummarySectionsCellVms,productCount:Int) {
        self.productCount = productCount
        shippingModel = viewModel
        tableView.backgroundColor = .clear
        tableView.reloadData()
    }
}

//MARK:- TableView Delgate Methods

extension AddShippingTableViewCell: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 45
    }
    
}

//MARK:- TableView DataSource Methods

extension AddShippingTableViewCell: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CartListHeaderView") as! CartListHeaderView
        cell.missingCartView.isHidden = true
        //cell.storeNameLbl.textColor = .buttonTextColor
        cell.storeView.backgroundColor = .textBlackColor
        cell.storeNameLbl.attributedText = (shippingModel?.sectionTitle ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor)
        cell.storeView.clipsToBounds = true
        cell.storeView.layer.cornerRadius = 10
        cell.storeView.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        cell.storeNameLbl.layer.cornerRadius = 10
        cell.storeNameLbl.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]

        return cell.contentView
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return shippingModel?.shopProductsGroups.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let shippingModel = shippingModel?.shopProductsGroups[indexPath.row] else { return UITableViewCell()}
        
        let verticalGroupShippingTableViewCell = tableView.dequeueReusableCell(withIdentifier: "VerticalGroupShippingTableViewCell", for: indexPath) as! VerticalGroupShippingTableViewCell
        verticalGroupShippingTableViewCell.setupView(cartShopProductsVM: shippingModel, productCount: productCount ?? 0)
        verticalGroupShippingTableViewCell.selectionStyle = .none
        //verticalGroupShippingTableViewCell.updateHeightDelegate = self
        verticalGroupShippingTableViewCell.updateRowHeight = { [unowned self] rowHeight in
            UIView.setAnimationsEnabled(false)
            self.tableView.beginUpdates()
            self.tableView.endUpdates()
            UIView.setAnimationsEnabled(true)
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.tableviewHeightAnchor?.constant = self.tableView.contentSize.height
            self.updateRowHeight?(self.tableView.contentSize.height)
        }
        verticalGroupShippingTableViewCell.viewShippingMethods.isHidden = false
        if shippingModel.products.count>0{
            if shippingModel.products[0].productModel?.product_type == "2"{
                verticalGroupShippingTableViewCell.viewShippingMethods.isHidden = true
            }
        }
        
        if (shippingModel.availableShippings.count == 0){
            if shippingModel.products.first?.productModel?.is_physical_product == "1"{
                self.notAvailableForShipping?()
            }
        }
        return verticalGroupShippingTableViewCell
//        switch shippingModel.shippingType {
//
//        case .orderLableShipping:
//            let sellerBaseShippingcell = tableView.dequeueReusableCell(withIdentifier: "GroupShippingTableViewCell", for: indexPath) as! GroupShippingTableViewCell
//            sellerBaseShippingcell.setupView(cartShopProductsVM: shippingModel)
//            sellerBaseShippingcell.selectionStyle = .none
//            return sellerBaseShippingcell
//        case .shopLabelShipping:
//            let sellerBaseShippingcell = tableView.dequeueReusableCell(withIdentifier: "GroupShippingTableViewCell", for: indexPath) as! GroupShippingTableViewCell
//            sellerBaseShippingcell.setupView(cartShopProductsVM: shippingModel)
//            sellerBaseShippingcell.selectionStyle = .none
//            return sellerBaseShippingcell
//        case .productLabelShipping:
//            let productBaseShippingcell = tableView.dequeueReusableCell(withIdentifier: "SingleProductShippingTableViewCell", for: indexPath) as! SingleProductShippingTableViewCell
//            productBaseShippingcell.setupView(cartShopProductsVM: shippingModel)
//            productBaseShippingcell.selectionStyle = .none
//            return productBaseShippingcell
//        }
        
    }
    
    
}


