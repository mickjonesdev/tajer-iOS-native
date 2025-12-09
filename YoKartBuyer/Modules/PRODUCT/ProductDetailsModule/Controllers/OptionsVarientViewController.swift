//
//  OptionsVarientViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 8/10/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class OptionsVarientViewController: UIViewController {
    
    //MARK:- IBOutlts
    @IBOutlet private weak var variantsOptionsTblView: UITableView!
    @IBOutlet private weak var sellproductNameLbl: UILabel!
    @IBOutlet private weak var categoryLbl: UILabel!
    @IBOutlet private weak var sellproductPriceLbl: UILabel!

    
    var productDetail: WishListProductsModel?
    var variantsOptions: [OptionRows] = []
    var currency = ""
    weak var delegate: SelectedProductOptionsDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupNavigationUI()
        _setupUI()
    }
    
    private func _setupNavigationUI() {
        categoryLbl.font = UIFont.appFont(.NunitoSansBold, size: 16.0)
        sellproductNameLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        sellproductPriceLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 16.0)
     
        navigationItem.title = "app_options".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    //MARK:- SetupUI
    
    private func _setupUI() {
        categoryLbl.text = productDetail?.prodcat_name
        sellproductNameLbl.text = productDetail?.selprod_title

        let space = " ".toAttributedString()
        let discountPrice = getFormattedPrice(cost: productDetail?.theprice ?? "")
        let productCombinedPrice = (discountPrice).toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        productCombinedPrice.append(space)
        if let discount = productDetail?.discount?.emptyIsNIL {
            let finalPrice = getFormattedPrice(cost: "\(productDetail?.selprod_price ?? "")" )
            let originalPrice  = (finalPrice).toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.buttonbagroundColor)
            productCombinedPrice.append(discount)
        }
        sellproductPriceLbl.attributedText = productCombinedPrice
        variantsOptionsTblView.reloadData()
    }
    
}

//MARK:- TableView Delegate Methods

extension OptionsVarientViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 45
    }
    
}

//MARK:- TableView dataSource Methods
extension OptionsVarientViewController: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return variantsOptions.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let optionsheaderView = tableView.dequeueReusableCell(withIdentifier: "VariantOptionsHeaderView") as! VariantOptionsHeaderView
        optionsheaderView.varientHeaderLbl.text = variantsOptions[section].option_name
        return optionsheaderView
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "VariantOptionsTableViewCell", for: indexPath) as! VariantOptionsTableViewCell
        
        cell.setupView(variantsOptions: variantsOptions[indexPath.section])
        
        cell.delegate = delegate
        cell.selectionStyle = .none
        
        cell.frame = tableView.bounds
        cell.layoutIfNeeded()
        cell.collectionViewHeightAnchor.constant = cell.ciollectionView.collectionViewLayout.collectionViewContentSize.height
        
        return cell
    }
    
    
    
    
}



