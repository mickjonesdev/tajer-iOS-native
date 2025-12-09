//
//  CardListVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/11/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import Alamofire
import Stripe
import  SwiftyJSON

class CardListVC: BaseVC {
   
    //MARK:- IBOulets
    @IBOutlet weak var cardListTblView: UITableView!
    @IBOutlet weak var newCardLbl: UILabel!
    @IBOutlet weak var addCardBtn: UIButton!
    
    //MARK:- Variables
    var cardlistDataModel: CardListDataModel?
    var isComingFromAccountPage = false
    var orderID = ""
    
    private lazy var cardListManager: YKCardListManager = {
          return YKCardListManager()
    }()
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        addCardBtn.tintColor = .buttonbagroundColor
        _setupTableViewCellXib()
        _setupUI()
        _fetchCardList()
        // Do any additional setup after loading the view.
    }
    
    
    private func _fetchCardList() {
        fetchStripeCardList()
    }
    
    
    private func _setupTableViewCellXib() {
        cardListTblView.register(UINib.init(nibName: "CreditCardTableViewCell", bundle: nil), forCellReuseIdentifier: "CreditCardTableViewCell")
    }
    
    //MARK:- Remove Card
    
    private func _removeCard(indexPath: IndexPath) {
        cardListManager.stripeCardListModel?.customerInfo?.sources?.data?.remove(at: indexPath.row)
        if (self.cardListManager.cardListData?.count ?? 0) ==  0 {
          Utils.addEmptyIndicationView(inView: self.cardListTblView, emptyMsgText: "app_no_data_found".localized)
        } else {
            cardListTblView.reloadData()
        }
    }
    
    //MARK:- Setup UI
    
    private func _setupUI(){
        navigationItem.title = "app_card_list".localized
       navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
    }
    
    @IBAction func addNewCard(_ sender: Any) {
        let customerId = cardListManager.stripeCardListModel?.customerInfo?.id
        let storyboard = AppStoryboard.PaymentDetails.instance
        let addCardVC = storyboard.instantiateViewController(withIdentifier: "AddCreditCardVC") as!  AddCreditCardVC
        addCardVC.customerID = customerId ?? ""
        addCardVC.orderID = orderID
        
        addCardVC.isSaveCardSuccessfully = { isSave in
            if isSave {
                self.fetchStripeCardList()
            }
        }
        self.navigationController?.pushViewController(addCardVC, animated: true)
    }
    

}

//MARK:- Tableview Methods

extension CardListVC : UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cardListManager.cardListData?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell =  tableView.dequeueReusableCell(withIdentifier: "CreditCardTableViewCell") as! CreditCardTableViewCell
        cell.selectionStyle = .none
        guard let stripeCardData = cardListManager.cardListData?[indexPath.row] else { return cell }
        guard let deafultCardID = cardListManager.deafultCardID else { return cell }
        stripeCardData.isCardDeafultSeleted = stripeCardData.id == deafultCardID

        cell.cardRemoveBtn.addTarget(self, action: #selector(self.cardRemoveBtnAction(_:)), for: .touchUpInside)
        cell.makeDefaultBtn.addTarget(self, action: #selector(self.makeDefaultBtnAction(_:)), for: .touchUpInside)
        cell.setupCardListUI(cardLisData: stripeCardData)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print(indexPath.row)
    }
    
    //MARK:- Tableview Button Actions
    
    @objc func cardRemoveBtnAction(_ sender : UIButton){
        guard let cell = sender.superview?.superview?.superview?.superview?.superview as? CreditCardTableViewCell else { return }
        guard let indexPath = cardListTblView.indexPath(for: cell) else { return }
        guard let stripeCardData = cardListManager.cardListData?[indexPath.row] else { return }
        removeStripeCard(cardID: stripeCardData.id!, indexPath: indexPath)
    }
    
    @objc func makeDefaultBtnAction(_ sender : UIButton){
        guard let cell = sender.superview?.superview?.superview?.superview?.superview as? CreditCardTableViewCell else { return }
        guard let indexPath = cardListTblView.indexPath(for: cell) else { return }
        guard let stripeCardData = cardListManager.cardListData?[indexPath.row] else { return }
        setDefaultCard(cardId: stripeCardData.id!, indexPath: indexPath.row)
        
    }
    
    
}


//MARK:- Tableview Delegate Method

extension CardListVC : UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 220
    }
    
}

// MARK:- API Integration

extension CardListVC {
    
    func fetchStripeCardList() {
        Utils.showLoading(forTargetVC: self)
        cardListManager.getStripeCardList { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    if (self.cardListManager.cardListData?.count ?? 0) > 0 {
                        Utils.removeEmptyIndicationView(inView: self.cardListTblView)
                        self.cardListTblView.reloadData()
                    } else {
                         Utils.addEmptyIndicationView(inView: self.cardListTblView, emptyMsgText: "app_no_card_added".localized)
                    }
                } else {
                     Utils.addEmptyIndicationView(inView: self.cardListTblView, emptyMsgText: "app_no_card_added".localized)
                   // self.showAlert(message: message)
                }
            }
        }
    }
    
    func removeStripeCard(cardID: String,indexPath: IndexPath) {
        Utils.showLoading(forTargetVC: self)
        cardListManager.removeStripeCard(cardId: cardID) { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if success {
                    self.showToast(withMessage: message ?? "")
                    self._removeCard(indexPath: indexPath)
                    } else {
                    self.showAlert(message: message)
                }
            }
        }
    }
    
    func setDefaultCard(cardId: String, indexPath: Int) {
        Utils.showLoading(forTargetVC: self)
        cardListManager.setDefaultCard(source: cardId) { (sucess, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil {
                if sucess{
                    self.cardListManager.stripeCardListModel?.customerInfo?.default_source = cardId
                    self.cardListTblView.reloadData()
                    self.showToast(withMessage: message ?? "")
                } else {
                    self.showToast(withMessage: message ?? "")
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
        }
    }
}



