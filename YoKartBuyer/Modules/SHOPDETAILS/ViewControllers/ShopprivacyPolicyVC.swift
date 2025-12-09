//
//  ShopprivacyPolicyVC.swift
//  YoKartBuyer
//
//  Created by Mac on 8/3/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class ShopprivacyPolicyVC: BaseVC {
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
   
    @IBOutlet weak var shoploicyTblView: UITableView!
    var shopId  = Int()
    var previousContantOffset = CGPoint()
    weak var scrolDelegate: ContainerScrollingDelegate?
   
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .lightGrayColor//.appBaggroundColor
        shoploicyTblView.backgroundColor = .lightGrayColor//.appBaggroundColor
        shopViewapi()
    }
    

}


//MARK:- Tableview Methods

extension ShopprivacyPolicyVC : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.shopViewList?.shop?.policies?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "shopPolicycell", for: indexPath) as! shopPolicycell
        let policydata = viewModel.shopViewList?.shop?.policies?[indexPath.row]
        cell.policynameTxt.text = policydata?.title
        cell.policyMsgeTxt.text = policydata?.description
        cell.selectionStyle = .none
        cell.contentView.backgroundColor = .lightGrayColor
        return cell
    }
   
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let diff = scrollView.contentOffset.y - previousContantOffset.y
        previousContantOffset.y = scrollView.contentOffset.y
        self.scrolDelegate?.containerScrollViewDidScroll(withHorizontalDifference: diff, scrollView: scrollView)
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        let isScrollingDown = scrollView.panGestureRecognizer.translation(in: scrollView.superview).y > 0
        if previousContantOffset.y <= 0 && isScrollingDown {
            scrolDelegate?.containerStartBouncingOnTop(scrollView: scrollView)
        }
    }
    
}


extension ShopprivacyPolicyVC {
     func shopViewapi(){
        viewModel.shopView(shopId: shopId.toString){ (success, message, error) in
            if error == nil{
                if success{
                    self.shoploicyTblView.reloadData()
                    if self.viewModel.shopViewList?.shop?.policies?.count == 0 {
                       // Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "no_data_found".localized)
                        Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_no_data_found".localized, middleConstant: -150)
                    } else {
                        Utils.removeEmptyIndicationView(inView: self.view)
                    }
                } else {
                    //Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "no_data_found".localized)
                    Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_no_data_found".localized, middleConstant: -150)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
}
}
