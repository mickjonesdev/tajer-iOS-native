//
//  CouponsListVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/22/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class CouponsListVC: BaseVC {
    
    private lazy var viewModel: UserVM = {
        return UserVM()
    }()
    
    @IBOutlet weak var couponsTblView: UITableView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    var isHiddenHeader = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupHeaderView()
        couponsTblView.backgroundColor = .clear
       // view.backgroundColor = .appBaggroundColor
        _registerTableViewCell()
        couponsListApi()
        // Do any additional setup after loading the view.
    }
    
    private func _registerTableViewCell() {
        couponsTblView.register(UINib(nibName: "CouponItemsTblViewCell", bundle: nil), forCellReuseIdentifier: "couponsCell")
    }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }

    func setupHeaderView(){
        headerView.isHidden = isHiddenHeader
            headerView.delegate = self
            headerView.setTitleHeader(title: "app_my_offers")
        }

    
    
}


extension CouponsListVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.couponsList?.offers?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "couponsCell", for: indexPath) as! CouponItemsTblViewCell
        let offersData = viewModel.couponsList?.offers?[indexPath.row]
        let currency = viewModel.couponsList?.currencySymbol ?? ""
        cell.couponsData(offersData: offersData, cureency: currency)
        
        cell.infoBtn.tag = indexPath.row + 4000
        cell.infoBtn.addTarget(self, action: #selector(self.infoButtonAction(_:)), for: .touchUpInside)

        let tapGesture : UITapGestureRecognizer = UITapGestureRecognizer.init(target: self, action:
            #selector(lblClick(tapGesture:)))
        tapGesture.delegate = self
        tapGesture.numberOfTapsRequired = 1
        cell.couponsLbl.isUserInteractionEnabled = true
        cell.couponsLbl.tag = indexPath.row
        cell.couponsLbl.addGestureRecognizer(tapGesture)
        cell.selectionStyle = .none
        return cell
    }
    
    @objc func lblClick(tapGesture:UITapGestureRecognizer){
        print("Lable tag is:\(tapGesture.view!.tag)")
        let index = tapGesture.view!.tag
        let couponcode = viewModel.couponsList?.offers?[index].coupon_code
        UIPasteboard.general.string = couponcode
        currentViewController?.showToast(withMessage: "app_Copied".localized)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("fs")
    }
    
    
    //MARK- Tableview Button Actions
    @objc func infoButtonAction(_ sender : UIButton){
        let index = sender.tag - 4000
        let storyboard = AppStoryboard.Offres.instance
        let popVc = storyboard.instantiateViewController(withIdentifier: "CouponsDetailsVC") as!  CouponsDetailsVC
        popVc.CouponData = viewModel.couponsList?.offers?[index]
        popVc.currency = viewModel.couponsList?.currencySymbol ?? ""
        popVc.modalPresentationStyle = .overCurrentContext
        self.navigationController?.present(popVc, animated: true, completion: nil)
    }
    
    
}

//MARK:- API Method
extension CouponsListVC {
    func couponsListApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.offersCoupons{ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.couponsTblView.reloadData()
                    if self.viewModel.couponsList?.offers?.count == 0 {
                  
                        Utils.addEmptyWithImageIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_coupons".localized,emptyImageView:  UIImage(named: "ic_Coupon_Empty")!, middleConstant: 0 )
                    } else {
                        Utils.removeEmptyIndicationView(inView: self.view)
                    }
                } else {
                    Utils.addEmptyWithImageIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_coupons".localized,emptyImageView:  UIImage(named: "ic_Coupon_Empty")!, middleConstant: 0 )
                }
            } else {
                self.showToast(withMessage: error?.localizedDescription ?? "")
            }
            self.view.bringSubviewToFront(self.headerView)
        }
    }
}


//MARK:- Pading Label

class PaddingLabel: UILabel {
    @IBInspectable var topInset: CGFloat = 5.0
    @IBInspectable var bottomInset: CGFloat = 5.0
    @IBInspectable var leftInset: CGFloat = 7.0
    @IBInspectable var rightInset: CGFloat = 7.0
    
    override func drawText(in rect: CGRect) {
        let insets = UIEdgeInsets(top: topInset, left: leftInset, bottom: bottomInset, right: rightInset)
        super.drawText(in: rect.inset(by: insets))
    }
    
    override var intrinsicContentSize: CGSize {
        get {
            var contentSize = super.intrinsicContentSize
            contentSize.height += topInset + bottomInset
            contentSize.width += leftInset + rightInset
            return contentSize
        }
    }
}

extension CouponsListVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
