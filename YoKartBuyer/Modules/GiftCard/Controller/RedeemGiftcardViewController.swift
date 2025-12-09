//
//  RedeemGiftcardViewController.swift
//  YoKartBuyer
//
//  Created by iOS on 27/08/24.
//  Copyright © 2024 FatBit.com. All rights reserved.
//

import UIKit
protocol RedeemGiftcarddelegate{
    func didRedeemCode(code:String)
}
class RedeemGiftcardViewController: UIViewController {
    
    @IBOutlet weak var txtCode: UITextField!
    @IBOutlet weak var btnRedeem: UIButton!
    @IBOutlet weak var lblHeader: UILabel!
    var objRedeemGiftcarddelegate:RedeemGiftcarddelegate?
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setUI()

        // Do any additional setup after loading the view.
    }
    private func setUI(){
        self.lblHeader.attributedText = "app_redeem_gift_card".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.darkGray)
        self.btnRedeem.layer.cornerRadius = 5
        self.btnRedeem.backgroundColor = .buttonbagroundColor
        self.btnRedeem.setAttributedTitle("app_redeem".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 14.0)!).addForgroundColor(.white), for: .normal)
        
        txtCode.attributedPlaceholder = "app_enter_code".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.darkGray)
    }
    @IBAction func actionRedeem(_ sender: Any) {
        if let codeText = self.txtCode.text?.trimmingCharacters(in: .whitespacesAndNewlines){
            if codeText != ""{
                self.dismiss(animated: true) {
                    self.objRedeemGiftcarddelegate?.didRedeemCode(code:codeText )
                }
                return
            }
        }
        self.showToast(withMessage: "app_please_enter_code".localized)
    }
    @IBAction func actionCancel(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
