//
//  togetherProductCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/9/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- Protocol Delgate
protocol AddaddonsTVCellDelegate: AnyObject {
    func seletedAddonProducts(_ cell: togetherProductCell, didSelectOptionWithID addonsArray : [WishListProductsModel])
}

protocol showAddonsDetailsCellDelegate: AnyObject {
    func showAddonsDetailsdata(_ cell: togetherProductCell, didSelectOptionWithID addonsDetails : WishListProductsModel)
}

class togetherProductCell: UITableViewCell {
    @IBOutlet weak var headerTxt: UILabel!
    @IBOutlet weak var addonProductsTblView: UITableView!
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    //MARK:- Variables
    var addonsArray = [WishListProductsModel]()
    var addonDelegates : AddaddonsTVCellDelegate?
    var addonsDetailsDelegate : showAddonsDetailsCellDelegate?
    var currencyCode = ""
    
    override func awakeFromNib() {
        super.awakeFromNib()
        addonProductsTblView.dataSource = self
        addonProductsTblView.delegate = self
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
    
    
    //MARK:- Set addons data Function
    func addonsData(addonsData : BuyTogether?,currencySymbol : String){
        headerTxt.text = addonsData?.title
        addonsArray = addonsData?.data ?? []
        addonProductsTblView.reloadData()
        currencyCode = currencySymbol
    }

}

//MARK:- Tableview Methods

extension togetherProductCell : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return addonsArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        tableView.register(UINib.init(nibName: "buytogetherCellXib", bundle: nil), forCellReuseIdentifier: "buytogetherCellXib")
        let cell = tableView.dequeueReusableCell(withIdentifier: "buytogetherCellXib") as! buytogetherCellXib
        cell.productnameTxt.text = addonsArray[indexPath.row].selprod_title
         if let url = URL(string: addonsArray[indexPath.row].product_image_url ?? "") {
            cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
       
        cell.checkboxBtn.tag = indexPath.row + 20000
        cell.checkboxBtn.addTarget(self, action: #selector(self.seletedAddonsItems(_:)), for: .touchUpInside)
        
        if addonsArray[indexPath.row].isSeletedItem {
          cell.checkboxBtn.setImage(UIImage(named: "checkbox"), for: .normal)
          cell.checkboxBtn.tintColor = UIColor.appThemeNavigationColor
        } else {
           cell.checkboxBtn.setImage(UIImage(named: "uncheck_box"), for: .normal)
            cell.checkboxBtn.tintColor = UIColor.lightGray
        }
        
//        cell.currentpriceTxt.text = "\(addonsArray[indexPath.row].theprice ?? "")"
//        cell.orginalpriceTxt.attributedText = "\(addonsArray[indexPath.row].selprod_price ?? "")".toAttributedString().addStrike().setFont(font: .systemFont(ofSize: 13.0))
//        if let discount = addonsArray[indexPath.row].discount?.emptyIsNIL {
//            cell.orginalpriceTxt.isHidden = false
//            cell.discountTxt.isHidden = false
//            cell.discountTxt.text =   discount
//        } else {
//            cell.orginalpriceTxt.isHidden = true
//            cell.discountTxt.isHidden = true
//        }
        let space = " ".toAttributedString()
        let productCombinedPrice = (addonsArray[indexPath.row].theprice ?? "").toAttributedString().setFont(font: .appFont(.NunitoSansBold, size: 16.0)!)
        productCombinedPrice.append(space)
        if let discount = addonsArray[indexPath.row].discount?.emptyIsNIL {
            let originalPrice  = (addonsArray[indexPath.row].selprod_price ?? "").toAttributedString().addStrike().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.gray)
            productCombinedPrice.append(originalPrice)
            productCombinedPrice.append(space)
            let discount = discount.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.redThemeColor)
            productCombinedPrice.append(discount)
        }
        cell.currentpriceTxt.attributedText = productCombinedPrice
        
        
        cell.selectionStyle = .none
        
        return cell
     }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 110
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let addonData = addonsArray[indexPath.row]
       addonsDetailsDelegate?.showAddonsDetailsdata(self, didSelectOptionWithID: addonData)
        
    }
        
    //MARK- Tableview Button Actions
    @objc func seletedAddonsItems(_ sender : UIButton){
        let index = sender.tag - 20000
        let addonsData = addonsArray[index]
        addonsData.isSeletedItem.toggle()
        addonDelegates?.seletedAddonProducts(self, didSelectOptionWithID: addonsArray)
        addonProductsTblView.reloadData()
        
    }
    
}



