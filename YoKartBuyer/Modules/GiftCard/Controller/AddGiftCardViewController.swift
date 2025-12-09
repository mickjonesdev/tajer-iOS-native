//
//  AddGiftCardViewController.swift
//  YoKartBuyer
//
//  Created by iOS on 23/08/24.
//  Copyright © 2024 FatBit.com. All rights reserved.
//

import UIKit

class AddGiftCardViewController: UIViewController {
    
    @IBOutlet weak var btnSave: UIButton!
    @IBOutlet weak var txtReveiverEmail: UITextField!
    @IBOutlet weak var txtAmount: UITextField!
    @IBOutlet weak var txtReceiverName: UITextField!
    @IBOutlet weak var headerView: NavigationHeaderView!
    
    private lazy var viewModel: AddGiftCardViewModel = { [unowned self] in
        return AddGiftCardViewModel(withDelegate: self)
    }()
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupHeaderView()
        self.setupUI()

        // Do any additional setup after loading the view.
    }
    
    private func setupUI(){
        txtAmount.keyboardType = .numberPad
        txtReveiverEmail.attributedPlaceholder = "app_receiver_email".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.lightGray)
        
        txtReceiverName.attributedPlaceholder = "app_receiver_name".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.lightGray)
        
        txtAmount.attributedPlaceholder = "app_enter_amount".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!).addForgroundColor(.lightGray)
        
        btnSave.backgroundColor = .buttonbagroundColor
        btnSave.setAttributedTitle("app_save".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 16.0)!).addForgroundColor(.white), for: .normal)
        btnSave.layer.cornerRadius = 5
    }
    
    private func setupHeaderView(){
        headerView.viewBackButton.isHidden = false
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_add_gift_card".localized)
    }
    
    @IBAction func actionSave(_ sender: Any) {
        if Reachability.isConnectedToNetwork() {
            
            self.viewModel.saveGiftCard(order_total_amount: self.txtAmount.text ?? "", ogcards_receiver_name: txtReceiverName.text ?? "", ogcards_receiver_email: txtReveiverEmail.text ?? "")
        }
    }
    
}
extension AddGiftCardViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
extension AddGiftCardViewController: AddGiftCardViewModelDelegate {
    func validateMessages(message: String) {
        DispatchQueue.main.async {
            self.showToast(withMessage: message)
        }
    }
    
    func saveGiftCard(_manager: AddGiftCardViewModel, didsaveGiftCardSucessfully message: String) {
        DispatchQueue.main.async {
            Utils.hideLoading()
            let storyboard = AppStoryboard.PaymentDetails.instance
            let cardListVC = storyboard.instantiateViewController(withIdentifier: "PaymentListingViewController") as!  PaymentListingViewController
            cardListVC.isFromGift = true
            cardListVC.paymentSummeryResponse = self.viewModel.objPaymentSummeryModel
            self.navigationController?.pushViewController(cardListVC, animated: true)
        }
    }
    
    func saveGiftCard(_manager: AddGiftCardViewModel, didGetError error: YKApiError) {
        DispatchQueue.main.async {
            Utils.hideLoading()
            self.showToast(withMessage: error.localizedDescription)
        }
    }
    
}
