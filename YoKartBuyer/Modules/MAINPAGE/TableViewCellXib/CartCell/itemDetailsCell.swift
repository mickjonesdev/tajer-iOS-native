//
//  itemDetailsCell.swift
//  YoKartBuyer
//
//  Created by Mac on 6/7/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

protocol UpdateTableviewDelegate {
    func tableviewReload()
}

class itemDetailsCell: UITableViewCell {
    @IBOutlet weak var applyBtn: UIButton!
    @IBOutlet weak var promoTxt: UITextField!
    @IBOutlet weak var priceDetails: UILabel!
   // @IBOutlet weak var chargesTblview: UITableView!
    @IBOutlet weak var chargesTblView: MyOwnTableView!
    @IBOutlet weak var toalkeyLbl: UILabel!
    @IBOutlet weak var totalValueLbl: UILabel!
    @IBOutlet weak var reteViewHeight: NSLayoutConstraint!
    @IBOutlet weak var middleViewConstant: NSLayoutConstraint!
    @IBOutlet weak var rateLsiTableViewHeight: NSLayoutConstraint!
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    var chargesArr : [PriceDetail]?
    var total : NetPayable?
    var delegate : UpdateTableviewDelegate?
    
    @IBOutlet weak var priceDetailHeight: NSLayoutConstraint!
    override func awakeFromNib() {
        super.awakeFromNib()
        applyBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 15.0)
        promoTxt.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        priceDetails.font = UIFont.appFont(.NunitoSansRegular, size: 15.0)
        toalkeyLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        totalValueLbl.font = UIFont.appFont(.NunitoSansRegular, size: 13.0)
        
        self.chargesTblView.delegate = self
        self.chargesTblView.dataSource = self
        self.promoTxt.placeholder = "app_promo_code".localized
        self.priceDetails.text = "app_price_details".localized
        // Initialization code
    }
    
    @IBAction func applyBtnActn(_ sender: Any) {
        if promoTxt.text == "" {
            currentViewController?.showToast(withMessage: "app_please_enter_Promo_code".localized)
            return
        }
        if applyBtn.currentTitle == "app_apply".localized {
            self.promoTxt.isUserInteractionEnabled = true
            applyPromoApi()
        }
        else{
            removePromoApi()
        }
        
    }
    
    
    
    
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
    func setupUI(withArray array: [PriceDetail],totalPrice : NetPayable,cartSummeryModel : CartSummary){
        chargesArr = array
        totalValueLbl.text = totalPrice.value
        let discountData = cartSummeryModel.cartDiscounts
        if discountData?.coupon_code != nil{
            promoTxt.text = discountData?.coupon_code
            self.applyBtn.setTitleColor(UIColor(red: 29.0/255.0, green: 161.0/255.0, blue: 242.0/255.0, alpha: 1.0), for: .normal)
            self.applyBtn.setTitle("app_remove".localized, for: .normal)
            self.promoTxt.isUserInteractionEnabled = false
        }
        else{
            self.applyBtn.setTitleColor(UIColor(red: 170.0/255.0, green: 170.0/255.0, blue: 170.0/255.0, alpha: 1.0), for: .normal)
            self.applyBtn.setTitle("app_apply".localized, for: .normal)
            self.promoTxt.text = ""
            self.promoTxt.isUserInteractionEnabled = true
        }
        chargesTblView.reloadData()
        chargesTblView.layoutIfNeeded()
        
    }
    
}


//MARK:- Tableview Methods
extension itemDetailsCell : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return chargesArr?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! rateDetailscell
        cell.keyLbl.text = chargesArr?[indexPath.row].key
        cell.valueLbl.text = chargesArr?[indexPath.row].value
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK:- Api Methods

//MARK:- Api Methods
extension itemDetailsCell {
    func applyPromoApi(){
        Utils.showLoading()
        viewModel.applyPromoCode(coupon_code: promoTxt.text ?? ""){ (success, message, error) in
            Utils.hideLoading()
            if error == nil{
                if success{
                    self.delegate?.tableviewReload()
                    self.applyBtn.setTitleColor(UIColor(red: 29.0/255.0, green: 161.0/255.0, blue: 242.0/255.0, alpha: 1.0), for: .normal)
                    self.applyBtn.setTitle("app_remove".localized, for: .normal)
                    self.promoTxt.isUserInteractionEnabled = false
                    currentViewController?.showToast(withMessage: message ?? "")
                } else {
                    currentViewController?.showToast(withMessage: message ?? "")
                }
            } else {
                if error?.code == -1009{
                }
            }  }
    }
    
    func removePromoApi(){
        Utils.showLoading()
        viewModel.removePromoCode { (success, message, error) in
            Utils.hideLoading()
            if error == nil{
                if success{
                    self.delegate?.tableviewReload()
                    self.applyBtn.setTitleColor(UIColor(red: 170.0/255.0, green: 170.0/255.0, blue: 170.0/255.0, alpha: 1.0), for: .normal)
                    self.applyBtn.setTitle("app_apply".localized, for: .normal)
                    self.promoTxt.text = ""
                    self.promoTxt.isUserInteractionEnabled = true
                    currentViewController?.showToast(withMessage: message ?? "")
                } else {
                    currentViewController?.showToast(withMessage: message ?? "")
                }
            }else {
                if error?.code == -1009{
                }
            } }
    }
    
    
    
    
}

