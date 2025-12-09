//
//  OptionsViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 8/12/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class OptionsViewController: UIViewController {
    
    //MARK:- IBOutlets
    @IBOutlet weak var optionsTblView: UITableView!
    @IBOutlet weak var itemPriceBtn: UIButton!
    @IBOutlet weak var buyNowBtn: UIButton!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var tableHeight: NSLayoutConstraint!
    @IBOutlet weak var bottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var tableBackView: UIView!
    
    //MARK:- Variables
    var otionsdata = [OptionRows]()
    var itemPrice = "0"
    var currency = "$"
    var selectedOption: Values?
    var isComingSoon = ""
    var delegate: PassSelectedOption?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        animateView()
        itemPriceBtn.backgroundColor = .clear
        itemPriceBtn.titleLabel?.textColor = .black
        buyNowBtn.backgroundColor = .black
        itemPriceBtn.setAttributedTitle("\(itemPrice)".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 15)!), for: .normal)
        
            buyNowBtn.setAttributedTitle((isComingSoon == "1" ? "app_pre_order".localized : "app_add_to_cart".localized).toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 15)!), for: .normal)
    
        tableBackView.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        tableBackView.layer.cornerRadius = 20
        tableHeight.constant = CGFloat(otionsdata.count * 130) + CGFloat(otionsdata.count * 60)
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissView))
        mainView.addGestureRecognizer(tapGesture)
        optionsTblView.reloadData()
        // Do any additional setup after loading the view.
    }
    
    func animateView() {
        self.mainView.alpha = 0
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4, execute: {
            UIView.animate(withDuration: 0.5, delay: 0, usingSpringWithDamping: 1.0, initialSpringVelocity: 1.0, options: UIView.AnimationOptions.curveEaseIn, animations: {
                self.mainView.alpha = 0.6
                self.mainView.backgroundColor = .black
                self.view.layoutIfNeeded()
            }, completion: nil)
        })
    }
    
    @objc func dismissView() {
        self.mainView.alpha = 0
        self.dismiss(animated: true)
    }
    
    //MARK:- Button Actions
    
    @IBAction func buyNowActn(_ sender: Any) {
        self.dismissView()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2, execute: {
            self.delegate?.passSelectedOption(selectedId: self.selectedOption)
        })
    }
}


//MARK: Tableview Methods

extension OptionsViewController : UITableViewDataSource,UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return otionsdata.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = UIView()

        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = otionsdata[section].option_name
        label.font = UIFont.boldSystemFont(ofSize: 16)
        label.textColor = .label

        headerView.addSubview(label)
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 20),
            label.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -20),
            label.topAnchor.constraint(equalTo: headerView.topAnchor, constant: 8),
            label.bottomAnchor.constraint(equalTo: headerView.bottomAnchor, constant: -8)
        ])

        return headerView
    }
    
     func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "optionTypetblviewCell", for: indexPath) as! optionTypetblviewCell
       cell.setcollectionView(collectionData: otionsdata[indexPath.section].values ?? [],isColor : otionsdata[indexPath.section].option_is_color ?? "")
         cell.optionCollectionview.reloadData()
         cell.delegate = self
         cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 60
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 130
    }
}

extension OptionsViewController: PassSelectedOption  {
    func passSelectedOption(selectedId: Values?) {
        self.itemPriceBtn.setAttributedTitle("\(currency)\(selectedId?.theprice ?? "")".toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 15)!), for: .normal)
        self.selectedOption = selectedId
        self.optionsTblView.isUserInteractionEnabled = false
        buyNowBtn.showLoading(true)
        self.productApiCall(productId: selectedId?.selprod_id ?? "")
    }
}

extension OptionsViewController {
    func productApiCall(productId: String) {
        APIManager.productDetail(productId: productId, page: 1,successCallback: { [self] (responseDict) in
            buyNowBtn.showLoading(false)
            self.optionsTblView.isUserInteractionEnabled = true
            guard let responseData = responseDict else {
                return
            }
            let success = responseData[APIKeys.kStatus].string
            let message = responseData[APIKeys.kMsg].string
            if success == "1"{
                if let data = responseDict?["data"]["data"].arrayValue {
                    
                    for item in data {
                        let type = item["type"]
                        if type == "1" {
                            let content = item["content"].dictionaryValue
                            let selprodStock = content["selprod_stock"]?.string ?? "0"
                            let isOutOfMinOrderQty = content["isOutOfMinOrderQty"]?.string ?? "0"
                            let isComingsoon = content["isComingsoon"]?.string ?? "0"
                            self.isComingSoon = isComingsoon
                            if self.isComingSoon == "1" {
                                buyNowBtn.isUserInteractionEnabled = true
                                buyNowBtn.alpha = 1
                                buyNowBtn.setAttributedTitle(("app_pre_order".localized).toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 15)!), for: .normal)
                            }
                            else if selprodStock == "0" || isOutOfMinOrderQty != "0" {
                                buyNowBtn.isUserInteractionEnabled = false
                                buyNowBtn.alpha = 0.5
                                buyNowBtn.setAttributedTitle(("app_sold_out".localized).toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 15)!), for: .normal)
                            }
                            else {
                                buyNowBtn.alpha = 1
                                buyNowBtn.isUserInteractionEnabled = true
                                buyNowBtn.setAttributedTitle(("app_add_to_cart".localized).toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 15)!), for: .normal)
                            }
                        }
                    }
                }
            }else{

            }
        })
        { (errorReason, error) in
            
        }
    }
}
